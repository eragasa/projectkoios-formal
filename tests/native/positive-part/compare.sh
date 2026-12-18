#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 2 ]]; then
  echo 'Usage: bash tests/native/positive-part/compare.sh NATIVE_RECEIPT OWNER_RECEIPT' >&2
  exit 1
fi
native=$(cd "$1" && pwd -P)
owner=$(cd "$2" && pwd -P)
cd "$(dirname "$0")/../../.."
receipt=$(mktemp -d "${TMPDIR:-/tmp}/koios-clip-comparison.XXXXXX")
printf 'Private comparison receipt: %s\n' "$receipt"
rustc=${RUSTC:-rustc}
mojo=${MOJO:-mojo}
python=${PYTHON:-python3}

"$rustc" --edition=2021 -D warnings rust/src/compare_clip_packets.rs -o "$receipt/rust"
"$rustc" --edition=2021 -D warnings --test rust/test/compare_clip_packets.rs -o "$receipt/rust-test"
"$mojo" build --Werror -D ASSERT=all mojo/src/compare_clip_packets.mojo -o "$receipt/mojo"
"$mojo" build --Werror -D ASSERT=all -I mojo/src mojo/test/compare_clip_packets_test.mojo \
  -o "$receipt/mojo-test"
"$receipt/rust-test"
"$receipt/mojo-test"
PYTHONPATH=python/src "$python" -B -m unittest discover -s python/test -p test_compare_clip_packets.py

compare() {
  local label=$1 left=$2 right=$3 expected=${4:-}
  local py rs mj
  py=$("$python" -B python/src/compare_clip_packets.py "$left" "$right")
  rs=$("$receipt/rust" "$left" "$right")
  mj=$("$receipt/mojo" "$left" "$right")
  if [[ $py != "$rs" || $py != "$mj" || ( -n "$expected" && $py != "$expected" ) ]]; then
    printf '%s disagreement\nPython: %s\nRust:   %s\nMojo:   %s\nOracle: %s\n' \
      "$label" "$py" "$rs" "$mj" "$expected" >&2
    return 1
  fi
  printf '%s %s\n' "$label" "$py"
}

# Generate the independent controls from known literal word patterns, not from any comparator.
"$python" -B - "$receipt" <<'PY'
from pathlib import Path
from struct import pack
import sys

p = Path(sys.argv[1])
scalar = b'\x01\x01\x01'
(p / 'scalar.bin').write_bytes(scalar + pack('<QQ', 1, 0))
(p / 'signed-zero.bin').write_bytes(scalar + pack('<QQ', 1, 1 << 63))
(p / 'nonfinite.bin').write_bytes(scalar + pack('<QQ', 0, 0x7ff8000000000000))
(p / 'empty.bin').write_bytes(b'\x01\x00\x00')
size = b'\x01\xff\xff' + bytes(16 * 255**2)
(p / 'maximum.bin').write_bytes(size)
(p / 'oversized.bin').write_bytes(size + b'\x00')
PY

{
  # Report observed agreement, without assuming bit-identical numerical backends.
  compare diagonal "$native/diagonal-delivered.bin" "$owner/diagonal-delivered.bin"
  compare coupled "$native/coupled-delivered.bin" "$owner/coupled-delivered.bin"
  compare altered "$owner/diagonal-delivered.bin" "$owner/diagonal-altered.bin" \
    'status=different_values n=2 bit_mismatches=1 value_mismatches=1'
  compare wrong-layout "$owner/diagonal-delivered.bin" "$owner/diagonal-layout.bin" \
    'status=invalid side=right reason=layout'
  compare signed-zero "$receipt/scalar.bin" "$receipt/signed-zero.bin" \
    'status=signed_zero_only n=1 bit_mismatches=1 value_mismatches=0'
  compare nonfinite "$receipt/nonfinite.bin" "$receipt/nonfinite.bin" \
    'status=invalid side=left reason=nonfinite'
  compare shape "$receipt/empty.bin" "$receipt/scalar.bin" \
    'status=different_shape left_n=0 right_n=1'
  compare maximum "$receipt/maximum.bin" "$receipt/maximum.bin" \
    'status=identical n=255 bit_mismatches=0 value_mismatches=0'
  compare oversized "$receipt/maximum.bin" "$receipt/oversized.bin" \
    'status=invalid side=right reason=extent'
} > "$receipt/report.txt"
printf '%s\n' "$(<"$receipt/report.txt")"
