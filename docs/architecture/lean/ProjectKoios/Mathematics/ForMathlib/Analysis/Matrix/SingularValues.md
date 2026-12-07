# Finite matrix singular-value sums

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean), namespace `ProjectKoios.Matrix`. The intended promotion home is Mathlib `Analysis/Matrix/SingularValues.lean`, namespace `Matrix`; no external port is performed.

## Mathematical role

For a complex rectangular matrix $A$, the module connects native `A.toEuclideanLin.singularValues` with the sorted eigenvalues of $A^\dagger A$. It proves that the real Gram trace is the sum of squared singular values and that the real Gram-square-root trace is their sum. All sums use the first column-dimension positions, including zero modes and multiplicities. Spectral-set equality alone cannot justify these sums.

The previously private square Gram/singular-value bridge has been extracted and generalized only as needed by the rectangular fitting matrices in Higham's equation (2.5). The polar module reuses it, and the Procrustes module consumes both trace identities. Their established BandGauge alignment adapters are the outside application consumers. No separate singular-value, condition-number or norm carrier is introduced.

## Dependencies and authority

The module imports pinned Mathlib singular values and matrix order, using native spectral/trace identities, Hermitian continuous functional calculus and finite reindexing. Its owning Lean module contains the mathematical Mermaid dependency schematic.

The [source-mirrored manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.md) owns declaration status. The [Procrustes proof companion](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex) gives complete supporting proofs and the equation (2.5) derivation. These exact identities neither compute nor authenticate a numerical SVD, rank, trace or input matrix.
