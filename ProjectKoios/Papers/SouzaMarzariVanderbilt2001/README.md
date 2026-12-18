# Souza–Marzari–Vanderbilt 2001 source leaf

This work records source-order definitions, bounded finite-spillage results, a common-window adaptation of frozen-neighbor spectral selection, an unmixed current-outer-window constrained extension, frozen mixed current-window selection, and projected-trial-orbital initialization from Ivo Souza, Nicola Marzari, and David Vanderbilt, *Maximally Localized Wannier Functions for Entangled Energy Bands*, Physical Review B **65**, 035109 (2001), DOI `10.1103/PhysRevB.65.035109`.

## Mathematical guide and module documentation

Read [From Bloch states to neighboring-subspace spillage](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/index.md) for the science-first walkthrough: physical states versus finite coordinate frames, normalized Wannier phases, gauge actions, position moments, overlaps, the finite functional and the projector interpretation. It keeps the physical state space, spatial dimension, ambient coordinate count, retained count and momentum-mesh count separate, with missing analytical/representation bridges explicitly marked.

The actual-source module pages are [Definitions](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.md), [Spillage](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Spillage.md), [Disentanglement](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Disentanglement.md), [OuterWindow](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.md), [Initialization](../../../docs/architecture/lean/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Initialization.md), [ProjectorDistance](../../../docs/architecture/lean/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.md) and [Matrix Ky Fan](../../../docs/architecture/lean/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.md). The name “gauge-invariant spread” alone proves nothing; `SMV2001-SPREAD-LEM-002` establishes exact finite pointwise-unitary invariance for orthonormal frame families, `SMV2001-SPILLAGE-LEM-003` establishes local nonnegativity, `SMV2001-SPREAD-LEM-003` aggregates that inequality under explicit nonnegative weights, and `SMV2001-SPILLAGE-LEM-004` characterizes zero by endpoint-projector equality. These results do not prove equation (6), authenticate the signs of a source finite-difference stencil or establish continuum consistency. The guide also records the completeness/integrability boundary of the totalized Bochner integral and the absence of a proved map from the generic Wannier-state interface to scalar position amplitudes.

These pages explain the current construction alongside its owning Lean docstrings and complete proof companions. They introduce no additional declaration or status authority; the shared manifest and Audit, not these explanatory pages, own declaration status.

## Inspected source

- Version: public arXiv `cond-mat/0108084v1`, dated 4 August 2001, corresponding to the published article.
- SHA-256: `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`.
- Locators: Section II, equations (1)–(7), printed/PDF pp. 2–3; Section III.A gauge-invariance statement, printed/PDF p. 3; Section III.B, equations (8)–(9), printed/PDF p. 4; Section III.C, equations (10)–(18) and the largest-eigenvalue absolute-minimum statement, printed/PDF pp. 4–5; Section III.D, equations (22)–(23), printed/PDF p. 5.
- Access and rights boundary: public arXiv copy inspected for local reading; no PDF or transcript bytes are stored in this repository.
- Reading boundary: the separately owned authored note records a whole-paper sequential reading; this Formal leaf covers the opening definitions and bounded finite-spillage results described below.

## Preserved source equations

[The numbered source equations and adaptation boundaries](source-equations.md) retain the literal display key plus exact locator, for example [SouzaMarzariVanderbilt2001, Eqn. (22)] and [SouzaMarzariVanderbilt2001, Eqn. (23)]. Those equations have distinct projection and orthonormalization roles and are not merged under a page-only citation. The source labels are dossier-local display metadata, not accepted cross-repository citekeys.

## Covered definitions

[`Definitions.lean`](Definitions.lean) records the paper's opening definitions in source order:

- equation (1): a negative-phase Wannier transform on the explicit normalized three-torus, with Haar mass one and the physical prefactor absorbed into dimensionless reciprocal coordinates;
- equation (2): scalar multiplication by a pointwise unitary complex phase;
- equation (3): right multiplication of a column frame by a pointwise unitary matrix;
- equation (4): explicit first and squared-position moments and their finite total quadratic spread, retaining the caller-supplied position measure and coordinate map;
- equation (5): the overlap $F(k)^{\dagger}F(k+b)$;
- equation (7): the finite weighted gauge-invariant spread with explicit mesh cardinality, displacement inventory, and weights.

