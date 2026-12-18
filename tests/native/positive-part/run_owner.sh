#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 ]]; then
  echo 'Usage: bash tests/native/positive-part/run_owner.sh /path/to/projectkoios-optimization' >&2
  exit 1
fi
owner=$(cd "$1" && pwd -P)
python=${OWNER_PYTHON:-"$owner/.venv/bin/python"}
cd "$(dirname "$0")/../../.."
src=tests/native/positive-part
receipt=$(mktemp -d "${TMPDIR:-/tmp}/koios-owner-clipping.XXXXXX")
printf 'Private receipt directory: %s\n' "$receipt"

# No install, pytest invocation, bytecode writes, or editable package changes in the owner.
GIT_OPTIONAL_LOCKS=0 PYTHONPATH="$owner/src/python" PYTHONDONTWRITEBYTECODE=1 \
  PYTHONNOUSERSITE=1 OPENBLAS_NUM_THREADS=1 "$python" -B "$src/owner_capture.py" "$owner" "$receipt"
lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.PositivePartSnapshot
lake env lean --root="$src" -j 1 -o "$receipt/ClipSnapshot.olean" "$src/ClipSnapshot.lean"
lake env bash -c '
  export LEAN_PATH="$1:$LEAN_PATH"
  exec lean -j 1 --run "$2/ClipOwnerGate.lean" "$1"
' _ "$receipt" "$src" | tee "$receipt/gate.log"

# Replay is a separate Lean invocation; the kernel checks the decisions on retained packet bytes.
python3 - "$receipt" <<'PY'
from pathlib import Path
import sys

r = Path(sys.argv[1])
cases = {
    'diagInput': 'diagonal-input', 'diagCandidate': 'diagonal-candidate',
    'diagAuxiliary': 'diagonal-auxiliary', 'diagDelivered': 'diagonal-delivered',
    'diagAltered': 'diagonal-altered', 'diagLayout': 'diagonal-layout',
    'ownerCoupledInput': 'coupled-input', 'coupledCandidate': 'coupled-candidate',
    'coupledAuxiliary': 'coupled-auxiliary',
}
status = (r / 'coupled-status').read_text()
if status == 'true':
    cases['coupledDelivered'] = 'coupled-delivered'
    coupled = 'some coupledDelivered'
elif status == 'false':
    coupled = 'none'
else:
    raise SystemExit('invalid gate status')
lines = ['import ClipSnapshot', 'open ClipPilot', '']
for name, filename in cases.items():
    data = (r / f'{filename}.bin').read_bytes()
    if len(data) != 67:
        raise SystemExit(f'unexpected packet extent: {filename}')
    lines.append(f'private def {name} : ByteArray := ⟨#[{", ".join(map(str, data))}]⟩')
lines.extend(['', '''example : packetDelivery diagInput diagCandidate diagAuxiliary 0 =
    some diagDelivered := by decide +kernel
example : packetDelivery diagInput diagAltered diagAuxiliary 0 = none := by decide +kernel
example : packetDelivery diagInput diagLayout diagAuxiliary 0 = none := by decide +kernel''',
    f'''example : packetDelivery ownerCoupledInput coupledCandidate coupledAuxiliary (1 / 2^96) =
    {coupled} := by decide +kernel''',
    '#print axioms ProjectKoios.Numerics.Certificates.PositivePartSnapshot.deliver_sound',
    ''])
(r / 'OwnerReplay.lean').write_text('\n'.join(lines), encoding='utf-8')
PY
lake env bash -c '
  export LEAN_PATH="$1:$LEAN_PATH"
  exec lean -j 1 "$1/OwnerReplay.lean"
' _ "$receipt" | tee "$receipt/replay.log"
cmp "$receipt/diagonal-candidate.bin" "$receipt/diagonal-delivered.bin"
if [[ $(<"$receipt/coupled-status") == true ]]; then
  cmp "$receipt/coupled-candidate.bin" "$receipt/coupled-delivered.bin"
fi
shasum -a 256 "$receipt"/*.bin "$receipt/OwnerReplay.lean" "$receipt/owner-runtime.json" \
  > "$receipt/sha256.txt"
if [[ -n $(GIT_OPTIONAL_LOCKS=0 git -C "$owner" status --porcelain=v1) ]]; then
  echo 'The owner checkout is no longer clean; capture is not a qualifying receipt.' >&2
  exit 1
fi
printf 'Kernel replay passed; delivered bytes equal captured candidates.\n'
