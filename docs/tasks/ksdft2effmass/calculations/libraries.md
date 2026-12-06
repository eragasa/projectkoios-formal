# Library bindings for calculation numerics

[Calculation worklist](index.md) · [First box slice](box.md)

Use the already pinned libraries: Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/core and PhyslibAlpha from the same checkout `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, Lean 4.36.0. No dependency change is needed for this first slice. Adequate native results are instantiated, not reimplemented. Missing bridges remain mathematical work, not assumed endpoint fields.

The native-API probe co-imports Mathlib, Physlib and PhyslibAlpha and checks the declarations named below where indicated. This is bounded compatibility/API evidence, not a whole-library proof-cone audit, compiler/backend audit or proof that a calculation meets the hypotheses.

## Box

- **Mathlib:** `Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds`, especially `Real.abs_sub_sin_le`, `Real.sin_sq_le_sq` and `Real.sin_sq_eq_half_sub`. These supply the analytical remainder and cosine/sine conversion used in the [started proof](box.md).
- **Physlib:** `QuantumMechanics.InfiniteSquareWell`, `.well`, `.measure`, `.HS` and `.m_pos`, from `Physlib/QuantumMechanics/InfiniteSquareWell/Basic.lean`; `Constants.ℏ` supplies the declared positive physical scalar, not a measurement-validation theorem.
- **Important gap:** the square-well Hamiltonian, ESA and quantum-system entries in that pinned core file are **informal declarations**. They cannot be consumed as proved Hamiltonian/domain/spectrum results. The initial prototype uses the real well parameter carrier and proves scalar scaling, not an invented continuum operator.
- **Existing Formal consumer:** `ProjectKoios.QuantumMechanics.Piab1d.map_dirichletHamiltonian_mulVec_canonicalMode_cosine` supplies the exact finite canonical-mode equation. The source has a negative kinetic-scale convention; it must be reconciled explicitly with the positive physical kinetic prefactor.
- **PhyslibAlpha:** the [domain-aware spectral API](#physical-operators-and-domains) is relevant only after a concrete Dirichlet realization and its spectral/domain data are constructed. Supplying that structure by assumption does not close the missing operator bridge.

## Oscillator

- **Mathlib:** reuse `Polynomial.physHermite` and the existing adopted Hermite/Gaussian analysis, finite matrix norms and inverse-square-root machinery.
- **Physlib:** `QuantumMechanics.HarmonicOscillator.hamiltonian`, `.eigenEnergy`, `.eigenstates_orthonormal` and `.hamiltonian_eigenstate` are checked native declarations; the last retains its actual domain premise. Characteristic length and physical $\hbar$ scaling remain explicit.
- **PhyslibAlpha:** `QuantumMechanics.HarmonicOscillator.toLadderSystem` and `.hasVacuum_vacuumGaussian` are checked native extensions from `PhyslibAlpha/QuantumMechanics/HarmonicOscillator/{LadderSystem,Vacuum}.lean`. Alpha is the source tier, not an extra namespace invented around these declarations.
- **Missing numerics:** finite-box tails, rounded Hermite evaluation, sampled Gram conditioning, quadrature and FD/operator error. Existing oscillator/completeness work is reused rather than restarted.

## Physical operators and domains

- **Mathlib:** `MeasureTheory.Lp`, continuous linear maps/isometries, integrability, measure restriction, derivatives and the appropriate bounded spectral/functional-calculus results.
- **Physlib:** `QuantumMechanics.SpaceDHilbertSpace` and the `LinearPMap` domain/adjoint/closure machinery; checked `LinearPMap.resolvent` and `.resolventSet` are domain-aware partial-map APIs, not inverses available at every energy.
- **PhyslibAlpha:** checked `PhyslibAlpha.ProbabilisticTheory.QuantumMechanics.DomainAwareSelfAdjointSpectralTheorem`, `.mem_domain_iff` and `.unitaryConj`, in `PhyslibAlpha/ProbabilisticTheory/HilbertSpace/Unbounded/SelfAdjointSpectralTheorem.lean`. This API retains self-adjointness, weak reconstruction, integrability and equality with the square-moment domain.
- **Missing bridge:** construct the actual physical operator/resolution, discharge its hypotheses, and map the finite approximation into it. Neither a field name nor a successful external SCF proves those facts. No unbounded norm comparison is replaced by bounded matrix algebra.

## Geometry and units

- **Mathlib:** real/complex finite matrices, Gram forms, positive definiteness, linear isometries and Kronecker/tensor products support geometry, ordering and exact coordinate identities.
- **Physlib:** use the unit-scaling contracts in `Physlib/Units/{UnitDependent,WithDim/Basic}.lean`, including `UnitDependent.scaleUnitEquiv` and `WithDim`. Their conversion rules need an actual correspondence to the runtime unit quantities; equal unit labels are not that proof.
- **PhyslibAlpha:** add only when a specific physical model requires an Alpha construction. Generic Gram, finite-index, wrap and stencil lemmas should not acquire an unnecessary Alpha dependency. PhysKit remains the runtime owner of lattice primitives.

## Quadrature

- **Mathlib:** checked **root-namespace** `trapezoidal_error_le_of_c2` in `Mathlib/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule.lean`; the filename does not put this declaration in `intervalIntegral`. It bounds the error using a second-derivative bound, positive panel count and the actual interval assumptions.
- **Physlib/core:** Hilbert-space integrals, inner products and physical normalization identify what is being integrated.
- **PhyslibAlpha:** spectral scalar/diagonal measures and square-moment domains are relevant for spectral integrals; they are not a replacement for the spatial quadrature rule.
- **Missing bridge:** identify owner nodes, panel count, weights and sample/rounding errors. Reuse the [shared numerical work](../../numerics/index.md), including the distinction between node count and panel count.

## Fourier and curvature

- **Mathlib:** complex exponential, finite additive groups/characters, finite sums, differentiation and norm inequalities; reuse the existing Formal finite Fourier/Parseval/least-squares results over those native carriers.
- **Physlib/core and Alpha:** supply physical state/operator and domain-preserving representation maps where an operator interpretation is claimed. Neither library is asserted here to provide a complete periodic Bloch/Wannier reduction or a verified FFT implementation.
- **Missing bridge:** actual centered/shifted phases, complete inventories, Nyquist representatives, coefficient provenance, derivative coordinates, finite versus infinite tails and numerical reduction schedules. Scalar band interpolation does not construct Wannier orbitals.

## Spectral and frame errors

- **Mathlib:** finite complex inner-product spaces, Hermitian spectral theory, matrix/operator norms, positive-definite forms and the relevant functional calculus; use the current Formal maximum/Weyl, RMS/Hoffman–Wielandt and supplied-polar frame/compression results.
- **Physlib/core:** identifies the physical Hilbert-space operator and its domain. **PhyslibAlpha:** `.unitaryConj` transports an already established domain-aware spectral resolution through an actual linear isometry equivalence.
- **Missing numerics:** eigensolver/SVD residuals and ordering, lower singular-value bounds, rank-deficient completion, polar perturbation stability and approximate isometry. No exact supplied-witness result verifies a backend SVD call by itself.

## Resolvents and roots

- **Mathlib:** finite determinants/inverses, ordered real analysis, continuity, differentiation and intermediate-value/monotonicity arguments. Reuse the existing finite rank-one determinant/resolvent algebra.
- **Physlib/core:** checked unbounded resolvent-set conventions. **PhyslibAlpha:** the domain-aware spectral measure is relevant when deriving an infinite-dimensional spectral/resolvent statement, not a substitute for the actual finite oracle's hypotheses.
- **Missing numerics:** evaluate/bound the primitive fiber inverses and local Green sum, prove ground-sector coupling and root uniqueness, then justify interval/sign/bisection steps without trusting a rounded sign or supplied output root.

## Quadratics and certificates

- **Mathlib:** real quadratic forms, positive-definite matrices, Cauchy–Schwarz, compactness/continuity and exact rational/order arithmetic; reuse the existing rank-two loss, admissible geometry, finite decision and checker-soundness work.
- **Physlib/core or Alpha:** used only to bind the originating physical operator, state identification or spectral convention. Ellipse geometry and separation inequalities are generic mathematics, not a reason to invent a physics wrapper.
- **Missing bridge:** exact/enclosing coefficients, clipping and rank premises, complete alignment inventory, outward bounds and result decoding. Numerical near-diagonality is not exact simultaneous diagonal structure; post-hoc threshold curves retain that premise gap.

## Spin

- **Mathlib:** complex matrices, tensor/Kronecker products and inner-product spaces. **Physlib/core:** the native Pauli matrices in `Physlib/Relativity/PauliMatrices/Basic.lean`. **PhyslibAlpha:** `PhyslibAlpha/QuantumMechanics/AngularMomentum/{SpinHalf,SpinOrbit}.lean` supplies relevant representation-level spin/Pauli and coupled spin–orbit algebra; this pass inspects those source surfaces but does not qualify a whole SOC proof cone.
- Reuse the existing Formal spin lift, permutation/frame covariance, Pauli decomposition and partial-trace projection. Missing runtime refinement or a physical SOC Hamiltonian is not supplied by those exact finite identities.

## Topology and localization

- **Mathlib:** finite products, complex phases, norm/continuity/compactness tools and appropriate topology. Existing Formal loop/Bargmann/Wilson identities supply finite invariance under explicit nonvanishing/orientation hypotheses.
- **Physlib/core and Alpha:** provide applicable state/operator carriers and representation transport. This inspection locates no ready-made theorem certifying the retained Chern diagnostics, Wannier90 convergence, global optimizer, optimizer-basin classification or experimental localization estimates.
- Preserve the missing gap/nonvanishing, branch/integrality, global-frame and quadrature/refinement obligations; preserve negative optimizer evidence. Alpha's maturity label is not itself an axiom verdict, nor does importing it discharge these obligations.

## Placement and trust

Extend the appropriate existing Mathlib/Physlib/PhyslibAlpha semantic API only where a needed declaration is absent. New generic staging mirrors its intended Mathlib file and has a real consumer outside staging; physics extensions retain the actual upstream carrier and declaration namespace. Application assumptions and source/evidence metadata stay local. No duplicate format, state-space, Hamiltonian or broad compatibility facade is introduced.

A source/API map is not whole-library acceptance. Selected axiom reports, computational replacements and actual consumers must be examined for each production slice. The [private FloatLib/LeanCert probes](../../numerics/library-probe.md) remain historical evidence for their own profiles. The separately authorized [word-level dot-product integration](../../numerics/dot-product.md) now adopts narrow pinned decoder/bound APIs and proves acceptance soundness, but supplies no authenticated KSD calculation data or Python/BLAS/CPU conformance.
