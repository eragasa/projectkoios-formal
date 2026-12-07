# Complex right-unitary Procrustes endpoints and values

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.lean), namespace `ProjectKoios.Matrix`. The intended promotion home is Mathlib `Analysis/Matrix/UnitaryProcrustes.lean`, namespace `Matrix`; no external port is performed.

## Mathematical role

For `candidate` $B$ and `reference` $A$, a supplied exact cross factorization $B^\dagger A=UH$ with unitary $U$ and nonnegative $H$ gives both squared right-unitary Procrustes bounds. A separate supporting lemma identifies the two endpoint residual values with Higham 1986 equation (2.5)'s finite singular-value sums. The subtractive residual is $BU-A$, the negative of the source's $A-BU$, with unchanged squared Frobenius norm.

For square input, `frobenius_polar_unitary_extrema` specializes the checked bounds and values to an identity candidate. It recovers Higham's Corollary 2.3 in the actual scoped Frobenius norm: the polar unitary is nearest, its negative is farthest, and both unsquared distances have the shifted-singular-value formulas. Norm nonnegativity justifies taking real square roots. Singular and empty cases are retained; no uniqueness, rectangular-isometry or other-norm theorem is asserted.

The module reuses native matrix/unitary objects, its established exact `frobeniusPower` abbreviation, the canonical polar positive factor and multiplicity-sensitive singular-value trace identities. The finite native prefix is the column dimension; singular, rectangular and empty cases are included without a numerical rank convention. The existing BandGauge endpoint adapters remain consumers, with their statements and stable IDs unchanged.

## Dependencies and authority

Public type dependencies are native singular values and matrix norms. The same-staging polar and singular-value modules supply proof dependencies, with no import of BandGauge, a work-specific Papers leaf or audit machinery. The owning Lean module's Mermaid schematic separates the two-sided trace-bound argument from the exact-value trace identities.

The [source-mirrored manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.md) owns declaration status. The [complete proof companion](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex) preserves the earlier endpoint proof and adds full proofs of the native trace bridges, equation (2.5), and the Corollary 2.3 specialization, including the identity Gram trace and unsquaring steps. Source locators and adaptation boundaries belong to the [Higham work leaf](../../../../../../../../ProjectKoios/Papers/Higham1986/README.md) and source audit, not a numerical implementation claim.

No result here chooses or authenticates a numerical SVD, floating rank, mesh, physical overlap, smooth gauge, sewn closure, topology or hopping locality.
