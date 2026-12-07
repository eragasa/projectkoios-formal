# SMV frozen-neighbor leading-eigenspace update

Source: [`ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Disentanglement.lean`](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Disentanglement.lean). Namespace: `ProjectKoios.Papers.SouzaMarzariVanderbilt2001`. The [walkthrough](index.md) explains how this local block update differs from a gauge rotation and from the unformalized coupled iteration. The [source leaf](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) links exact source locators, authoritative declaration tables, proof companions and integration evidence.

## Frozen local problem

At one momentum label $k$, freeze the previous-iteration neighboring frames and define

$$
K(k)=\sum_{b\in B}w_bP_{\mathrm{previous}}(k+b),\qquad P(q)=F(q)F(q)^\dagger.
$$

`frozenNeighborOperator` adapts [SouzaMarzariVanderbilt2001, Eqn. (16)] and [SouzaMarzariVanderbilt2001, Eqn. (17)] to a common-window model: every neighbor and unrestricted candidate lies in the same entire finite space. It is Hermitian for arbitrary real weights and positive semidefinite under the explicit hypothesis $0\leq w_b$. The formalization does not construct the representation or compression that identifies momentum-dependent outer-window data with these common coordinates, infer weight signs from finite-difference notation, or authenticate the supplied frames, neighbors or energy window.

For an exact retained-rank candidate frame $F$, `frozenNeighborObjective` is

$$
\omega_k(F)=N\sum_{b\in B}w_b-\operatorname{Re}\operatorname{tr}(F^\dagger K(k)F).
$$

`frozenNeighborSpillage` writes the same local quantity as the equation (12) weighted overlap loss. Under exact orthonormality of the candidate and each frozen neighbor, `frozenNeighborObjective_eq_frozenNeighborSpillage` proves the equality by the existing projector/spillage identity.

## Leading eigenspace selection

`leadingFrozenNeighborFrame` takes the $N$ leading eigenvectors of $K(k)`. The reusable [matrix Ky Fan theorem](../../Mathematics/ForMathlib/Analysis/Matrix/KyFan.md) proves that this frame maximizes the compressed trace among all exact orthonormal $N$-frames. Consequently `leadingFrozenNeighborFrame_minimizes_weighted_spillage` proves a common-window adaptation of the minimum claim following [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)]: every exact orthonormal candidate has at least the leading frame's frozen-neighbor spillage.

`leadingFrozenNeighborFrame_weighted_spillage` gives the equation (18) value

$$
\omega_k(F_*)=N\sum_{b\in B}w_b-\sum_{m=0}^{N-1}\lambda_m(K(k)).
$$

The source-shaped principal theorem retains nonnegative weights, exact neighboring orthonormality and $N\leq D$. The underlying constant-minus-trace comparison is algebraically valid for signed weights because Hermiticity remains true, but that strengthening is kept in a supporting lemma rather than substituted for the source theorem. The [complete source-shaped proof](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-DISENTANGLE-THM-001-leading-eigenspace-minimization.tex) and [complete reusable Ky Fan proof](../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-001-ky-fan-maximum.tex) record the full arguments and boundaries.

## Source and proof ownership

Souza--Marzari--Vanderbilt derive the stationarity equation by Lagrange multipliers, diagonalize the multiplier matrix, and state that choosing the largest eigenvalues gives the absolute minimum. The Lean adapter proves the common-window specialization, not the varying-current-window source problem, and uses an independently proved Ky Fan maximum theorem to establish the global comparison over all orthonormal candidates. Tied cutoff eigenvalues are permitted; no uniqueness or classification of all minimizers is claimed.

## Separate current-window extension

[`OuterWindow.lean`](OuterWindow.md) now proves the distinct finite current-window compression, containment and constrained minimum for unmixed frozen inputs. It leaves every declaration in this common-window module unchanged. Its eigenvalues belong to the compressed operator, and its neighboring frames need not lie in the current outer range. It does not implement the mixed recurrence or authenticate physical energy-window states.

## Exclusions

This module optimizes over the whole common $D$-dimensional candidate space with orthonormal neighbors in that same space. The source instead constrains the current frame to its own outer window. The [SouzaMarzariVanderbilt2001, Eqn. (21)] bridge, absent from this module and supplied separately by `OuterWindow.lean` for unmixed inputs, uses an outer frame $B_k$, ambient neighbor projectors, $B_k^\dagger(\sum_bw_bP_{k+b})B_k$, a leading coefficient frame $C$, and output $B_kC$. Individually projected neighbors are not generally orthonormal; common coordinate notation alone does not discharge this gap. The Lean formulas remain total for zero retained rank or an empty displacement inventory; source-facing use must supply any intended positive band count and nonempty neighbor stencil. It does not formalize a bridge from varying physical outer-window fibers into that representation, the simultaneous nonlinear mesh problem, self-consistency, linear mixing in equations (19)--(20), convergence, stability, the implementation matrix in equation (21), inner-window constraints, equation (6), continuum regularity, localization, topology, numerical diagonalization or physical adequacy. A frame produced by this exact theorem is not by itself evidence that a runtime disentanglement calculation solved the intended scientific problem.
