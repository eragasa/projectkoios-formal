"""Capture synthetic operands through the pinned owner solver and its real NumPy call.

This opt-in tool does not add a clipping endpoint to the owner. The interception records
one real eigensolver call, returns its result unchanged, and is removed before reconstructing
the pilot-only positive and auxiliary parts.
"""

from __future__ import annotations

import hashlib
import inspect
import json
import struct
import subprocess
import sys
from pathlib import Path
from unittest.mock import patch

import numpy as np
from numpy.typing import NDArray
from projectkoios.numerics.linalg.hermitian_spectral_subspace import (
    HermitianSpectralSubspaceDefinition,
    HermitianSpectralSubspaceTolerance,
)
from projectkoios.numerics.linalg.numpy.hermitian_spectral_subspace import (
    NumpyHermitianSpectralSubspaceSolver,
)

OWNER_COMMIT = "ef608716ae9f515f56406dd517c1a8b7487d3391"
OWNER_MODULE = (
    "src/python/projectkoios/numerics/linalg/numpy/hermitian_spectral_subspace.py"
)


def packet(matrix: NDArray[np.complex128]) -> bytes:
    """Pack an already compatible array, rejecting layout conversion and nonfinite data."""
    if sys.byteorder != "little" or matrix.dtype != np.dtype("<c16"):
        raise ValueError("expected little-endian complex128")
    if matrix.ndim != 2 or matrix.shape[0] != matrix.shape[1] or matrix.shape[0] > 255:
        raise ValueError("expected a representable square shape")
    if not matrix.flags.c_contiguous or not np.all(np.isfinite(matrix)):
        raise ValueError("expected contiguous finite matrix data")
    n = matrix.shape[0]
    return bytes((1, n, n)) + matrix.tobytes(order="C")


def reconstruct(
    vectors: NDArray[np.complex128], weights: NDArray[np.float64]
) -> NDArray[np.complex128]:
    """Form one Hermitian pilot candidate from the captured eigenpairs, before checking."""
    result = np.array((vectors * weights) @ vectors.conj().T, order="C")
    for i in range(result.shape[0]):
        result[i, i] = complex(result[i, i].real, 0.0)
        for j in range(i + 1, result.shape[1]):
            result[j, i] = result[i, j].conjugate()
    return result


def capture(matrix: tuple[tuple[complex, ...], ...]) -> tuple[bytes, bytes, bytes]:
    """Capture the exact array at the NumPy call boundary and two pilot proposals."""
    expected_input = bytes((1, 2, 2)) + b"".join(
        struct.pack("<dd", z.real, z.imag) for row in matrix for z in row
    )
    original = np.linalg.eigh
    trace: list[tuple[bytes, NDArray[np.float64], NDArray[np.complex128]]] = []

    def observe(
        candidate: NDArray[np.complex128], UPLO: str = "L"
    ) -> tuple[NDArray[np.float64], NDArray[np.complex128]]:
        """Capture the supplied ndarray and forward to the actual NumPy routine."""
        if UPLO != "L":
            raise ValueError("unexpected triangle selection")
        consumed = packet(candidate)
        result = original(candidate, UPLO=UPLO)
        if packet(candidate) != consumed:
            raise ValueError("the eigensolver changed the observed input bytes")
        trace.append((consumed, result[0].copy(), result[1].copy()))
        return result

    tolerance = HermitianSpectralSubspaceTolerance(
        hermiticity_absolute=0.0,
        hermiticity_relative=0.0,
        boundary_absolute=1.0e-12,
        boundary_relative=1.0e-12,
        projector_validation_absolute=1.0e-12,
        spectral_validation_absolute=1.0e-12,
        spectral_validation_relative=1.0e-12,
    )
    definition = HermitianSpectralSubspaceDefinition(
        matrix=matrix, start_index=1, stop_index=2, tolerance=tolerance
    )
    with patch.object(np.linalg, "eigh", observe):
        result = NumpyHermitianSpectralSubspaceSolver().solve(definition)
    if len(trace) != 1:
        raise ValueError("expected one actual eigensolver invocation")
    consumed, values, vectors = trace[0]
    # Compare with an independent little-endian encoder. The owner may canonicalize signed zero.
    if struct.unpack("<8d", consumed[3:]) != struct.unpack("<8d", expected_input[3:]):
        raise ValueError("the owner representative changed a fixture value")
    if tuple(values) != result.eigenvalues:
        raise ValueError("the captured eigenvalues do not match the owner result")
    return (
        consumed,
        packet(reconstruct(vectors, np.maximum(values, 0.0))),
        packet(reconstruct(vectors, np.maximum(-values, 0.0))),
    )


def main() -> None:
    """Write the bounded capture and exact source/runtime identity into a private directory."""
    owner, receipt = map(Path, sys.argv[1:])
    revision = subprocess.check_output(["git", "-C", str(owner), "rev-parse", "HEAD"], text=True)
    state = subprocess.check_output(["git", "-C", str(owner), "status", "--porcelain=v1"])
    module = Path(inspect.getfile(NumpyHermitianSpectralSubspaceSolver)).resolve()
    if revision.strip() != OWNER_COMMIT or state or module != (owner / OWNER_MODULE).resolve():
        raise SystemExit("owner must be clean at the pinned commit with its backend imported")
    fixtures = {
        "diagonal": ((-4.0 + 0j, 0j), (0j, 4.0 + 0j)),
        "coupled": ((0j, 4j), (-4j, 0j)),
    }
    for name, matrix in fixtures.items():
        input_bytes, output, auxiliary = capture(matrix)
        (receipt / f"{name}-input.bin").write_bytes(input_bytes)
        (receipt / f"{name}-candidate.bin").write_bytes(output)
        (receipt / f"{name}-auxiliary.bin").write_bytes(auxiliary)
    raw = (receipt / "diagonal-candidate.bin").read_bytes()
    (receipt / "diagonal-altered.bin").write_bytes(raw[:51] + bytes((raw[51] ^ 1,)) + raw[52:])
    (receipt / "diagonal-layout.bin").write_bytes(bytes((2,)) + raw[1:])
    extension = Path(inspect.getfile(np.linalg._umath_linalg)).resolve()
    identity = {
        "owner_commit": OWNER_COMMIT,
        "owner_module_sha256": hashlib.sha256(module.read_bytes()).hexdigest(),
        "python": sys.version,
        "numpy": np.__version__,
        "numpy_linalg_extension": str(extension),
        "numpy_linalg_extension_sha256": hashlib.sha256(extension.read_bytes()).hexdigest(),
    }
    (receipt / "owner-runtime.json").write_text(json.dumps(identity, indent=2) + "\n")


if __name__ == "__main__":
    main()
