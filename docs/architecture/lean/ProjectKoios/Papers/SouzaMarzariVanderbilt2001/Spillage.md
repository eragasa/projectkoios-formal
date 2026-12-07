# SMV weighted spread and neighboring-subspace spillage

Source: [`ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Spillage.lean`](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Spillage.lean). Namespace: `ProjectKoios.Papers.SouzaMarzariVanderbilt2001`. The [walkthrough](index.md) explains the physical distinction between frame rotation and subspace mismatch; the [source leaf](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) links the exact source equations and authoritative integrated status.

Source anchors: [SouzaMarzariVanderbilt2001, Eqn. (8)] names the weighted sum, [SouzaMarzariVanderbilt2001, Eqn. (9)] identifies the local projector trace, and [SouzaMarzariVanderbilt2001, Eqn. (3)] fixes the gauge action. See the [preserved equations](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md).

## Local spillage

`neighborSpillage frame k b` names the source expression

$$
T_{k,b}=N-\sum_{m,n}\left|\left(F(k)^\dagger F(k+b)\right)_{mn}\right|^2.
$$

It consumes [`neighborOverlap`](Definitions.md#neighbor-overlap-equation-5), preserving the first-slot adjoint, equal retained label type and `k + b` neighbor orientation. Orthonormality is not built into this scalar definition. Without the source hypotheses, “spillage” is a name for an algebraic expression, not automatically a nonnegative geometric loss.

## Equation (8): a definitional weighted-sum identity

`finiteGaugeInvariantSpread_eq_weighted_neighborSpillage` rewrites the equation (7) finite functional as

$$
\Omega_{\mathrm I}^{\mathrm{fin}}=(\operatorname{card}\mathrm{Momentum})^{-1}\sum_k\sum_{b\in B}w_b T_{k,b}.
$$

Its proof is `rfl`: the local name is the same parenthesized overlap loss. The lemma needs no endpoint orthonormality, weight-sign condition or nonempty mesh. This generality is appropriate for the rewrite, but it is not evidence that arbitrary weights or empty meshes have the intended physical meaning. By itself it does not prove the source's equation (6), gauge invariance, nonnegativity or minimization; the separate gauge theorem below adds exact pointwise-unitary invariance under orthonormal-frame hypotheses.

## Projector-complement identity

`neighborSpillage_eq_trace_projector_complement` is the source equation (9) adapter. At the chosen endpoints it requires

$$
F(k)^\dagger F(k)=I,\qquad F(k+b)^\dagger F(k+b)=I.
$$

With the existing `frameProjector F = F Fᴴ`, it proves

$$
T_{k,b}=\operatorname{Re}\operatorname{tr}\left(P_k(I-P_{k+b})\right).
$$

The proof uses the [generic equal-rank matrix identity](../../Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.md); it does not postulate the projector interpretation or introduce another projector carrier. No invertibility of $F(k)^\dagger F(k+b)$ is required. Equal-rank orthonormal frames can have zero cross-overlap.

## Pointwise-unitary gauge invariance

`neighborSpillage_compositeGaugeAction` applies independent retained-space unitaries at $k$ and $k+b$. Exact endpoint orthonormality is preserved by the right-unitary action, and `frameProjector_rightUnitaryFrame` leaves both projectors unchanged. Rewriting the transformed and original local terms by equation (9) therefore proves that their spillages are equal.

`finiteGaugeInvariantSpread_compositeGaugeAction` assumes an orthonormal frame at every finite momentum point. It rewrites both global functionals by equation (8) and replaces each transformed local term by the local invariance lemma. No gauge continuity, sewing, mesh nonemptiness or weight-sign condition is needed for the exact equality. The result formalizes the source statement that $\Omega_{\mathrm I}$ is intrinsic to the selected manifold; it does not prove equation (6) or invariance of the separate position-moment definition `totalQuadraticSpread`.

The [complete gauge-invariance proof](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-002-finite-spread-gauge-invariance.tex) records the projector and finite-sum arguments, source relation, assumptions and evidence boundaries.

## Nonnegative local mismatch

`neighborSpillage_nonneg` proves $0\leq T_{k,b}$ for exact endpoint orthonormal frames. Its reusable matrix lemma constructs the complement $Q_{k+b}=I-P_{k+b}$ as a Hermitian idempotent, hence positive-semidefinite matrix. The sandwich $F(k)^\dagger Q_{k+b}F(k)$ is positive semidefinite and has nonnegative real trace; trace cycling and equation (9) identify that trace with the local spillage.

The [complete nonnegativity proof](../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-002-frame-spillage-nonnegative.tex) records this inequality. No numerical tolerance or approximate projector interpretation is inferred.

## Conditional global nonnegativity

`finiteGaugeInvariantSpread_nonneg` combines equation (8) with the local inequality. If every supplied frame is orthonormal and $0\leq w_b$ for every $b$ in the explicit displacement inventory, then

$$
0\leq\Omega_{\mathrm I}^{\mathrm{fin}}.
$$

The paper says that $w_b$ arises from a finite-difference discretization; it does not state a standalone sign theorem for an arbitrary supplied stencil. The Lean theorem therefore exposes nonnegativity of the relevant weights as a hypothesis rather than inferring it from notation. It permits an empty momentum type through totalized arithmetic and does not prove equation (6), nonnegativity of `totalQuadraticSpread`, or continuum consistency. The [complete finite-spread nonnegativity proof](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-003-finite-spread-nonnegative.tex) records the exact finite-sum argument and source delta.

## Zero spillage and equality of represented subspaces

`neighborSpillage_eq_zero_iff_projector_eq` proves that $T_{k,b}=0$ exactly when `frameProjector (frame k) = frameProjector (frame (k + b))`. The paper prints that identical spaces give zero spillage; the converse is a reader expansion derived from equation (9) and equal rank. The forward proof turns the zero local trace into $Q_{k+b}F(k)=0$, factors the left frame through the right frame, and uses the common finite retained type to obtain a square unitary overlap. The reverse implication uses projector idempotence.

Projector equality is the precise endpoint supported by the current matrix representation. The theorem does not create or identify separate abstract submodule values, and it does not assign a tolerance-based meaning to approximately zero numerical spillage. The [complete zero-characterization proof](../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-003-frame-spillage-zero-iff-projector-equality.tex) records the full argument and source delta.

## Module dependencies

`Definitions.lean` is the public dependency and supplies the source overlap and finite functional. `ProjectorDistance.lean` is a private proof dependency containing only reusable matrix mathematics. The established BandGauge frame/projector convention arrives through `Definitions.lean`. Generic mathematics does not import this paper module back.

The owning Lean module contains the fenced Mermaid proof schematic, separating the equation (8) naming rewrite, the equation (9) trace proof and the conditional finite-sum inequality. The [complete weighted-sum proof](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-001-weighted-neighbor-spillage.tex), [complete finite-spread nonnegativity proof](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-003-finite-spread-nonnegative.tex) and [complete projector proof](../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-001-frame-spillage.tex) remain the human-readable arguments.

## Controls and unproved interpretations

[`SMVSpillage.lean`](../../../../../../tests/lean/SMVSpillage.lean) checks exact orthogonal rank-one lines, their projector trace, nonnegativity and the `k + b` orientation. Its one-point zero-frame weighted evaluation deliberately uses a nonorthonormal frame: it demonstrates that the equation (8) naming rewrite is weaker than the equation (9) geometric interpretation. A two-point control applies a nontrivial sign gauge to an orthonormal frame family and checks both local and global invariance. The same family evaluates the finite spread to $1$ with weight $+1$ and to $-1$ with weight $-1$, independently confirming that the sign premise is necessary for the general definition. A sign-changed rank-one frame supplies direct zero spillage with equal projectors but unequal frame matrices.

The current adapter does not construct separate abstract submodule objects, prove an upper bound on spillage, establish a finite-to-continuum limit, prove iterative convergence, localization or material adequacy. The source leaf links integrated-tree evidence and the authoritative manifests/Audit, separately from the original author receipts. This explanatory page is not a second status ledger.
