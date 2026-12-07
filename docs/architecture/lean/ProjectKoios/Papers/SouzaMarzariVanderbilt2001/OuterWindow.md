# SMV selection inside the current outer window

Source: [`ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.lean`](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/OuterWindow.lean). Namespace: `ProjectKoios.Papers.SouzaMarzariVanderbilt2001`. This is a local paper binding with reusable mathematics in [matrix Ky Fan](../../Mathematics/ForMathlib/Analysis/Matrix/KyFan.md), not a new physical-state or projector framework.

## Physical question and finite-coordinate contract

A retained state must remain inside the current outer energy window even when neighboring retained states occupy different windows. At one selected momentum, supply an outer coordinate isometry $B\in\mathbb C^{D\times W}$ with $B^\dagger B=I_W$, retained rank $N\leq W$, frozen neighboring frames $R_b\in\mathbb C^{D\times N}$ and explicit real weights. The physical state space, spatial dimension, ambient coordinate count $D$, current window dimension $W$, retained count $N$ and mesh inventory are different objects. No fixed physical spatial dimension is assumed, and the current $W$ can differ at another invocation.

The matrix $B$ does not authenticate Bloch eigenstates or an energy-selection rule. Native `Matrix.mulVecLin` ranges express exact finite-coordinate containment. An ambient competitor $F$ is admissible when $F^\dagger F=I_N$ and $\operatorname{ran}F\subseteq\operatorname{ran}B$. Neighboring frames are not required to satisfy that current-window inclusion.

## Operator compression, not neighbor orthonormality after compression

Define

$$
K=\sum_b w_bR_bR_b^\dagger,\qquad Z=B^\dagger K B.
$$

`outerWindowNeighborOperator` records $Z$, and `outerWindowNeighborOperator_apply` proves $Z_{ij}=\langle b_i,Kb_j\rangle$ in Mathlib's native complex Euclidean inner product. This is the matrix-element bridge in [SouzaMarzariVanderbilt2001, Eqn. (21)]. The source actually uses mixed input operators from [SouzaMarzariVanderbilt2001, Eqn. (20)]; the adapter is explicitly the allowed unmixed specialization $\alpha=1$. It does not implement a recurrence or infer that a mixed input is a projector.

Compressing each neighbor separately does not generally preserve its Gram identity. The proof never applies the old common-window theorem to those potentially nonorthonormal compressed neighbors. Instead it compresses the whole Hermitian operator and invokes the generic range-constrained Ky Fan theorem.

## Construction and complete comparison coverage

`leadingOuterWindowCoefficients` takes the $N$ leading eigenvectors of $Z$ as $C_*$. `leadingOuterWindowFrame` returns $F_*=BC_*$. Exact spectral orthonormality and $B^\dagger B=I_W$ give

$$
F_*^\dagger F_*=C_*^\dagger B^\dagger BC_*=I_N,\qquad \operatorname{ran}F_*\subseteq\operatorname{ran}B.
$$

For every admissible competitor, generic range/Gram lemmas provide the canonical coefficients $C=B^\dagger F$ with $BC=F$ and $C^\dagger C=I_N$. Thus the proof covers every contained orthonormal ambient frame, not just products preselected by the caller. Ky Fan maximizes $\operatorname{Re}\operatorname{tr}(C^\dagger ZC)$, which equals $\operatorname{Re}\operatorname{tr}(F^\dagger KF)$.

The existing equation (12) trace/spillage identity then gives

$$
\omega(F_*)\leq\omega(F),\qquad
\omega(F_*)=N\sum_b w_b-\sum_{j=0}^{N-1}\lambda_j(Z).
$$

The principal source-facing comparison assumes orthonormal outer/neighbor/candidate frames, nonnegative weights, a rank fitting the current window and candidate containment. The value identity needs no weight-sign assumption. Eigenvalue ties, zero retained rank and empty inventories are included without a uniqueness claim. The attained eigenvalues belong to $Z$, not the full ambient $K$; the equation (18) value is adapted accordingly.

```mermaid
flowchart TD
  Outer["Supplied outer isometry B"] --> Z["Compressed operator Z = B-star K B"]
  Neighbors["Frozen ambient neighbors and weights"] --> K["K = sum weighted ambient projectors"]
  K --> Z
  Z --> Leading["Leading coefficient eigenframe C-star"]
  Outer --> Feasible["Lift B C-star is orthonormal and contained"]
  Leading --> Feasible
  Candidate["Every orthonormal competitor inside range B"] --> Coeff["Canonical C = B-star F, preserving Gram matrix"]
  Outer --> Coeff
  Coeff --> Maximum["Generic constrained Ky Fan trace maximum"]
  Leading --> Maximum
  Maximum --> Minimum["Weighted local spillage minimum and compressed-spectrum value"]
  Feasible --> Minimum
```

## Non-invariant windows and limits

With $B=e_0$ and neighboring frame $R=(3e_0+4e_1)/5$, the separate compression $B^\dagger R=3/5$ loses norm, while the operator compression is well-defined with $Z=9/25$. The candidate $B$ has local spillage $16/25$. The constrained comparison applies even though $R$ lies outside the current window. Also $KB$ has an off-window component $12/25$, so $KB\ne BZ$: lifting a compressed eigenvector does not establish an ambient eigenvector equation.

Seventeen [exact controls](../../../../../../tests/lean/SMVOuterWindow.lean) cover the proper $D=3,W=2,N=1$ case, feasibility, zero-loss attainment, entries/value, arbitrary Hermitian generic input, ties/empty cases, nonisometric outer failure, rank loss and non-invariant windows. The [complete paper companion](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-OUTERWINDOW-THM-001-constrained-spillage.tex) and [generic companion](../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-002-outer-range-ky-fan.tex) contain literal statements and full proofs. [AUD-VAL-191](../../../../../audit/trusted-base-audit.md#aud-val-191) records affected replay, not a full build or independent acceptance.

Physical coordinate/fiber realization, authentic energy-window selection, overlap metrics for nonorthogonal bases, mixed-input evolution, coupled mesh/global minimization, convergence, inner-window constraints, continuum consistency, Wannier localization and numerical/runtime acceptance remain outside this result. The earlier [common-window theorem](Disentanglement.md) retains its exact original proposition and body.