Equation (6), $\Omega=\Omega_{\mathrm I}+\widetilde\Omega$, is deliberately not promoted without the earlier Marzari–Vanderbilt definitions and decomposition argument. The normalized-torus form of equation (1) is an explicit coordinate adaptation; this leaf does not prove its change-of-variables equivalence to raw physical $d^3k$ measure and the factor $v/(8\pi^3)$.

## Covered claim

For equal-rank complex orthonormal frames at momentum labels $k$ and $k+b$, with overlap orientation $F(k)^{\dagger}F(k+b)$, the local spillage

$$
N-\sum_{m,n=1}^{N}\left|\left(F(k)^{\dagger}F(k+b)\right)_{mn}\right|^2
$$

equals

$$
\operatorname{Re}\operatorname{tr}\!\left(P_k\left(I-P_{k+b}\right)\right),
\qquad P_q=F(q)F(q)^{\dagger}.
$$

The formalization preserves the source’s complex adjoint, overlap orientation, equal-rank condition, right-coordinate frame convention, and $k+b$ neighbor orientation. The cross-overlap need not be invertible or full rank.

Equation (7) is encoded with an explicit finite mesh, displacement inventory, weights, and normalization. `SMV2001-SPREAD-LEM-001` formalizes equation (8) as the exact normalized weighted sum of named local spillages, and `SMV2001-SPILLAGE-LEM-001` formalizes the single-link identity in equation (9). `SMV2001-SPILLAGE-LEM-002` proves local invariance under independent endpoint right-unitary gauges, and `SMV2001-SPREAD-LEM-002` aggregates that result to the complete finite functional for an orthonormal frame family. `SMV2001-SPILLAGE-LEM-003` proves local nonnegativity, `SMV2001-SPREAD-LEM-003` proves global finite nonnegativity under explicit nonnegative displacement weights, and `SMV2001-SPILLAGE-LEM-004` proves that zero local spillage is equivalent to equality of the endpoint projector matrices.

For a common-window adaptation of [SouzaMarzariVanderbilt2001, Eqn. (12)] and [SouzaMarzariVanderbilt2001, Eqn. (17)], freeze neighboring projectors and form $K(k)=\sum_bw_bP_{\mathrm{previous}}(k+b)$. All neighbors and unrestricted candidates are assumed to lie in that same entire finite space; the source's distinct current outer window is not imposed. Under exact neighboring orthonormality, nonnegative weights and retained rank no larger than ambient dimension, `SMV2001-DISENTANGLE-THM-001` proves that the frame of leading eigenvectors of $K(k)$ minimizes the equation (12) weighted local spillage over every exact orthonormal candidate frame. `SMV2001-DISENTANGLE-LEM-007` proves the equation (18) value $N\sum_bw_b-\sum_{m=0}^{N-1}\lambda_m(K(k))$. Eigenvalue ties are allowed; no uniqueness, coupled-iteration convergence, mixing stability or numerical diagonalization claim is made.

[`OuterWindow.lean`](OuterWindow.lean) adds the distinct current-window constraint: supply an exact outer isometry $B_k$, form $Z=B_k^\dagger K(k)B_k$, select its leading coefficient frame $C$, and return $B_kC$. `SMV2001-OUTERWINDOW-LEM-002` proves the equation (21) bra-ket entries; `LEM-003/004` prove orthonormality and native range containment; `SMV2001-OUTERWINDOW-THM-001` proves minimal weighted spillage among all orthonormal ambient candidates contained in that range. `LEM-005` gives the equation (18) value using the leading eigenvalues of $Z$, not $K(k)$. Neighboring frames may lie outside the current window. This **adapts** [SouzaMarzariVanderbilt2001, Eqn. (21)] to the unmixed case $\alpha=1$ of [SouzaMarzariVanderbilt2001, Eqn. (20)]; no mixing recurrence or ambient eigenvector equation is claimed.

[`MixedOuterWindow.lean`](MixedOuterWindow.lean) records the equation (20) recurrence for an explicitly supplied output history and proves preservation of positive contractions. Equation (21) compresses the weighted mixed inputs into the current window; the lifted leading frame maximizes that frozen trace score. A mixed input need not be idempotent, and neither the invariant nor the block maximum proves descent or convergence of the coupled algorithm. The separate complete dossiers cover [input bounds](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-001-mixed-input-bounds.tex) and [frozen-window optimality](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-002-frozen-mixed-window-score.tex).

