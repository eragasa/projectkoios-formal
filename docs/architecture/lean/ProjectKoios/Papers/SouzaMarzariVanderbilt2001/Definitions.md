# SMV source-order definitions

Source: [`ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.lean`](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.lean). Namespace: `ProjectKoios.Papers.SouzaMarzariVanderbilt2001`. This page mirrors the integrated source. Read the [mathematical walkthrough](index.md) first and the [source leaf](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) for source identity, authoritative source-mirrored status and integration evidence.

Exact source equations are preserved with their display keys in the [numbered source record](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md): [SouzaMarzariVanderbilt2001, Eqn. (1)] through [SouzaMarzariVanderbilt2001, Eqn. (5)], and [SouzaMarzariVanderbilt2001, Eqn. (7)]. The unproved decomposition is [SouzaMarzariVanderbilt2001, Eqn. (6)].

## Role and dependencies

The module supplies the source-order objects used before disentanglement: a normalized-coordinate Wannier transform, pointwise gauge actions, position moments, local overlaps and a finite weighted overlap-loss functional. It is a work-specific binding, not a replacement quantum-state, frame or numerical backend framework. Public imports are native multivariate torus Fourier analysis, the existing BandGauge finite-frame API and the existing normalized product-torus measure.

## Wannier transform: equation (1)

`wannierState blochState band cell` integrates `UnitAddTorus.mFourier (-cell)` times the supplied state field over `NormalizedProductTorus (Fin 3)` with `normalizedProductTorusMeasure (Fin 3)`. The measure is explicitly the product of period-one circle Haar probability measures. The cell index is an integer triple; the band type need not be finite for this definition.

The negative Fourier character fixes the phase sign and its normalized-coordinate $2\pi$. The physical Brillouin-cell geometry, units and change of variables absorbing $v/(8\pi^3)$ are not constructed. Periodicity of the supplied field is a consequence of its torus domain as a mathematical function, not a proof that an external Bloch calculation satisfies the source's boundary/sewing convention.

The codomain is any complex normed space. Neither `CompleteSpace State` nor integrability is a hypothesis of the definition. At the pinned Mathlib revision, [`MeasureTheory.integral`](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/Basic.lean#L154-L162) returns zero for an incomplete codomain or a nonintegrable integrand. A nonzero physical transform, Fourier inversion, orthonormality, localization and a state-space realization therefore need actual analytical hypotheses and proofs; a total value of this definition supplies none of them.

## Gauge actions: equations (2)–(3)

`scalarGaugeAction` multiplies the state by a supplied element of `unitary ℂ` at the same momentum. The scalar is constrained to unit modulus; no real phase lift, branch choice or regularity is specified. The state only needs the algebraic complex module structure for this action.

`compositeGaugeAction` delegates to the existing right action `rightUnitaryFrame`. It maps $F(k)$ to $F(k)U(k)$, not $U(k)F(k)$, and uses the established matrix-unitary type. Only the retained labels must be finite for this multiplication. It is a pointwise change of retained coordinates, not subspace selection, a smooth gauge, a sewn loop or a localization theorem.

## Position moments and spread: equation (4)

`wannierPositionMean` is the vector integral of $|w_n(x)|^2r(x)$. `wannierSquaredPositionMoment` is the real integral of $\lVert r(x)\rVert^2|w_n(x)|^2$. `totalQuadraticSpread` sums their difference $s_n-\lVert\bar r_n\rVert^2$ over a finite band type. The caller supplies the scalar amplitudes, the position-space measure and a coordinate map into the three-dimensional real Euclidean space.

The value is not restricted to normalized amplitudes or finite moments. Those conditions are needed for the intended physical variance interpretation; spread nonnegativity is not a current theorem. The position amplitudes are not automatically the `State`-valued output of `wannierState`. No map between these interfaces, choice of amplitude representative, physical position operator or units is supplied by these definitions.

## Neighbor overlap: equation (5)

`neighborOverlap frame k b` is $(F(k))^\dagger F(k+b)$. Rows of the result label the first frame's columns and columns label the neighbor's columns. The finite ambient index supplies the exact Euclidean inner-product sum. Momentum only has an `Add` operation at this layer: neither a physical lattice nor group, geometry, endpoint identification or source-mesh authentication is inferred.

A raw `ComplexFrame` remains a complex matrix. Orthonormality, full column rank, an independently chosen physical retained subspace and an actual coordinate representation are not built into this input.

## Finite weighted functional: equation (7)

`finiteGaugeInvariantSpread` sums the overlap loss over every element of the finite momentum type and an explicit displacement `Finset`, then multiplies by the inverse mesh cardinality. It keeps the source's retained count, displacement weights and $N_{\mathrm{kp}}^{-1}$ normalization visible. Source-facing use requires a nonempty faithful mesh, the intended displacement inventory and whatever weight/stencil conditions its mathematical claims need.

The function accepts arbitrary signed weights and nonorthonormal frames. Empty types are handled by totalized real arithmetic, not a physical empty-mesh convention. The definition's source name does not itself prove gauge invariance or positivity; `Spillage.lean` separately proves exact pointwise-unitary invariance for orthonormal frame families, nonnegativity of each local spillage, global finite nonnegativity under explicit nonnegative weights, and zero spillage iff the endpoint projector matrices are equal. Equation (6)'s decomposition, the sign of a source finite-difference stencil, and consistency with a continuum spread remain unproved.

## Actual consumers and evidence boundary

[`Spillage.lean`](Spillage.md) consumes `neighborOverlap` in `neighborSpillage`, combines that definition with `finiteGaugeInvariantSpread` in its exact equation (8) rewrite, proves local and global invariance under `compositeGaugeAction`, and proves local nonnegativity, conditional weighted-global nonnegativity, and the zero/projector-equality characterization for orthonormal frames. [`SMVDefinitions.lean`](../../../../../../tests/lean/SMVDefinitions.lean) checks zero-field/zero-spread cases, identity gauge actions, overlap orientation and an empty displacement inventory. These are exact controls, not physical or numerical validation.

The shared manifest and Audit own declaration/axiom status. The source leaf links the integrated-tree targeted evidence separately from the earlier isolated author receipts. This page adds no declaration, status row or accepted-reading status.
