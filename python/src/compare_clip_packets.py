"""Compare delivered clipping packets, not solver correctness or PSD validity."""

from __future__ import annotations

import argparse
import struct
from pathlib import Path

_MAX_BYTES = 3 + 16 * 255**2
_ABS = 0x7FFF_FFFF_FFFF_FFFF
_EXPONENT = 0x7FF0_0000_0000_0000


def _decode(packet: bytes) -> tuple[int, tuple[int, ...]]:
    """Validate one finite tag-1 square packet and unpack its component words."""
    if len(packet) < 3:
        raise ValueError("extent")
    tag, n, columns = packet[:3]
    if tag != 1:
        raise ValueError("layout")
    if n != columns:
        raise ValueError("shape")
    if len(packet) != 3 + 16 * n * n:
        raise ValueError("extent")
    words = tuple(word for (word,) in struct.iter_unpack("<Q", packet[3:]))
    if any((word & _EXPONENT) == _EXPONENT for word in words):
        raise ValueError("nonfinite")
    return n, words


def compare_packets(*, left: bytes, right: bytes) -> str:
    """Report raw and exact finite-value word differences for the same shape."""
    try:
        left_n, left_words = _decode(left)
    except ValueError as exc:
        return f"status=invalid side=left reason={exc}"
    try:
        right_n, right_words = _decode(right)
    except ValueError as exc:
        return f"status=invalid side=right reason={exc}"
    if left_n != right_n:
        return f"status=different_shape left_n={left_n} right_n={right_n}"
    bits = values = 0
    for x, y in zip(left_words, right_words, strict=True):
        if x != y:
            bits += 1
            if ((x | y) & _ABS) != 0:
                values += 1
    status = "different_values" if values else "signed_zero_only" if bits else "identical"
    return f"status={status} n={left_n} bit_mismatches={bits} value_mismatches={values}"


def _read(*, path: Path) -> bytes:
    """Read one extra byte so an oversized payload cannot look valid."""
    with path.open("rb") as stream:
        return stream.read(_MAX_BYTES + 1)


def main() -> None:
    """Compare the two positional packet paths and print one report line."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("left", type=Path)
    parser.add_argument("right", type=Path)
    args = parser.parse_args()
    print(compare_packets(left=_read(path=args.left), right=_read(path=args.right)))


if __name__ == "__main__":
    main()