For the Section III.D initial guess, `Initialization.lean` defines the equation (22) coefficient matrix $A=B^\dagger G$, the projected trial frame $\Phi=BA$, and the equation (23) overlap $S=A^\dagger A$. This SMV $S$ is the full Gram matrix and is distinct from Löwdin's 1950 overlap correction satisfying $I+S=G$. Under exact outer-frame orthonormality it proves $\Phi^\dagger\Phi=S$ and identifies $\Phi S^{-1/2}$ with the Löwdin 1950 symmetric orthonormalization. Positive definiteness of $S$ then yields exact orthonormality and the reconstruction $Q\sqrt S=\Phi$. Full projected rank is explicit; the declarations remain total for zero retained rank, while source-facing use must separately establish a positive band count. No pseudoinverse, numerical rank threshold, SVD authentication, inner-window constraint or iteration theorem is inferred.

[`InitializationWitness.lean`](InitializationWitness.lean) derives frame-error bounds from reconstruction residuals for the specific ordered-trial frame, not just its projector. The [exact-root bound](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-001-exact-root-residual.tex) uses a positive root floor to derive full projected rank; the [approximate-root bound](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-002-approximate-root-residual.tex) requires overlap positivity independently and charges the square residual. These are reader-derived consequences of equations (22)–(23), not numerical estimates printed by the authors. Logical-word checkers live separately in [`Numerics/Certificates/SMVInitialization.lean`](../../Numerics/Certificates/SMVInitialization.lean); they do not authenticate a runtime call. Fresh integrated evidence is [AUD-VAL-229](../../../docs/audit/trusted-base-audit.md#aud-val-229).

## Formal ownership

- Reusable mathematics: [`ProjectorDistance.lean`](../../Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean)
  - `MATH-MATRIX-PROJECTOR-DEF-001` — `ProjectKoios.Matrix.frameSpillage`.
  - `MATH-MATRIX-PROJECTOR-LEM-001` — `ProjectKoios.Matrix.frameSpillage_eq_re_trace_projector_mul_complement`.
  - `MATH-MATRIX-PROJECTOR-LEM-002` — `ProjectKoios.Matrix.frameSpillage_nonneg`.
  - `MATH-MATRIX-PROJECTOR-LEM-003` — `ProjectKoios.Matrix.frameSpillage_eq_zero_iff_projector_eq`.
- Reusable inner-product spectral mathematics: [`KyFan.lean`](../../Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean)
  - `MATH-INNERPRODUCT-SPECTRAL-LEM-001` — `ProjectKoios.LinearMap.symmetric_re_inner_eq_eigenvalue_sum`.
  - `MATH-INNERPRODUCT-SPECTRAL-DEF-001` — `ProjectKoios.LinearMap.leadingEigenvectorFamily`.
  - `MATH-INNERPRODUCT-SPECTRAL-LEM-002` — `ProjectKoios.LinearMap.leadingEigenvectorFamily_orthonormal`.
  - `MATH-INNERPRODUCT-SPECTRAL-LEM-003` — `ProjectKoios.LinearMap.leadingEigenvectorFamily_score`.
  - `MATH-INNERPRODUCT-SPECTRAL-THM-001` — `ProjectKoios.LinearMap.sum_re_inner_le_sum_leading_eigenvalues`.
- Reusable matrix spectral mathematics: [`KyFan.lean`](../../Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean)
  - `MATH-MATRIX-SPECTRAL-DEF-001` — `ProjectKoios.Matrix.leadingEigenframe`.
  - `MATH-MATRIX-SPECTRAL-LEM-001` — `ProjectKoios.Matrix.leadingEigenframe_isOrthonormal`.
  - `MATH-MATRIX-SPECTRAL-LEM-002` — `ProjectKoios.Matrix.leadingEigenframe_score`.
  - `MATH-MATRIX-SPECTRAL-THM-001` — `ProjectKoios.Matrix.re_trace_compression_le_leadingEigenframe`.
- Source-order definitions: [`Definitions.lean`](Definitions.lean)
  - `SMV2001-WANNIER-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierState`.
  - `SMV2001-GAUGE-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.scalarGaugeAction`.
  - `SMV2001-GAUGE-DEF-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.compositeGaugeAction`.
  - `SMV2001-SPREAD-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierPositionMean`.
  - `SMV2001-SPREAD-DEF-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierSquaredPositionMoment`.
  - `SMV2001-SPREAD-DEF-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.totalQuadraticSpread`.
  - `SMV2001-OVERLAP-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborOverlap`.
  - `SMV2001-SPREAD-DEF-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread`.
- Work-specific spillage binding: [`Spillage.lean`](Spillage.lean)
  - `SMV2001-SPILLAGE-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage`.
  - `SMV2001-SPREAD-LEM-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread_eq_weighted_neighborSpillage`.
  - `SMV2001-SPILLAGE-LEM-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage_eq_trace_projector_complement`.
  - `SMV2001-SPILLAGE-LEM-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage_compositeGaugeAction`.
  - `SMV2001-SPREAD-LEM-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread_compositeGaugeAction`.
  - `SMV2001-SPILLAGE-LEM-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage_nonneg`.
  - `SMV2001-SPREAD-LEM-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread_nonneg`.
  - `SMV2001-SPILLAGE-LEM-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage_eq_zero_iff_projector_eq`.
- Projected-trial-orbital initialization: [`Initialization.lean`](Initialization.lean)
  - `SMV2001-INITIALIZATION-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.trialProjectionCoefficients`.
  - `SMV2001-INITIALIZATION-DEF-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.projectedTrialFrame`.
  - `SMV2001-INITIALIZATION-DEF-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.projectedTrialOverlap`.
  - `SMV2001-INITIALIZATION-DEF-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.lowdinInitialFrame`.
  - `SMV2001-INITIALIZATION-LEM-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.projectedTrialFrame_gram_eq_overlap`.
  - `SMV2001-INITIALIZATION-LEM-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.lowdinInitialFrame_eq_outer_mul_coefficients`.
  - `SMV2001-INITIALIZATION-LEM-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.lowdinInitialFrame_eq_symmetricOrthonormalization`.
  - `SMV2001-INITIALIZATION-LEM-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.lowdinInitialFrame_isOrthonormal`.
  - `SMV2001-INITIALIZATION-LEM-005` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.lowdinInitialFrame_mul_sqrt_overlap`.
- Frozen-neighbor subspace selection: [`Disentanglement.lean`](Disentanglement.lean)
  - `SMV2001-DISENTANGLE-DEF-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborOperator`.
  - `SMV2001-DISENTANGLE-DEF-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborObjective`.
  - `SMV2001-DISENTANGLE-DEF-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborSpillage`.
  - `SMV2001-DISENTANGLE-LEM-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborOperator_isHermitian`.
  - `SMV2001-DISENTANGLE-LEM-002` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborOperator_posSemidef`.
  - `SMV2001-DISENTANGLE-LEM-003` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborObjective_eq_frozenNeighborSpillage`.
  - `SMV2001-DISENTANGLE-DEF-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.frozenNeighborLeadingEigenvalueSum`.
  - `SMV2001-DISENTANGLE-DEF-005` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame`.
  - `SMV2001-DISENTANGLE-LEM-004` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame_isOrthonormal`.
  - `SMV2001-DISENTANGLE-LEM-005` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame_objective`.
  - `SMV2001-DISENTANGLE-LEM-006` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame_minimizes_objective`.
  - `SMV2001-DISENTANGLE-THM-001` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame_minimizes_weighted_spillage`.
  - `SMV2001-DISENTANGLE-LEM-007` — `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingFrozenNeighborFrame_weighted_spillage`.
- Current-window constrained selection: [`OuterWindow.lean`](OuterWindow.lean); its four constructions, five supporting lemmas and principal theorem are listed only in the [authoritative source mirror](../../../docs/theorem-manifest/ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.md). Complete arguments are the [outer-range Ky Fan companion](../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-002-outer-range-ky-fan.tex) and [constrained spillage companion](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-OUTERWINDOW-THM-001-constrained-spillage.tex).
- Complete proof dossiers: [`SMV2001-INITIALIZATION-LEM-004-lowdin-initial-frame.tex`](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-LEM-004-lowdin-initial-frame.tex), [`SMV2001-SPREAD-LEM-001-weighted-neighbor-spillage.tex`](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-001-weighted-neighbor-spillage.tex), [`SMV2001-SPREAD-LEM-002-finite-spread-gauge-invariance.tex`](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-002-finite-spread-gauge-invariance.tex), [`SMV2001-SPREAD-LEM-003-finite-spread-nonnegative.tex`](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-003-finite-spread-nonnegative.tex), [`SMV2001-DISENTANGLE-THM-001-leading-eigenspace-minimization.tex`](../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-DISENTANGLE-THM-001-leading-eigenspace-minimization.tex), [`MATH-MATRIX-SPECTRAL-THM-001-ky-fan-maximum.tex`](../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-001-ky-fan-maximum.tex), [`MATH-MATRIX-PROJECTOR-LEM-001-frame-spillage.tex`](../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-001-frame-spillage.tex), [`MATH-MATRIX-PROJECTOR-LEM-002-frame-spillage-nonnegative.tex`](../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-002-frame-spillage-nonnegative.tex), and [`MATH-MATRIX-PROJECTOR-LEM-003-frame-spillage-zero-iff-projector-equality.tex`](../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-003-frame-spillage-zero-iff-projector-equality.tex).
- Exact controls: [`tests/lean/SMVDefinitions.lean`](../../../tests/lean/SMVDefinitions.lean), [`tests/lean/SMVSpillage.lean`](../../../tests/lean/SMVSpillage.lean), [`tests/lean/SMVDisentanglement.lean`](../../../tests/lean/SMVDisentanglement.lean) [`tests/lean/SMVInitialization.lean`](../../../tests/lean/SMVInitialization.lean) and [`tests/lean/SMVOuterWindow.lean`](../../../tests/lean/SMVOuterWindow.lean), including exact foundational, gauge, positivity, zero-characterization, signed-weight, frozen-neighbor leading-eigenspace and nonorthogonal projected-trial controls.

The reusable results target proposed Mathlib files `Analysis/Matrix/ProjectorDistance.lean`, `Analysis/InnerProductSpace/KyFan.lean` and `Analysis/Matrix/KyFan.lean` in semantic staging namespaces `ProjectKoios.Matrix` and `ProjectKoios.LinearMap`. They import Mathlib only. The paper modules are real outside consumers and bind source momentum-neighbor conventions to the established BandGauge column-frame and ambient-projector API. No existing BandGauge declaration, proposition, or stable ID is changed.

## Proof ownership and relation

The source obtains equation (8) by naming the parenthesized overlap loss in equation (7); the Lean proof is the corresponding definitional unfolding. The source prints the equation (9) identity and mismatch interpretation but not its expanded trace proof. That Lean proof is an independently checked reader expansion using finite trace linearity and cyclicity, conjugate-transpose multiplication, direct matrix-entry expansion, and finite-sum commutation. The source states that $\Omega_{\mathrm I}$ is gauge invariant and intrinsic to the manifold but does not print the local-projector and finite-sum proof; the two gauge-invariance lemmas supply that reader expansion.

The weighted-spillage lemma **formalizes** equation (8). The reusable matrix identity **adapts** equation (9) by removing momentum labels while retaining the exact finite equal-rank complex frame proposition, and the paper adapter **formalizes** equation (9) with the source orientation $k\mapsto k+b$. The local and global gauge lemmas **formalize** the source gauge-invariance statement within the exact finite orthonormal-frame model. The reusable nonnegativity lemma **adapts** the projector-mismatch positivity argument, and its paper adapter **formalizes** the source's nonnegative-spillage interpretation. The global nonnegativity lemma **adapts** equations (7)–(8) under an explicit nonnegative-weight premise that is not inferred from the paper's finite-difference notation. The zero-case lemmas **adapt** the paper's statement that spillage vanishes for identical spaces: the converse and resulting iff are independently derived from equation (9) and equal rank, not attributed as a separately printed source theorem. The reusable Ky Fan theorem is an independently proved finite spectral maximum principle with Fan (1949) as background. `SMV2001-DISENTANGLE-THM-001` **adapts** the minimum argument following [SouzaMarzariVanderbilt2001, Eqn. (18)] to a common-window problem, using Ky Fan rather than the source Lagrange-multiplier route. That established theorem retains its common-window scope. The separate `OuterWindow.lean` theorem supplies the finite current-window constrained block, adapting [SouzaMarzariVanderbilt2001, Eqn. (21)] only for unmixed frozen inputs; physical window authentication and mixing remain outside it. The initialization definitions **formalize** equations (22)–(23); their Gram identity and equality with the Löwdin 1950 adapter are reader-expanded finite coordinate bridges. `SMV2001-INITIALIZATION-LEM-004` **formalizes** the source orthonormalization conclusion under an explicit positive-definite overlap premise, reusing the Löwdin proof rather than duplicating square-root or polar infrastructure. None of these relations establishes canonical bibliography identity, mathematical novelty, physical validity, or source-author acceptance.

## Assumptions and exclusions

The foundational definitions explicitly bind normalized reciprocal coordinates, measure, phase sign, gauge-action side, position measure and coordinate, neighbor orientation, finite mesh cardinality, displacement inventory, and weights. The disentanglement theorem optimizes over the entire supplied common space with orthonormal neighbors in that space. This is not merely a missing coordinate identification: the varying-current-window source problem needs an outer frame $B_k$, ambient neighbor projectors, the compression $B_k^\dagger(\sum_bw_bP_{k+b})B_k$, a leading coefficient frame $C$ and output $B_kC$. `OuterWindow.lean` now provides that finite constrained bridge for unmixed inputs. Individually compressed neighbors still need not remain orthonormal, and an ambient eigenvector relation is not inferred without invariant-window assumptions. The initialization lemmas likewise consume outer-window and trial-orbital frames in one common ambient coordinate representation, require exact outer-frame orthonormality, and require positive definiteness of the projected overlap for equation (23)'s literal inverse square root. They do not prove the physical-coordinate change of variables, Bloch-state measurability or integrability, normalization, finite position moments, the sign of source finite-difference weights, or equation (6). The equation (8) rewrite needs no orthonormality; the projector/complement identity, local nonnegativity, zero/projector-equality characterization, and source-shaped gauge-invariance lemmas assume exact endpoint or pointwise orthonormality. Global finite nonnegativity additionally assumes every weight in the explicit displacement inventory is nonnegative; the negative-weight control shows why this premise cannot be omitted for the current general definition. The zero theorem concludes equality of represented ambient projector matrices, not equality of separately constructed abstract submodule objects. The gauge field is only pointwise unitary, with no continuity, periodicity or sewing conclusion. Nothing authenticates a runtime frame, overlap, projector, energy window, momentum mesh, finite-difference stencil, numerical rank, tolerance, floating-point trace, SVD, eigenvalue ordering, or certificate, or proves coupled-iteration convergence, a simultaneous global minimum, continuum smoothness, Wannier localization, polarization fluctuations, topology, interpolation accuracy, hopping locality, or material adequacy.

## Integration and authority

This source family was developed on `work/smv2001-spillage` from base `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a` and reconciled with shared `main` without overwriting the pre-existing Higham work. The root [declaration manifest](../../../docs/theorem-manifest.md#source-mirrored-module-manifests) links the authoritative per-source tables; candidate row/report lists have been removed from this leaf rather than retained as a second registry. `ProjectKoios/Audit.lean` owns named reports, `scripts/audit.sh` owns the six exact control entrypoints, and the proof-compendium manifest owns dossier inclusion.

Source inspection and adaptation boundaries are recorded in [`AUD-SRC-063`](../../../docs/audit/source-literature.md#aud-src-063); Löwdin's distinct convention is in [`AUD-SRC-064`](../../../docs/audit/source-literature.md#aud-src-064). The original integrated-tree validation and bounded review are recorded in [`AUD-VAL-190`](../../../docs/audit/trusted-base-audit.md#aud-val-190); the later current-window extension has separate affected evidence in [`AUD-VAL-191`](../../../docs/audit/trusted-base-audit.md#aud-val-191). Targeted checks are not a bare repository-wide build, independent expert review, human source acceptance, scientific validation or publication approval. No commit or push follows from integration.
