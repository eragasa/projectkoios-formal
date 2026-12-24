# Matrix Ky Fan maximum principle

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean). Namespace: `ProjectKoios.Matrix`. The intended upstream-shaped home is Mathlib `Analysis/Matrix/KyFan.lean`, namespace `Matrix`; no external port or upstream-readiness claim is made.

This module specializes the [inner-product-space Ky Fan theorem](../InnerProductSpace/KyFan.md) to finite complex Hermitian matrices and rectangular orthonormal column frames. Its real source-specific consumers are the [SMV common-window update](../../../../Papers/SouzaMarzariVanderbilt2001/Disentanglement.md) and [current-window constrained update](../../../../Papers/SouzaMarzariVanderbilt2001/OuterWindow.md).

## Leading eigenframe and trace score

For a Hermitian matrix $A\in\mathbb C^{D\times D}$ and $r\leq D$, `leadingEigenframe A hA hrank` has as columns the first $r$ vectors of Mathlib's decreasing orthonormal eigenbasis. `leadingEigenframe_isOrthonormal` proves $F_*^\dagger F_*=I_r$, and `leadingEigenframe_score` proves

$$
\operatorname{Re}\operatorname{tr}(F_*^\dagger A F_*)=\sum_{j=0}^{r-1}\lambda_j(A).
$$

For any other frame $F$ with $F^\dagger F=I_r$, `re_trace_compression_le_leadingEigenframe` proves

$$
\operatorname{Re}\operatorname{tr}(F^\dagger A F)\leq\operatorname{Re}\operatorname{tr}(F_*^\dagger A F_*).
$$

The result permits repeated eigenvalues, including a tie at the retained cutoff. It supplies a maximizing frame and exact value but no uniqueness theorem.

## A prescribed outer range

For an outer isometry $B\in\mathbb C^{D\times W}$, the range lemma proves $\operatorname{ran}F\subseteq\operatorname{ran}B$ iff $BB^\dagger F=F$. Canonical coefficients $C=B^\dagger F$ then satisfy $BC=F$ and $C^\dagger C=F^\dagger F$. Thus every admissible orthonormal ambient competitor is covered, not just a restricted list of chosen products.

`re_trace_compression_le_lifted_leadingEigenframe` applies the existing maximum principle to $Z=B^\dagger AB$ and lifts its leading coefficient frame $C_*$ to $BC_*$. The result maximizes the ambient trace over all contained orthonormal competitors. The rank bound is $r\leq W$, not merely $r\leq D$. Neither positivity nor invariance of the outer range under $A$ is required; an ambient eigenvector equation is not concluded. The [complete constrained companion](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-002-outer-range-ky-fan.tex) proves the range/Gram identities and the full reduction, with empty-index cases.

## Projector dual certificates

The final supporting lemmas give a spectrum-free upper bound. If $P^\dagger=P=P^2$, then both $P$ and $I-P$ are positive semidefinite. A native star-square factorization and cyclic trace prove $\operatorname{Re}\operatorname{tr}(AD)\ge0$ for positive semidefinite $A,D$, without commutation. Therefore a supplied decomposition $Z=tI+R^\dagger R-S^\dagger S$ yields $\operatorname{Re}\operatorname{tr}(PZ)\le t\operatorname{Re}\operatorname{tr}P+\operatorname{Re}\operatorname{tr}(R^\dagger R)$.

These are supporting `MATH-MATRIX-TRACE-LEM-001/002/003`, not new eigensolvers or a gap-uniqueness theorem. The real consumer outside staging is the [frozen-window word certificate](../../../../Numerics/Certificates/FrozenSelection.md), which checks the decomposition and a selected range before applying the bound. Its [complete companion](../../../../../../../../proofs/Numerics/NUMERICS-FROZEN-SELECTION-THM-001-selector-output.tex) proves the trace pairing, projector complement and dual argument. The seven earlier public declarations retain their exact types, universes, axiom lists and source-literal bodies; no generic module is moved or new staging path added.

## Proof dependency and scope

Matrix columns are realized as a finite Euclidean orthonormal family. A trace identity rewrites the compressed trace as the sum of the column quadratic forms, after which the reusable Ky Fan theorem applies. The equality statement uses the same eigenbasis realization. The construction is noncomputable exact spectral data, not an algorithm, numerical diagonalization, rank decision, tolerance policy or authentication of runtime eigenvalue ordering.

The module imports Mathlib and the same-staging inner-product theorem only. It contains no paper, BandGauge, audit or physics dependency and introduces no alternative matrix carrier. The [complete proof dossier](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-001-ky-fan-maximum.tex) records the spectral expansion, finite majorization argument and matrix specialization.
