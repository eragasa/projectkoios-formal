#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../../.."
src=tests/native/positive-part
prefix=${OPENBLAS_PREFIX:-/opt/homebrew/opt/openblas}
lib="$prefix/lib/libopenblas.dylib"
if [[ $(uname -s) != Darwin || ! -f "$lib" || ! -f "$prefix/include/lapacke.h" ]]; then
  echo 'The opt-in pilot needs macOS and an existing LP64 OpenBLAS/LAPACKE (OPENBLAS_PREFIX).' >&2
  exit 1
fi
receipt=$(mktemp -d "${TMPDIR:-/tmp}/koios-clip-ffi.XXXXXX")
printf 'Private receipt directory: %s\n' "$receipt"

lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.PositivePartSnapshot
lake env lean --root="$src" -j 1 -o "$receipt/ClipSnapshot.olean" "$src/ClipSnapshot.lean"
lake env lean --root="$src" -j 1 -o "$receipt/ClipForeign.olean" \
  -c "$receipt/ClipForeign.c" "$src/ClipForeign.lean"
clang -std=c11 -Wall -Wextra -Werror -dynamiclib -undefined dynamic_lookup \
  -I "$(lean --print-prefix)/include" -I "$prefix/include" "$src/clip_probe.c" \
  "$receipt/ClipForeign.c" "$lib" -o "$receipt/clip_probe.dylib"

# Restrict this setting to the probe; do not adopt the backend in the Lake package.
OPENBLAS_NUM_THREADS=1 lake env bash -c '
  export LEAN_PATH="$1:$LEAN_PATH"
  exec lean -j 1 --load-dynlib="$1/clip_probe.dylib" --run "$2/ClipCapture.lean" "$1"
' _ "$receipt" "$src" | tee "$receipt/capture.log"

# Translate the captured binary files to literals. Replay imports neither the foreign declaration
# nor its dynamic library. It uses kernel reduction, not the capture runner's Boolean as proof.
python3 - "$receipt" <<'PY'
from pathlib import Path
import sys

r = Path(sys.argv[1])
names = {
    'diagonalInputBytes': 'diagonal-input.bin',
    'diagonalReturned': 'diagonal-returned.bin',
    'diagonalDelivered': 'diagonal-delivered.bin',
    'diagonalAuxiliary': 'diagonal-auxiliary.bin',
    'corrupt': 'diagonal-corrupt.bin',
    'wrongLayout': 'diagonal-wrong-layout.bin',
    'coupledInputBytes': 'coupled-input.bin',
    'coupledReturned': 'coupled-returned.bin',
    'coupledAuxiliary': 'coupled-auxiliary.bin',
}
exact = (r / 'coupled-exact-status').read_text()
rounded = (r / 'coupled-rounded-status').read_text()
automatic = (r / 'coupled-generated-status').read_text()
if not {exact, rounded, automatic} <= {'true', 'false'}:
    raise SystemExit('invalid captured status')
if rounded == 'true':
    names['coupledDelivered'] = 'coupled-delivered.bin'
    expected_rounded = 'some coupledDelivered'
else:
    expected_rounded = 'none'
if automatic == 'true':
    names['coupledGenerated'] = 'coupled-generated.bin'
    expected_generated = 'some coupledGenerated'
else:
    expected_generated = 'none'
lines = ['import ClipSnapshot', 'open ClipPilot', '']
for name, filename in names.items():
    data = (r / filename).read_bytes()
    if len(data) != 67:
        raise SystemExit(f'unexpected byte extent: {filename}')
    lines.append(f'private def {name} : ByteArray := ⟨#[{", ".join(map(str, data))}]⟩')
lines.extend(['', '''private def delivered (input output : ByteArray) (w : Witness) : Option ByteArray :=
  (parse input).bind fun s => (verify s output w).map Snapshot.bytes

example : delivered diagonalInputBytes diagonalReturned diagonalWitness =
    some diagonalDelivered := by decide +kernel
example : delivered diagonalInputBytes corrupt diagonalWitness = none := by decide +kernel
example : delivered diagonalInputBytes wrongLayout diagonalWitness = none := by decide +kernel
example : packetDelivery diagonalInputBytes diagonalReturned diagonalAuxiliary 0 =
    some diagonalDelivered := by decide +kernel
example : packetDelivery diagonalInputBytes corrupt diagonalAuxiliary 0 = none := by decide +kernel
example : packetDelivery diagonalInputBytes wrongLayout diagonalAuxiliary 0 = none :=
  by decide +kernel
''', f'''example : (delivered coupledInputBytes coupledReturned coupledWitness).isSome =
    {exact} := by decide +kernel
example : delivered coupledInputBytes coupledReturned roundedCoupledWitness =
    {expected_rounded} := by decide +kernel
example : packetDelivery coupledInputBytes coupledReturned coupledAuxiliary (1 / 2^99) =
    {expected_generated} := by decide +kernel

#print axioms ClipPilot.verify_sound
#print axioms ProjectKoios.Numerics.Certificates.PositivePartSnapshot.deliver_sound''', ''])
(r / 'Replay.lean').write_text('\n'.join(lines), encoding='utf-8')
PY
lake env bash -c '
  export LEAN_PATH="$1:$LEAN_PATH"
  exec lean -j 1 "$1/Replay.lean"
' _ "$receipt" | tee "$receipt/replay.log"
cmp "$receipt/diagonal-returned.bin" "$receipt/diagonal-delivered.bin"
cmp "$receipt/diagonal-returned.bin" "$receipt/diagonal-generated.bin"
if [[ $(<"$receipt/coupled-rounded-status") == true ]]; then
  cmp "$receipt/coupled-returned.bin" "$receipt/coupled-delivered.bin"
fi
if [[ $(<"$receipt/coupled-generated-status") == true ]]; then
  cmp "$receipt/coupled-returned.bin" "$receipt/coupled-generated.bin"
fi
{
  lean --version
  clang --version
  sw_vers
  otool -L "$receipt/clip_probe.dylib"
} > "$receipt/host.txt"
shasum -a 256 "$lib" "$receipt"/*.bin "$receipt/Replay.lean" > "$receipt/sha256.txt"
printf 'Kernel replay passed; all delivered outputs equal the captured returned bytes.\n'
