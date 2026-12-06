#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if rg -n --glob '*.lean' '\b(sorry|admit|axiom)\b' ProjectKoios ProjectKoios.lean; then
  echo "audit failed: found an admitted declaration marker" >&2
  exit 1
fi

python3 scripts/check-audit-coverage.py
lake --no-cache --wfail build ProjectKoios.OperatorReduction.FrameRepresentation Physlib.QuantumMechanics.HilbertSpaces.FiniteTarget.Basic
lake env lean -j 1 tests/lean/OperatorReduction.lean
python3 -B scripts/check-vendor.py
lake --no-cache --wfail build SciLean LeanBLAS
lake env lean -j 1 tests/lean/VendorFFI.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Blas.DotProduct
lake env lean -j 1 tests/lean/CheckedDot.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.TightBindingChain.Dispersion ProjectKoios.BandGauge.Bloch.ScalarHopping
lake env lean -j 1 tests/lean/BlochCurvature.lean
lake env lean ProjectKoios/Audit.lean

echo "audit passed: no admitted declaration markers in repository-owned Lean sources"
