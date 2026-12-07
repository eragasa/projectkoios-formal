# From Bloch states to neighboring-subspace spillage and initialization

This is a mathematical walkthrough of the integrated SMV implementation, not a whole-paper reading note or an additional declaration manifest. The [source leaf](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) links the authoritative source-mirrored manifests and complete companions. [Preserved source equations](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md) retain citekey plus exact `Eqn. (n)` labels. [Integration-tree evidence](../../../../../audit/trusted-base-audit.md#aud-val-190) is targeted, not a repository-wide build, independent expert review or scientific acceptance.

## Physical question: what changes, and what is retained?

Wannier constructions use a momentum-dependent choice of Bloch-like states to obtain real-space orbitals. In a composite band family, changing the basis inside a fixed retained subspace is a gauge change; changing the retained subspace itself is a different operation. The local spillage compares neighboring retained subspaces. This distinction is relevant to operator reduction, but these modules do not yet select a physical subspace, compress a Hamiltonian or establish observable accuracy.

Keep the different dimensions separate:

| Object | Meaning here | Not implied |
|---|---|---|
| Physical state space $\mathcal H$ | A model-specific space in which physical states would live | Not constructed by supplying an arbitrary `State` type or matrix |
| Spatial dimension $3$ | The fixed reciprocal-torus and position-coordinate dimension in the source-order definitions | Not the number of retained bands or finite ambient coordinates |
| Finite ambient dimension $D$ | `Fintype.card Ambient` for the overlap/projector matrices | Not a proof of a continuum discretization or a physical Hilbert-space dimension |
| Retained count $N$ | `Fintype.card Retained`, the source band count; this is $M$ in the broader reduction programme | Exact rank only when the frame has independent, in particular orthonormal, columns |
| Mesh count $N_{\mathrm{kp}}$ | `Fintype.card Momentum` in the finite weighted functional | Not an authenticated runtime mesh or an error estimate |

## 1. Wannier transform: a declared coordinate convention

[`wannierState`](Definitions.md#wannier-transform-equation-1) takes a supplied band-indexed field $\psi_n(\kappa)$ on the normalized three-torus and an integer cell label $R\in\mathbb Z^3$. It defines

$$
w_{nR}=\int_{\mathbb T^3}\chi_{-R}(\kappa)\,\psi_n(\kappa)\,d\mu(\kappa),\qquad \mu(\mathbb T^3)=1.
$$

The native character has negative integer frequency. On real representatives of the period-one coordinates, $\chi_{-R}(\kappa)=\exp(-2\pi i\sum_j R_j\kappa_j)$. The $2\pi$ belongs to the character convention; it must not be dropped when comparing with the source's physical $\mathbf k\cdot\mathbf R$. The physical reciprocal-cell change of variables and the source prefactor $v/(8\pi^3)$ have not been proved equivalent to this normalized-coordinate model.

`State` is an arbitrary complex normed space, not a certified Bloch eigenspace. Its completeness and integrability of the integrand are not assumptions of the definition. The pinned Bochner integral returns zero outside its complete/integrable branch, so merely obtaining a Lean value does not establish the existence of a physical Wannier integral. In particular, extended Bloch waves must not silently be treated as normalized vectors in $L^2(\mathbb R^3)$. A physical realization must specify its state/fiber spaces and their identifications.

## 2. Gauge actions: basis choice is not subspace selection

The scalar action in source equation (2) is $\psi(k)\mapsto q(k)\psi(k)$, where $q(k)$ is a supplied unit-modulus complex number. No real phase lift is chosen. The composite action in equation (3) is the right action

$$
F(k)\longmapsto F(k)U(k),\qquad U(k)^\dagger U(k)=I.
$$

The column convention fixes the component order: column $n$ becomes $\sum_m F_m(k)U_{mn}(k)$. The module reuses the existing BandGauge action rather than creating another frame type. Pointwise unitarity does not establish continuity, reciprocal sewing, differentiability or localization. The existing frame API owns its algebraic projector/basis-change laws; the SMV definitions do not reprove those laws or choose the retained subspaces.

## 3. Position moments and total spread

For separately supplied scalar amplitudes $w_n(x)$, position-space measure $\nu$ and coordinate map $r(x)\in\mathbb R^3$, the equation (4) definitions are

$$
\bar r_n=\int |w_n(x)|^2 r(x)\,d\nu(x),\qquad s_n=\int \lVert r(x)\rVert^2|w_n(x)|^2\,d\nu(x),
$$

$$
\Omega=\sum_n\bigl(s_n-\lVert\bar r_n\rVert^2\bigr).
$$

The physical variance interpretation needs normalized states and finite first and second moments. Neither those hypotheses nor nonnegativity are proved merely by defining the expression. The scalar-amplitude interface is separate from the generic `State` returned by `wannierState`; no evaluation/representation map identifying the two is supplied here. Position units, a physical position operator and choices of periodic representatives are also not inferred.

## 4. Neighbor overlaps: the actual finite interface

For supplied finite column matrices $F(k)\in\mathbb C^{D\times N}$, equation (5) is

$$
M^{(k,b)}=F(k)^\dagger F(k+b),\qquad M_{mn}^{(k,b)}=\langle F_m(k),F_n(k+b)\rangle.
$$

The adjoint acts on the first frame and the neighbor is `k + b`, not `b + k` or a reversed link. These matrix entries use the common finite Euclidean ambient coordinate system. A correspondence with cell-periodic physical states needs a compatible representation and inner product; it is not established by the notation $F(k)$. No full-rank condition on the cross-overlap is needed for the later spillage identity.

## 5. The deliberate gap at equation (6)

The source spread decomposition $\Omega=\Omega_{\mathrm I}+\widetilde\Omega$ is not a declaration in this implementation. In particular, the finite function named `finiteGaugeInvariantSpread` has not been proved equal to a component of the position-moment spread above. The needed analytical definitions and decomposition argument must connect the actual objects, rather than assume this equality or install it as an axiom.

## 6. Finite functional and its equation (8) rewrite

For the entire finite `Momentum` type, an explicit displacement `Finset` $B$ and weights $w_b$, equation (7) defines

$$
\Omega_{\mathrm I}^{\mathrm{fin}}=\frac{1}{N_{\mathrm{kp}}}\sum_k\sum_{b\in B}w_b\left(N-\sum_{m,n}|M_{mn}^{(k,b)}|^2\right).
$$

[`neighborSpillage`](Spillage.md#local-spillage) names the parenthesized quantity $T_{k,b}$. The equation (8) lemma then proves

$$
\Omega_{\mathrm I}^{\mathrm{fin}}=\frac{1}{N_{\mathrm{kp}}}\sum_k\sum_{b\in B}w_b T_{k,b}.
$$

This is a genuine checked definitional rewrite (`rfl`), not by itself a proof of gauge invariance, positivity, finite-difference consistency or a continuum limit. The separate pointwise-unitary theorem below proves the first property for exact orthonormal frame families. The formula is defined even for empty momentum types, arbitrary signed weights and nonorthonormal frames. Lean's inverse of zero makes an empty-mesh value total; it does not make that case a physically normalized average. Source-facing use must establish a nonempty mesh and the intended weight/stencil conditions. A `Finset` has no repeated displacement labels; multiplicities or aliases from physical displacements require an explicit faithful encoding or justified weight aggregation.

## 7. Equation (9): the nontrivial projector interpretation

At one link, assume exact endpoint orthonormality,

$$
F(k)^\dagger F(k)=I_N,\qquad F(k+b)^\dagger F(k+b)=I_N.
$$

Then $P_k=F(k)F(k)^\dagger$ and $P_{k+b}$ are the corresponding orthogonal projectors. The [generic matrix identity](../../Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.md), consumed by the [paper adapter](Spillage.md#projector-complement-identity), gives

$$
T_{k,b}=N-\sum_{m,n}|M_{mn}^{(k,b)}|^2=\operatorname{Re}\operatorname{tr}\bigl(P_k(I-P_{k+b})\bigr).
$$

The proof expands a trace, uses cyclicity to identify the cross term with the squared overlap-entry sum, and uses the left frame's Gram identity to obtain trace $N$. The right endpoint hypothesis gives the complementary-projector interpretation. This is a finite exact identity. The later results prove nonnegativity, characterize zero by projector equality, and solve one frozen-neighbor local minimization problem; coupled mesh minimization remains unproved.

## 8. Pointwise-unitary invariance: basis change is not subspace change

For a pointwise unitary field $U(k)$, `compositeGaugeAction` sends $F(k)$ to $F(k)U(k)$. The established BandGauge identity gives $P(F(k)U(k))=P(F(k))$. Under exact endpoint orthonormality, equation (9) therefore proves that every $T_{k,b}$ is unchanged even when the gauges at $k$ and $k+b$ differ. `finiteGaugeInvariantSpread_compositeGaugeAction` then uses equation (8) to prove that the complete finite weighted functional is unchanged.

This theorem needs no continuity, reciprocal sewing, weight-sign condition or nonempty mesh for the exact equality. Its source-facing interpretation still requires a nonempty authenticated mesh and intended stencil. It proves invariance of the finite overlap-loss functional, not equation (6), invariance of `totalQuadraticSpread`, smoothness, localization, or numerical gauge independence of runtime arrays.

## 9. Nonnegativity: projector complement as a positive quantity

For exact endpoint orthonormality, $Q_{k+b}=I-P_{k+b}$ is Hermitian and idempotent, so it is positive semidefinite. The sandwich $F(k)^\dagger Q_{k+b}F(k)$ remains positive semidefinite and therefore has nonnegative real trace. Trace cycling and equation (9) give `neighborSpillage_nonneg`, proving $0\leq T_{k,b}$.

This is a local exact inequality. By itself it does not characterize the zero case, prove an upper bound, solve the coupled mesh minimization, or establish nonnegativity of `totalQuadraticSpread` without the missing equation (6) bridge.

## 10. Conditional nonnegativity of the finite spread

If every frame is orthonormal and each supplied displacement weight satisfies $0\leq w_b$, equation (8) and local nonnegativity give

$$
0\leq\Omega_{\mathrm I}^{\mathrm{fin}}.
$$

This is an exact finite-sum theorem. The source says that $w_b$ comes from a finite-difference discretization, but the current formalization does not infer or authenticate a sign property for that source stencil. Signed weights remain legal at the definition level, and an exact control produces a negative finite spread from weight $-1$. The conditional theorem does not supply equation (6), continuum positivity, or numerical stencil validation.

## 11. Zero spillage: equality of represented projectors

For equal-rank orthonormal frames, `neighborSpillage_eq_zero_iff_projector_eq` proves

$$
T_{k,b}=0\quad\Longleftrightarrow\quad P_k=P_{k+b}.
$$

The forward proof turns zero spillage into $Q_{k+b}F(k)=0$, factors $F(k)$ through $F(k+b)$, and uses the common retained type to show the square overlap is unitary. The reverse implication is projector idempotence. The formal endpoint is equality of ambient projector matrices; no separate abstract submodule object or numerical tolerance is introduced.

## 12. Frozen-neighbor leading eigenspace: local subspace selection

The disentanglement step changes the retained subspace rather than merely rotating a basis inside it. At one momentum point, freeze the previous-iteration neighboring projectors and form

$$
K(k)=\sum_{b\in B}w_bP_{\mathrm{previous}}(k+b).
$$

For a candidate orthonormal $N$-frame $F$, equations (12) and (18) give the local objective

$$
\omega_k(F)=N\sum_{b\in B}w_b-\operatorname{Re}\operatorname{tr}(F^\dagger K(k)F).
$$

[`Disentanglement.lean`](Disentanglement.md) proves that $K(k)$ is Hermitian, and positive semidefinite when the explicit weights are nonnegative. The reusable finite [matrix Ky Fan theorem](../../Mathematics/ForMathlib/Analysis/Matrix/KyFan.md) shows that the frame formed from the $N$ largest-eigenvalue eigenvectors maximizes the compressed trace and therefore minimizes the exact weighted frozen-neighbor spillage. The attained value is $N\sum_bw_b-\sum_{m=0}^{N-1}\lambda_m(K(k))$, matching equation (18).

This is one exact block minimization with neighbors frozen. It is not a proof that the simultaneous iteration converges, that linear mixing is stable, that the numerical matrix in equation (21) was assembled or diagonalized correctly, or that the resulting manifold is physically adequate. Eigenvalue ties are allowed, so the theorem proves a minimizer without claiming uniqueness.

## 13. Projected-trial-orbital initialization

At a fixed momentum, let $B\in\mathbb C^{D\times N_{\mathbf k}}$ be the exact orthonormal outer-window frame and let $G\in\mathbb C^{D\times N}$ contain supplied trial orbitals. Equations (22)–(23) use

$$
A=B^\dagger G,\qquad \Phi=BA,\qquad S=A^\dagger A,
$$

followed by

$$
Q=\Phi S^{-1/2}=B\bigl(A S^{-1/2}\bigr).
$$

[`Initialization.lean`](Initialization.md) proves that $\Phi^\dagger\Phi=S$ when $B^\dagger B=I$, identifies $Q$ with the Löwdin 1950 symmetric orthonormalization of $\Phi$, and proves $Q^\dagger Q=I$ when $S$ is positive definite. It also proves the exact reconstruction $Q\sqrt S=\Phi$, recording preservation of the projected column space without constructing a second abstract submodule object.

Positive definiteness is the explicit finite full-projected-rank premise. The result consumes a common ambient coordinate representation and does not authenticate the outer energy window, Bloch states, localized trials, numerical projection, rank threshold, SVD, inverse square root or floating-point output. The SVD formula printed after equation (23), rank-deficient pseudoinverses, inner-window constraints and the subsequent coupled minimization remain outside this lemma.

## What is connected, and what is not?

```mermaid
flowchart TD
  Bloch["Supplied field on normalized T3"] --> W["wannierState: character-weighted Bochner integral"]
  Amplitude["Separately supplied scalar amplitudes, position measure and coordinates"] --> Moments["First and second position moments"]
  Moments --> Spread["totalQuadraticSpread: Omega"]
  W -. "Physical realization / amplitude identification not proved" .-> Amplitude
  Frames["Supplied finite matrix frame field F(k)"] --> Overlap["neighborOverlap: F(k)-star F(k+b)"]
  Bloch -. "Physical-state / coordinate-frame bridge not proved" .-> Frames
  Overlap --> Omega["finiteGaugeInvariantSpread: equation 7"]
  Overlap --> T["neighborSpillage: local overlap loss"]
  Omega --> Rewrite["Equation 8: normalized weighted sum of T"]
  T --> Rewrite
  Ortho["Exact endpoint orthonormality and equal retained count"] --> Trace["Equation 9: projector-complement trace identity"]
  T --> Trace
  Gauge["Pointwise retained-space unitary U(k)"] --> ProjectorInvariant["P(F(k)U(k)) = P(F(k))"]
  ProjectorInvariant --> LocalInvariant["Local spillage gauge invariance"]
  Trace --> LocalInvariant
  LocalInvariant --> GlobalInvariant["Finite spread gauge invariance"]
  Rewrite --> GlobalInvariant
  Ortho --> ComplementPSD["I - P(k+b) is positive semidefinite"]
  ComplementPSD --> Nonnegative["Local spillage is nonnegative"]
  Trace --> Nonnegative
  Weights["Explicit nonnegative displacement weights"] --> GlobalNonnegative["Finite spread is nonnegative"]
  Nonnegative --> GlobalNonnegative
  Rewrite --> GlobalNonnegative
  Trace --> ZeroGram["Zero spillage forces zero complement-frame Gram matrix"]
  ZeroGram --> ZeroEq["Zero spillage iff endpoint projectors are equal"]
  Ortho --> ZeroEq
  Frozen["Frozen previous-neighbor projectors"] --> K["K(k) = weighted projector sum"]
  Weights --> K
  K --> Leading["Leading eigenframe"]
  KyFan["Finite matrix Ky Fan theorem"] --> LocalMinimum["Absolute minimum of frozen local spillage"]
  Leading --> LocalMinimum
  Ortho --> LocalMinimum
  Spread -. "Equation 6 not proved" .-> Omega
  LocalMinimum -. "Coupled iteration convergence not proved" .-> Omega
  OuterFrame["Outer-window orthonormal frame B"] --> TrialCoefficients["Equation 22: A = B-star G"]
  TrialOrbitals["Supplied trial-orbital frame G"] --> TrialCoefficients
  TrialCoefficients --> ProjectedTrials["Projected trial frame Phi = BA"]
  TrialCoefficients --> TrialOverlap["Equation 23: S = A-star A"]
  ProjectedTrials --> InitialFrame["Löwdin initial frame Q = Phi sqrt(S)^-1"]
  TrialOverlap --> InitialFrame
  FullRank["Positive-definite projected overlap"] --> InitialOrtho["Exact Q-star Q = I"]
  InitialFrame --> InitialOrtho
  Lowdin["Löwdin 1950 inverse-square-root lemma"] --> InitialOrtho
  InitialOrtho -. "No numerical SVD or rank certification" .-> LocalMinimum
  OuterFrame --> CurrentZ["Equation 21, unmixed: Z = B-star K B"]
  K --> CurrentZ
  CurrentZ --> CurrentLift["Lift leading coefficients: B C"]
  CurrentLift --> CurrentMinimum["Minimum among orthonormal frames contained in current B range"]
  KyFan --> CurrentMinimum
  Ortho --> CurrentMinimum
```

## Common-window limitation of the spectral selection

The local leading-eigenframe theorem adapts [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)]. It assumes orthonormal neighbors inside the entire common candidate space; it does not impose the current momentum's outer-window constraint. The separate [current-window module](OuterWindow.md) now constructs $Z=B_k^\dagger(\sum_bw_bP_{k+b})B_k$ and output $B_kC$, proves exact feasibility and compares against every contained orthonormal competitor. This **adapts** [SouzaMarzariVanderbilt2001, Eqn. (21)] to the unmixed $\alpha=1$ specialization of [SouzaMarzariVanderbilt2001, Eqn. (20)]. Its minimum value uses eigenvalues of $Z$, not the full ambient operator. Coordinate notation alone was insufficient, and separately projected neighbors still need not remain orthonormal. Physical window authentication, mixing/convergence and constrained inner-window selection remain open; follow-up affected evidence is [`AUD-VAL-191`](../../../../../audit/trusted-base-audit.md#aud-val-191).

## Documentation as the mathematics grows

The owning Lean docstrings remain the primary record of implemented definitions and exact propositions. This walkthrough explains their physical roles and missing bridges; the source-path pages for [Definitions](Definitions.md), [Spillage](Spillage.md), [Disentanglement](Disentanglement.md), [OuterWindow](OuterWindow.md), [Initialization](Initialization.md), [ProjectorDistance](../../Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.md) and [Matrix Ky Fan](../../Mathematics/ForMathlib/Analysis/Matrix/KyFan.md) record the actual module dependencies and consumers. Complete proof companions remain linked from the source leaf, rather than being replaced by a diagram or a tactic narrative.

When the next source step is implemented, update the corresponding explanation with its exact hypotheses and proof dependency, keeping unresolved arrows explicit. This is not a new execution queue or authority for theorem status. Authoritative manifest/Audit integration, human source acceptance, independent expert review, numerical correspondence and scientific adequacy remain distinct gates.
