# Lean source documentation

This tree mirrors the **current repository-owned Lean source paths**. For a source file `ProjectKoios/<Subject>/<Module>.lean`, the corresponding module documentation is `docs/architecture/lean/ProjectKoios/<Subject>/<Module>.md`. Relative subject paths, spelling and case follow actual source files, not a proposed future layout or declaration-namespace guess.

A module page documents its source's mathematical/physical role, actual declarations, imports/consumers, significant assumptions and source provenance. It is supplementary documentation, not a duplicate theorem-status ledger or replacement for the owning module's Lean-native docstrings and proof schematic. An absent page means documentation is not yet mirrored, not that the source is absent or unproved.

## Mirrored modules

| Current Lean source | Mirrored module documentation |
|---|---|
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean` | [SingularValues — multiplicity-sensitive Gram trace identities](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.lean` | [UnitaryProcrustes — endpoint bounds and exact singular-value formulas](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean` | [PolarDecomposition — exact factors, uniqueness and square spectral sets](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean` | [Ky Fan — finite orthonormal-family maximum](ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean` | [Ky Fan — matrix leading eigenframe](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/Orthonormalization.lean` | [Gram inverse-square-root orthonormalization](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/Orthonormalization.md) |
| `ProjectKoios/Mathematics/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` | [C⋆-algebra order and distance](ProjectKoios/Mathematics/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.md) |
| `ProjectKoios/Mathematics/Analysis/Matrix/Order.lean` | [Nearest positive semidefinite matrix](ProjectKoios/Mathematics/Analysis/Matrix/Order.md) |
| `ProjectKoios/Mathematics/Analysis/Matrix/PositivePartError.lean` | [Spectral-clipping error bound](ProjectKoios/Mathematics/Analysis/Matrix/PositivePartError.md) |
| `ProjectKoios/Numerics/Certificates/PositivePart.lean` | [Word-level spectral-clipping checker](ProjectKoios/Numerics/Certificates/PositivePart.md) |
| `ProjectKoios/Numerics/Resources/PeakMemory.lean` | [Peak charge over a trace](ProjectKoios/Numerics/Resources/PeakMemory.md) |
| `ProjectKoios/Numerics/Search/DepthFirst.lean` | [Guarded depth-first traversal](ProjectKoios/Numerics/Search/DepthFirst.md) |
| `ProjectKoios/Numerics/Search/BoundedParallel.lean` | [Ready records and handoff copies](ProjectKoios/Numerics/Search/BoundedParallel.md) |
| `ProjectKoios/Mathematics/Topology/MetricSpace/Lipschitz/LowerBound.lean` | [Lower estimate from a Lipschitz center](ProjectKoios/Mathematics/Topology/MetricSpace/Lipschitz/LowerBound.md) |
| `ProjectKoios/Numerics/Search/CoverRefinement.lean` | [Cover-or-gap invariant](ProjectKoios/Numerics/Search/CoverRefinement.md) |
| `ProjectKoios/Numerics/Search/LipschitzRegionBounds.lean` | [Regional lower enclosure](ProjectKoios/Numerics/Search/LipschitzRegionBounds.md) |
| `ProjectKoios/Numerics/Pareto/Certification.lean` | [Fixed-cap pruning and closure](ProjectKoios/Numerics/Pareto/Certification.md) |
| `ProjectKoios/Numerics/Search/ParallelWorkAccounting.lean` | [Logical ticket conservation](ProjectKoios/Numerics/Search/ParallelWorkAccounting.md) |
| `ProjectKoios/Numerics/Pareto/ParallelMemory.lean` | [Peak charge during handoff](ProjectKoios/Numerics/Pareto/ParallelMemory.md) |
| `ProjectKoios/Numerics/Pareto/DepthFirstMemory.lean` | [Sequential depth-first memory bound](ProjectKoios/Numerics/Pareto/DepthFirstMemory.md) |
| `ProjectKoios/Numerics/Pareto/MemoryUse.lean` | [Pending, scratch and certificate charges](ProjectKoios/Numerics/Pareto/MemoryUse.md) |
| `ProjectKoios/Numerics/Certificates/PositivePartSnapshot.lean` | [Packed spectral-clipping boundary](ProjectKoios/Numerics/Certificates/PositivePartSnapshot.md) |
| `ProjectKoios/Papers/Higham1986/HermitianPolarFactor.lean` | [Higham's Hermitian polar factor](ProjectKoios/Papers/Higham1986/HermitianPolarFactor.md) |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean` | [Frame spillage and projector geometry](ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.md) |
| `ProjectKoios/Papers/Lowdin1950/SymmetricOrthonormalization.lean` | [Löwdin source adapter](ProjectKoios/Papers/Lowdin1950/SymmetricOrthonormalization.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.lean` | [SMV definitions](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Spillage.lean` | [SMV spillage](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Spillage.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Disentanglement.lean` | [SMV common-window adaptation](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Disentanglement.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.lean` | [SMV current-window constrained selection](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Initialization.lean` | [SMV projected-trial initialization](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Initialization.md) |
| `ProjectKoios/OperatorReduction/FiniteFrame.lean` | [FiniteFrame — semantic retained states, selected subspace and right gauge](ProjectKoios/OperatorReduction/FiniteFrame.md) |
| `ProjectKoios/OperatorReduction/FrameRepresentation.lean` | [FrameRepresentation — coordinate binding and matrix right action](ProjectKoios/OperatorReduction/FrameRepresentation.md) |
| `ProjectKoios/BandGauge/Alignment/TrialOverlapWhitening.lean` | [Whitening and trial-space enlargement](ProjectKoios/BandGauge/Alignment/TrialOverlapWhitening.md) |
| `ProjectKoios/BandGauge/Alignment/FiniteFrame.lean` | [Legacy frame-coordinate algebra — unchanged public API](ProjectKoios/BandGauge/Alignment/FiniteFrame.md) |
| `ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean` | [Finite trigonometric normalization — actual counting sums](ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.md) |
| `ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.lean` | [Finite product-vector inner products and geometry](ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.md) |
| `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Spectrum.lean` | [Prescribed finite eigenbasis representation](ProjectKoios/Mathematics/Analysis/InnerProductSpace/Spectrum.md) |
| `ProjectKoios/Mathematics/LinearAlgebra/Matrix/Basis.lean` | [Algebraic diagonal coordinates and intertwining](ProjectKoios/Mathematics/LinearAlgebra/Matrix/Basis.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FiniteDifference.lean` | [Spectrum-independent stencil/corner construction](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FiniteDifference.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Spectrum.lean` | [Exact scalar mode analysis and comparison bridges](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Spectrum.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean` | [Finite rectangular product-grid box and actual eigenbasis](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean` | [Concrete retained-state control — actual span/frame and invariant projection](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean` | [Explicit finite sine basis — normalization, span and energy levels](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.md) |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean` | [Unit-aware finite box — quantities, covariance and scalar bridge](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.md) |
| `ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean` | [LocalDensity — deferred DFT track](ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md) |
| `ProjectKoios/Mathematics/Analysis/Matrix/PosDef.lean` | [Matrix scalar floors](ProjectKoios/Mathematics/Analysis/Matrix/PosDef.md) |
| `ProjectKoios/Mathematics/Analysis/Matrix/Normed.lean` | [Frobenius multiplication and Sylvester bounds](ProjectKoios/Mathematics/Analysis/Matrix/Normed.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/MixedOuterWindow.lean` | [Mixed input and frozen current-window selection](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/MixedOuterWindow.md) |
| `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/InitializationWitness.lean` | [Initialization residual bounds](ProjectKoios/Papers/SouzaMarzariVanderbilt2001/InitializationWitness.md) |
| `ProjectKoios/Numerics/Certificates/ComplexBinary64.lean` | [Complex binary64 matrix words](ProjectKoios/Numerics/Certificates/ComplexBinary64.md) |
| `ProjectKoios/Numerics/Certificates/SMVInitialization.lean` | [Exact- and approximate-root initialization checkers](ProjectKoios/Numerics/Certificates/SMVInitialization.md) |
| `ProjectKoios/Numerics/Certificates/SMVInitializationControls.lean` | [Inspectable matrix conditions and generic controls](ProjectKoios/Numerics/Certificates/SMVInitializationControls.md) |
| `ProjectKoios/Numerics/Certificates/FrozenSelection.lean` | [Frozen-window selected-range and score checker](ProjectKoios/Numerics/Certificates/FrozenSelection.md) |
| `ProjectKoios/BandGauge/Fourier/Gauge/CharacterLocalitySeparation.lean` | [Variable character mixing and spectrum/locality separation](ProjectKoios/BandGauge/Fourier/Gauge/CharacterLocalitySeparation.md) |
| `ProjectKoios/BandGauge/Fourier/Gauge/OnsiteLocality.lean` | [Onsite variance and relative-gauge commutation](ProjectKoios/BandGauge/Fourier/Gauge/OnsiteLocality.md) |
| `ProjectKoios/Mathematics/Analysis/Matrix/HermitianFunctionalCalculus.lean` | [Rectangular Hermitian spectral intertwining](ProjectKoios/Mathematics/Analysis/Matrix/HermitianFunctionalCalculus.md) |
| `ProjectKoios/BandGauge/Projection/CompressionEigenpairs.lean` | [Lifted eigenvalue equations and square defect](ProjectKoios/BandGauge/Projection/CompressionEigenpairs.md) |
| `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.lean` | [Nested projection residuals](ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.md) |
| `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/Budget.lean` | [Prediction-space distance budgets](ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/Budget.md) |
| `ProjectKoios/BandGauge/Projection/ParetoLeakageExample.lean` | [Exact leakage tradeoff](ProjectKoios/BandGauge/Projection/ParetoLeakageExample.md) |
| `ProjectKoios/CondensedMatter/Bloch/CartesianHoppingDerivatives.lean` | [Cartesian hopping-entry derivatives](ProjectKoios/CondensedMatter/Bloch/CartesianHoppingDerivatives.md) |
| `ProjectKoios/BandGauge/Projection/OrderedSpectralLipschitz.lean` | [Lipschitz bound for ordered spectral RMS](ProjectKoios/BandGauge/Projection/OrderedSpectralLipschitz.md) |
| `ProjectKoios/BandGauge/Projection/OrderedSpectralBudget.lean` | [Ordered spectrum under an action budget](ProjectKoios/BandGauge/Projection/OrderedSpectralBudget.md) |
| `ProjectKoios/BandGauge/Projection/OperatorModelComparison.lean` | [Fixed-frame action models](ProjectKoios/BandGauge/Projection/OperatorModelComparison.md) |
| `ProjectKoios/BandGauge/Projection/CompressionFunctionalCalculus.lean` | [Invariant compression and spectral functions](ProjectKoios/BandGauge/Projection/CompressionFunctionalCalculus.md) |
| `ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.lean` | [Uniform-mesh integer-displacement aliasing](ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.md) |
| `ProjectKoios/BandGauge/Fourier/Support/WeightedMeshLift.lean` | [Supplied weighted lifts and adjoint pairing](ProjectKoios/BandGauge/Fourier/Support/WeightedMeshLift.md) |
| `ProjectKoios/CondensedMatter/Bloch/BandSpectrum.lean` | [Complete ordered bands under an exact right gauge](ProjectKoios/CondensedMatter/Bloch/BandSpectrum.md) |
| `ProjectKoios/CondensedMatter/QuasiLocal/FermiDirac.lean` | [Independent binary-mode grand-canonical occupations](ProjectKoios/CondensedMatter/QuasiLocal/FermiDirac.md) |
| `ProjectKoios/CondensedMatter/QuasiLocal/ChemicalPotential.lean` | [Finite weighted count and the unique interior chemical potential](ProjectKoios/CondensedMatter/QuasiLocal/ChemicalPotential.md) |
| `ProjectKoios/CondensedMatter/Bloch/ThermalDensity.lean` | [Joint occupation/observable covariance and common count root](ProjectKoios/CondensedMatter/Bloch/ThermalDensity.md) |

Only the listed modules have mirrored pages from these bounded inspections; this is not complete coverage of the Lean tree. No `Math/`, `Physics/` or per-work Papers source move is performed by documenting a module. When an authorized source path changes, update its mirror with the same exact path mapping and review all inbound links rather than retaining a misleading old-path facade.

## Same finite-well construction, spectrum and retention

The existing finite-matrix owner now separates [adopted construction](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/DirichletProblem.md), [rectangular construction](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularProblem.md), [actual parameter/position/operator correspondence](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/WellParameters.md), [full 1D decomposition](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SpectralDecomposition.md), and [same-parent time evolution](ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/TimeEvolution.md). The previously mirrored sine, units, product-spectrum and proper retained layers relocate under that same owner without changing their established namespaces or propositions. The [bounded consolidation crosswalk](../../audit/finite-well-consolidation.md) records source identity, exact scope and excluded unrelated work; it is intentionally outside this actual-module mirror.

## Separate architectural and planning documents

- [Scientific layer cake](../scientific-layers.md): semantic roles, target grouping and source attribution, not mirrored module implementation documentation.
- [Lean verification architecture](../lean-verification.md): general mathematical/checker responsibilities and planned byte/conformance boundaries.
- [Deferred local-XC migration draft](../../tasks/dft/kohn-sham/local-xc/index.md): future DFT mapping, not the current architecture pilot or an implemented source module.
- [Module layout](../../module-layout.md), [declaration manifest](../../theorem-manifest.md) and [Lean code standards](../../lean-code-standards.md): existing ownership, status and documentation authorities.

Do not place one-off migration plans, generic verification architecture or documents for nonexistent target modules in this mirror. General plans belong in the appropriate `docs/tasks/` subject; architecture decisions belong outside the mirrored module tree.
