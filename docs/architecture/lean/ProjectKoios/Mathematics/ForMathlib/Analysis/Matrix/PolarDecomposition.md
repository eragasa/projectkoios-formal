# Thin complex polar decomposition

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean), namespace `ProjectKoios.Matrix`. The intended upstream home is Mathlib `Analysis/Matrix/PolarDecomposition.lean`, namespace `Matrix`; no external port is performed.

## Mathematical role

A supplied thin polar decomposition records $A=UH$, $U^\dagger U=I$ and $H\succeq0$. The module constructs such data under the row/column cardinality condition, proves unconditional uniqueness of $H$, and proves positive definiteness and uniqueness of $U$ under injectivity of $A\,\mathrm{mulVec}$. The construction reuses a same-staging orthonormal-extension lemma; its established outside consumer is `ProjectKoios.BandGauge.Alignment.UnitaryProcrustes`.

For square matrices, the module also identifies the source sets $\lambda(H)=\sigma(H)=\sigma(A)$. It uses native `LinearMap.singularValues` on the Euclidean matrix realization, restricted to the first matrix-dimension entries. Genuine zero singular values remain; native trailing padding does not add a spurious zero for an invertible matrix. This result neither equates the eigenvalues of $A$ and $H$ nor asserts ordering, multiplicity or a condition-number formula.

For nonempty square matrices with injective `A.mulVec`, the module proves the finite largest/smallest singular-value ratio is the same for $H$ and $A$, and proves both denominators positive. This is the finite nonsingular case of Higham's $\kappa_2$ formula, not a new condition-number framework. It does not define conditioning for singular or empty matrices, establish an inverse/operator-norm formula, improve conditioning or supply a quantitative conditioning bound.

For every square polar witness, native `IsStarNormal A` is equivalent to `Commute U H`. The proof compares the nonnegative factors $H$ and $UHU^\dagger$: their squares are respectively $A^\dagger A$ and $AA^\dagger$, so nonnegative-square-root uniqueness turns normality into conjugation invariance and hence commutation. It includes singular and empty matrices without cancelling $H$. Higham states the equivalence in Lemma 2.1(iv) and refers its proof to [13], p. 276; that referenced proof is uninspected, and the formal argument is locally derived.

## Dependencies and authority

Native dependencies are Mathlib's matrix order and spectral theory, continuous-functional-calculus square-root uniqueness and spectral mapping, and finite-dimensional singular values. The same-staging [SingularValues](SingularValues.md) module now owns the extracted native Gram/singular-value bridge, which is reused without changing the public polar propositions or proof bodies. The mathematical dependency schematic lives in the owning Lean module's lettered section C; this page does not replace that source-defined schematic or create a second theorem inventory.

The [source-mirrored declaration manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.md) owns declaration status. The [complete proof companion](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex) contains the existence/uniqueness proof and explicit proofs of the canonical positive factor, spectral-set, finite condition-number and normality/commutation clauses. The [Higham work leaf](../../../../../../../../ProjectKoios/Papers/Higham1986/README.md) records exact source relationships and uncovered scope.

These are exact finite-dimensional results. They do not select or certify a numerical polar/SVD algorithm, a floating rank threshold, computed factors, physical states, or runtime scientific evidence.
