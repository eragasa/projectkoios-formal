#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if rg -n --glob '*.lean' '\b(sorry|admit|axiom)\b' ProjectKoios ProjectKoios.lean; then
  echo "audit failed: found an admitted declaration marker" >&2
  exit 1
fi

python3 scripts/check-audit-coverage.py
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.Matrix.PolarDecomposition ProjectKoios.Mathematics.Analysis.Matrix.UnitaryProcrustes
lake env lean -j 1 tests/lean/HighamPolar.lean
lake --no-cache --wfail build ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Spillage ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Disentanglement ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Initialization ProjectKoios.Papers.SouzaMarzariVanderbilt2001.OuterWindow
lake env lean -j 1 tests/lean/SMVDefinitions.lean
lake env lean -j 1 tests/lean/SMVSpillage.lean
lake env lean -j 1 tests/lean/SMVDisentanglement.lean
lake env lean -j 1 tests/lean/Lowdin1950.lean
lake env lean -j 1 tests/lean/SMVInitialization.lean
lake env lean -j 1 tests/lean/SMVOuterWindow.lean
lake --no-cache --wfail build ProjectKoios.OperatorReduction.FrameRepresentation Physlib.QuantumMechanics.HilbertSpaces.FiniteTarget.Basic
lake env lean -j 1 tests/lean/OperatorReduction.lean
python3 -B scripts/check-vendor.py
lake --no-cache --wfail build SciLean LeanBLAS
lake env lean -j 1 tests/lean/VendorFFI.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Blas.DotProduct
lake env lean -j 1 tests/lean/CheckedDot.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.TightBindingChain.Dispersion ProjectKoios.BandGauge.Bloch.ScalarHopping
lake env lean -j 1 tests/lean/BlochCurvature.lean
lake --no-cache build ProjectKoios.Audit
lake env lean ProjectKoios/Audit.lean

echo "audit passed: no admitted declaration markers in repository-owned Lean sources"
