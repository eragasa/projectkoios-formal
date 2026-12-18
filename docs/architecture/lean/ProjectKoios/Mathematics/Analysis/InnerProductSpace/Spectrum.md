# Prescribed finite orthonormal eigenbasis representation

Source: [`Spectrum.lean`](../../../../../../../ProjectKoios/Mathematics/Analysis/InnerProductSpace/Spectrum.lean). Semantic namespace: `ProjectKoios.OrthonormalBasis`. The prospective target is Mathlib `Analysis/InnerProductSpace/Spectrum.lean`, not a new Koios spectral-data framework.

Given native complete orthonormal bases $a,b$ of the same inner-product space and an actual everywhere-defined linear map $T$ satisfying $T b_k=e_k b_k$, the bridge first proves $[T]_b^b=\operatorname{diag}(e)$. Native basis-matrix composition then gives $AU=U\operatorname{diag}(e)$, where $A=[T]_a^a$ and $U$ contains the $b$ coordinates in $a$. Full orthonormal-basis inversion yields $A=U\operatorname{diag}(e)U^\dagger$. This shares the substantive intrinsic-action → coordinates passage, not merely its final multiplication.

```mermaid
flowchart TD
    action["Actual intrinsic equations T b_k = e_k b_k"]
    bases["Native complete orthonormal bases a and b"]
    diagonal["LEM-001: diagonal coordinates in b"]
    intertwine["LEM-002: native coordinate change AU = U diag(e)"]
    inverse["Full-basis identity UU† = I"]
    reconstruction["LEM-003: same represented A = U diag(e) U†"]
    action --> diagonal
    bases --> diagonal
    diagonal --> intertwine
    bases --> intertwine
    bases --> inverse
    intertwine --> reconstruction
    inverse --> reconstruction
```

The imports are pinned Mathlib `Analysis.InnerProductSpace.PiL2` and the [ordinary-basis algebraic foundation](../../LinearAlgebra/Matrix/Basis.md). The established first two statements retain their exact names/IDs/propositions but now specialize `Basis.matrix_diagonal` and `Basis.matrix_intertwining`, which require no inner product or field. Only conjugate-transpose inversion needs orthonormality. Native `LinearMap.toMatrix_apply`, basis-matrix composition and complete orthonormal-basis inversion. The native symmetric-operator theorem identifies Mathlib's chosen eigenbasis; this bridge instead preserves an independently prescribed basis and needs no symmetry, distinctness, positivity or ordering. Real or complex scalars, different finite coordinate-label types and empty bases are allowed. There is no partial-domain, runtime-eigensolver or retained-cutoff transport.

The physical intertwining steps consume the ordinary-basis result directly; full reconstruction retains the orthonormal inverse. The actual outside-Mathematics consumers are [one-dimensional reconstruction](../../../FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SpectralDecomposition.md) and [rectangular reconstruction](../../../FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.md). Both prove their actual intrinsic mode action and complete prescribed bases before calling this bridge. A proper tall retained isometry does not supply its ambient inverse. [Controls](../../../../../../../tests/lean/PrescribedEigenbasis.lean) cover the generic statements, repeated nonreal levels, empty/zero cases and a wrong-shape rejection. Complete mathematical arguments are also included in both existing reconstruction companions.

Only the [root manifest](../../../../../../theorem-manifest.md#prescribed-finite-orthonormal-eigenbasis-representation) assigns status to `MATH-EIGENBASIS-LEM-001`–`003`. [Source/API identity](../../../../../../audit/source-library-provenance.md#aud-src-072) and [targeted validation](../../../../../../audit/trusted-base-audit.md#aud-val-199) are separate from independent/human acceptance or upstream transfer. No physics or paper module is imported here.
