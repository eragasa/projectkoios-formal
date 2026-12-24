"""One opt-in local capture of the existing selector, not a replacement solver."""

import argparse
import hashlib
import json
import subprocess
import sys
from pathlib import Path
from struct import pack

import numpy as np

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--owner-root", required=True, type=Path)
parser.add_argument("--fixture", required=True, type=Path)
parser.add_argument("--output", required=True, type=Path)
args = parser.parse_args()
root = args.owner_root.resolve()
revision = "8d0ef5ee92f703685b7093ac5feee654a5be5711"
if args.output.exists():
    parser.error("output must not already exist")
if args.output.resolve().is_relative_to(root) or args.output.resolve().is_relative_to(
    Path(__file__).resolve().parents[3]
):
    parser.error("capture output must be outside the owner and Formal repositories")
if (
    subprocess.check_output(
        ["git", "-C", str(root), "rev-parse", "HEAD"], text=True
    ).strip()
    != revision
):
    raise ValueError("owner HEAD does not match the fixed capture revision")
sys.path.insert(0, str(root / "python/src"))


def load_owner():
    from projectkoios.operators.reduction.outer_window.selection import (
        AbstractOuterWindowEigensolver,
        FrozenNeighborProjector,
        FrozenOuterWindowRequest,
        FrozenOuterWindowSelector,
        OuterWindowEigenpairs,
    )

    return (
        AbstractOuterWindowEigensolver,
        FrozenNeighborProjector,
        FrozenOuterWindowRequest,
        FrozenOuterWindowSelector,
        OuterWindowEigenpairs,
    )


fixture_path = args.fixture.resolve()
raw = fixture_path.read_bytes()
if hashlib.sha256(raw).hexdigest() != (
    "10925dfe6b58e9b1482bfc8463dffee5c46080fab89575a952aae86c12dd8852"
):
    raise ValueError("fixture identity does not match the fixed capture")
fixture = json.loads(raw)
out = args.output.resolve()
source_hashes = {}
for file in sorted((root / "python/src").rglob("*.py")):
    relative = str(file.relative_to(root))
    committed = subprocess.check_output(
        ["git", "-C", str(root), "show", revision + ":" + relative]
    )
    actual = file.read_bytes()
    if actual != committed:
        raise ValueError("owner source differs from pinned commit: " + relative)
    source_hashes[relative] = hashlib.sha256(actual).hexdigest()
out.mkdir(exist_ok=False)
(
    AbstractOuterWindowEigensolver,
    FrozenNeighborProjector,
    FrozenOuterWindowRequest,
    FrozenOuterWindowSelector,
    OuterWindowEigenpairs,
) = load_owner()


class Backend(AbstractOuterWindowEigensolver):
    def __init__(self):
        self.operand = None
        self.calls = 0

    def diagonalize(self, compressed_score):
        self.calls += 1
        if self.calls != 1:
            raise ValueError("the fixed capture permits one backend call per case")
        self.operand = compressed_score
        values, vectors = np.linalg.eigh(
            np.array(compressed_score, dtype=np.complex128)
        )
        return OuterWindowEigenpairs(
            tuple(float(x) for x in values),
            tuple(tuple(complex(x) for x in row) for row in vectors),
        )


def rows(entries):
    a = [[0j] * 5 for _ in range(5)]
    for i, j, re, im in entries:
        a[i][j] = complex(re / 2, im / 2)
    return tuple(tuple(row) for row in a)


def payload(matrix):
    return b"".join(
        pack("<dd", complex(x).real, complex(x).imag) for row in matrix for x in row
    )


B = tuple(tuple(complex(i == j) for j in range(4)) for i in range(5))
P = [rows(fixture["neighbor_projectors"][key]) for key in ["neighbor_u", "neighbor_v"]]
records = []
for name, weights in [("gapped", (0.75, 0.25)), ("tied_cutoff", (0.5, 0.5))]:
    backend = Backend()
    request = FrozenOuterWindowRequest(
        B,
        tuple(FrozenNeighborProjector(m, w) for m, w in zip(P, weights, strict=True)),
        3,
    )
    result = FrozenOuterWindowSelector(backend).execute(request)
    assert backend.calls == 1
    folder = out / name
    folder.mkdir()
    matrices = {
        "outer": B,
        "neighbor-u": P[0],
        "neighbor-v": P[1],
        "weights": (tuple(complex(w) for w in weights),),
        "candidate": result.coefficient_frame,
        "backend-operand": backend.operand,
    }
    hashes = {}
    for label, matrix in matrices.items():
        data = payload(matrix)
        (folder / (label + ".bin")).write_bytes(data)
        hashes[label] = {
            "rows": len(matrix),
            "columns": len(matrix[0]),
            "sha256": hashlib.sha256(data).hexdigest(),
            "bytes": len(data),
        }
    records.append(
        {
            "case": name,
            "backend_calls": backend.calls,
            "eigenvalues_descending_hex": [
                v.hex() for v in result.eigenvalues_descending
            ],
            "cutoff_gap_hex": None
            if result.cutoff_gap is None
            else result.cutoff_gap.hex(),
            "matrices": hashes,
        }
    )
receipt = {
    "owner_commit": revision,
    "owner_source_SHA256": source_hashes,
    "numpy_version": np.__version__,
    "python": sys.version,
    "routine": "FrozenOuterWindowSelector.execute",
    "backend": (
        "one direct numpy.linalg.eigh call; "
        "no output repair, eigenvector modification or retry"
    ),
    "coordinate_basis": ["e1", "e2", "e3", "e4", "e5"],
    "retained_rank": 3,
    "gram_tolerance_squared": "1/2^72",
    "score_deficit_tolerance": "1/2^36",
    "fixture_sha256": hashlib.sha256(raw).hexdigest(),
    "cases": records,
    "limits": (
        "Local synthetic engineering capture; numerical eigenvalues and gap "
        "are diagnostics, not certificate witnesses."
    ),
}
(out / "capture.json").write_text(json.dumps(receipt, indent=2) + "\n")
print(json.dumps(receipt, indent=2))
