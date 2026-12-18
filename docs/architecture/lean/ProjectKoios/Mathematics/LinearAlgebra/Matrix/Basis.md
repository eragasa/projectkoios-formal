# Algebraic eigenbasis coordinates

Source: [`Basis.lean`](../../../../../../../ProjectKoios/Mathematics/LinearAlgebra/Matrix/Basis.lean). Namespace: `ProjectKoios.Module.Basis`. This mirrors the Mathlib subject file and imports only native `LinearAlgebra.Matrix.Basis`, with no local physics or paper dependency.

`matrix_diagonal` proves that actual equations $T b_i=e_i b_i$ determine the diagonal coordinate matrix in the supplied finite algebraic basis. `matrix_intertwining` composes native basis-coordinate maps to obtain $AU=U\operatorname{diag}(e)$ in another supplied finite basis. The assumptions are commutative-semiring module structure and finite basis labels with decidable equality: no inner product, norm, topology or field is needed. Empty bases and repeated scalars are permitted; no adjoint-inverse statement is included.

```mermaid
flowchart TD
    action["Actual action T b_i = e_i b_i"]
    basis["Finite algebraic basis b"]
    diagonal["matrix_diagonal: diagonal coordinates in b"]
    other["Another finite algebraic basis a"]
    intertwine["matrix_intertwining: AU = U diag(e)"]
    action --> diagonal
    basis --> diagonal
    diagonal --> intertwine
    other --> intertwine
```

The actual outside-Mathematics consumers are the [1D spectral intertwining](../../../FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SpectralDecomposition.md) and [rectangular intertwining](../../../FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.md) results. The [orthonormal helper](../../Analysis/InnerProductSpace/Spectrum.md) keeps its established propositions and IDs while specializing these facts, and adds the geometry needed for a conjugate-transpose inverse. This is weaker algebraic factoring, not a new spectral carrier, compatibility module or chosen eigensolver basis.

[Controls](../../../../../../../tests/lean/AlgebraicEigenbasis.lean) exercise arbitrary commutative-semiring modules, natural-number scalars, empty labels, a rational basis scaled by two and failure of transpose-as-inverse for that scaled basis. This separates coordinate intertwining from orthonormal inversion concretely. Formal status is assigned only by the [root manifest](../../../../../../theorem-manifest.md#prescribed-finite-orthonormal-eigenbasis-representation). [AUD-SRC-073](../../../../../../audit/source-library-provenance.md#aud-src-073) and [AUD-VAL-200](../../../../../../audit/trusted-base-audit.md#aud-val-200) record bounded source and validation evidence; no upstream transfer or scientific acceptance is implied.
