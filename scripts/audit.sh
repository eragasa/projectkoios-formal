#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if rg -n --glob '*.lean' '\b(sorry|admit|axiom)\b' ProjectKoios ProjectKoios.lean; then
  echo "audit failed: found an admitted declaration marker" >&2
  exit 1
fi

python3 scripts/check-audit-coverage.py
lake --no-cache --wfail build ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.UnitaryProcrustes
lake env lean -j 1 tests/lean/HighamPolar.lean
lake --no-cache --wfail build ProjectKoios.Papers.Higham1986.HermitianPolarFactor \
  ProjectKoios.Numerics.Certificates.PositivePartSnapshot
lake env lean -j 1 -DwarningAsError=true tests/lean/HighamHermitianPolarFactor.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/PositivePartCertificate.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/PositivePartSnapshot.lean
lake --no-cache --wfail build ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Spillage ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Disentanglement ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Initialization ProjectKoios.Papers.SouzaMarzariVanderbilt2001.OuterWindow
lake env lean -j 1 tests/lean/SMVDefinitions.lean
lake env lean -j 1 tests/lean/SMVSpillage.lean
lake env lean -j 1 tests/lean/SMVDisentanglement.lean
lake env lean -j 1 tests/lean/Lowdin1950.lean
lake env lean -j 1 tests/lean/SMVInitialization.lean
lake env lean -j 1 tests/lean/SMVOuterWindow.lean
lake --no-cache --wfail build ProjectKoios.Papers.SouzaMarzariVanderbilt2001.MixedOuterWindow
lake env lean -j 1 tests/lean/SMVMixedOuterWindow.lean
lake --no-cache --wfail build ProjectKoios.Papers.SouzaMarzariVanderbilt2001.InitializationWitness
lake env lean -j 1 tests/lean/SMVInitializationWitness.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.SMVInitialization
lake env lean -j 1 tests/lean/SMVInitializationCertificate.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.SMVInitializationControls
lake env lean -j 1 tests/lean/SMVInitializationControls.lean
lake env lean -j 1 tests/lean/SMVInitializationCallReplay.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.FrozenSelection
lake env lean -j 1 -DwarningAsError=true tests/lean/FrozenSelection.lean
python3 -B -m unittest discover -s tests/native/frozen-selection -p 'test_replay.py' -v
lake --no-cache --wfail build ProjectKoios.OperatorReduction.FrameRepresentation Physlib.QuantumMechanics.HilbertSpaces.FiniteTarget.Basic
lake env lean -j 1 tests/lean/OperatorReduction.lean
# This target inherits the recorded warning in unchanged CenteredDirichlet1D.
lake --no-cache build ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.Units
lake env lean -j 1 -DwarningAsError=true ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/Piab1dUnits.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.SpecialFunctions.Trigonometric.Complex
lake --no-cache build ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SineBasis
lake env lean -j 1 -DwarningAsError=true ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/Piab1dSineBasis.lean
lake --no-cache build ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RetainedControl
lake env lean -j 1 -DwarningAsError=true ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/Piab1dRetainedControl.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.InnerProductSpace.PiL2
lake --no-cache build ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RectangularSpectrum
lake env lean -j 1 -DwarningAsError=true ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/PiabNdRectangular.lean
lake --no-cache build ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.TimeEvolution
for module in FiniteDifference Spectrum DirichletProblem TimeEvolution WellParameters SpectralDecomposition RectangularProblem; do
  lake env lean -j 1 -DwarningAsError=true "ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/$module.lean"
