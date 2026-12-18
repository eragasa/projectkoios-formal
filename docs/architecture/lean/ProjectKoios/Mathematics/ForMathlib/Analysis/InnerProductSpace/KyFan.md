# Finite inner-product-space Ky Fan principle

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean). Namespace: `ProjectKoios.LinearMap`. The intended upstream-shaped home is Mathlib `Analysis/InnerProductSpace/KyFan.lean`, namespace `LinearMap.IsSymmetric`; no upstream-readiness or submission claim is made.

This page explains the reusable finite-dimensional theorem. Its matrix consumer is [`Matrix/KyFan.lean`](../Matrix/KyFan.md), and its paper consumer is the [SMV frozen-neighbor update](../../../../Papers/SouzaMarzariVanderbilt2001/Disentanglement.md). The root-linked source manifest and Audit own declaration status; the paper leaf links the integrated-tree evidence. The preserved observation [AUD-SRC-076](../../../../../../../audit/source-literature.md#aud-src-076) locates Fan (1949), Theorem 1, printed p. 653/PDF p. 2. This module includes rank zero and proves the maximum, not Fan's minimum; the transfer does not establish accepted whole-reading or canonical identity.

## Statement

For a symmetric complex linear operator $A$ on a finite-dimensional inner-product space, let $\lambda_0\geq\lambda_1\geq\cdots$ be Mathlib's decreasing ordered eigenvalues. If $v_0,\ldots,v_{r-1}$ is any orthonormal family and $r$ does not exceed the supplied dimension, `sum_re_inner_le_sum_leading_eigenvalues` proves

$$
\sum_{j=0}^{r-1}\operatorname{Re}\langle Av_j,v_j\rangle\leq\sum_{j=0}^{r-1}\lambda_j.
$$

`leadingEigenvectorFamily` selects the first $r$ vectors of Mathlib's orthonormal eigenbasis, and `leadingEigenvectorFamily_score` proves that this family attains equality. Eigenvalue ties are allowed; the module neither classifies all equality cases nor asserts uniqueness.

## Proof dependency

`symmetric_re_inner_eq_eigenvalue_sum` expands each quadratic form in the orthonormal eigenbasis. For the aggregate coefficient $p_i=\sum_j|\langle e_i,v_j\rangle|^2$, Bessel gives $0\leq p_i\leq1$ and Parseval gives $\sum_i p_i=r$. A finite majorization lemma then shows that a decreasing eigenvalue sequence has weighted sum at most its first-$r$ sum under exactly those coefficient constraints. This is an exact finite proof and does not depend on numerical eigensolvers or a simple spectrum.

## Placement and boundary

The module imports Mathlib only and has no BandGauge, paper, audit or physical-model dependency. It stages generic mathematics with a real consumer outside `Mathematics/ForMathlib`. It proves no measurable, infinite-dimensional, perturbative, convergence or runtime-ordering result. The implementation proves the maximum against the pinned Mathlib spectral API; it does not assume the cited source theorem.