done
lake --no-cache --wfail build ProjectKoios.Mathematics.LinearAlgebra.Matrix.Basis ProjectKoios.Mathematics.Analysis.InnerProductSpace.Spectrum
lake env lean -j 1 -DwarningAsError=true tests/lean/AlgebraicEigenbasis.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/PrescribedEigenbasis.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/InfiniteSquareWellConstruction.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/InfiniteSquareWellSpectral.lean
python3 -B scripts/check-vendor.py
lake --no-cache --wfail build SciLean LeanBLAS
lake env lean -j 1 tests/lean/VendorFFI.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Blas.DotProduct
lake env lean -j 1 tests/lean/CheckedDot.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.TightBindingChain.Dispersion ProjectKoios.BandGauge.Bloch.ScalarHopping
lake env lean -j 1 tests/lean/BlochCurvature.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.Bloch.CartesianHoppingDerivatives
lake env lean -j 1 -DwarningAsError=true tests/lean/CartesianHoppingDerivatives.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Fourier.Gauge.CharacterLocalitySeparation \
  ProjectKoios.BandGauge.Fourier.Gauge.OnsiteLocality
lake env lean -j 1 -DwarningAsError=true tests/lean/CharacterLocalitySeparation.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/OnsiteLocality.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.Matrix.HermitianFunctionalCalculus \
  ProjectKoios.BandGauge.Projection.CompressionEigenpairs \
  ProjectKoios.BandGauge.Projection.CompressionFunctionalCalculus
lake env lean -j 1 -DwarningAsError=true tests/lean/CompressionEigenpairs.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/CompressionFunctionalCalculus.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.InnerProductSpace.Projection.NestedResidual \
  ProjectKoios.BandGauge.Projection.OperatorModelComparison
lake env lean -j 1 -DwarningAsError=true tests/lean/OperatorModelComparison.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Analysis.InnerProductSpace.Projection.Budget \
  ProjectKoios.BandGauge.Projection.OrderedSpectralBudget
lake env lean -j 1 -DwarningAsError=true tests/lean/OrderedSpectralBudget.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Projection.ParetoLeakageExample
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoLeakageExample.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Resources.PeakMemory ProjectKoios.Numerics.Pareto.MemoryUse
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoMemoryUse.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Search.DepthFirst ProjectKoios.Numerics.Pareto.DepthFirstMemory
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoDepthFirstMemory.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Search.BoundedParallel ProjectKoios.Numerics.Pareto.ParallelMemory
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoParallelMemory.lean
lake --no-cache --wfail build ProjectKoios.Numerics.Search.ParallelWorkAccounting
lake env lean -j 1 -DwarningAsError=true tests/lean/ParallelWorkAccounting.lean
lake --no-cache --wfail build ProjectKoios.Mathematics.Topology.MetricSpace.Lipschitz.LowerBound \
  ProjectKoios.Numerics.Search.CoverRefinement ProjectKoios.Numerics.Search.LipschitzRegionBounds \
  ProjectKoios.Numerics.Pareto.Certification
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoCoverCertification.lean
lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoLipschitzCertification.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Projection.OrderedSpectralLipschitz
lake env lean -j 1 -DwarningAsError=true tests/lean/OrderedSpectralLipschitz.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Alignment.TrialOverlapWhitening
lake env lean -j 1 -DwarningAsError=true tests/lean/TrialOverlapWhitening.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Fourier.Support.IntegerMeshAliasing
lake env lean -j 1 -DwarningAsError=true tests/lean/IntegerMeshAliasing.lean
lake --no-cache --wfail build ProjectKoios.BandGauge.Fourier.Support.WeightedMeshLift
lake env lean -j 1 -DwarningAsError=true tests/lean/WeightedMeshLift.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.Bloch.BandSpectrum
lake env lean -j 1 -DwarningAsError=true tests/lean/BandSpectrum.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.QuasiLocal.FermiDirac
lake env lean -j 1 -DwarningAsError=true tests/lean/FermiDirac.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.QuasiLocal.ChemicalPotential
lake env lean -j 1 -DwarningAsError=true tests/lean/ChemicalPotential.lean
lake --no-cache --wfail build ProjectKoios.CondensedMatter.Bloch.ThermalDensity
lake env lean -j 1 -DwarningAsError=true tests/lean/ThermalDensity.lean
lake env lean ProjectKoios/Audit.lean

echo "audit passed: no admitted declaration markers in repository-owned Lean sources"
