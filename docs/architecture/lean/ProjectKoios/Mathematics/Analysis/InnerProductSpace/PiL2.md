# Finite product-coordinate Euclidean geometry

Source: [`ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.lean`](../../../../../../../ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.lean). Semantic namespace: `ProjectKoios.EuclideanSpace`. This prospective direct Mathlib-subject addition is separate from the unchanged legacy `ForMathlib` path.

## Actual finite mathematical content

The native vector on product indices has coefficient $v(j)=\prod_a v_a(j_a)$. Finite distributivity and conjugation prove $\langle\bigotimes_a v_a,\bigotimes_a w_a\rangle=\prod_a\langle v_a,w_a\rangle$ as an equality of counting inner products on product coordinates. The notation denotes the actual coefficient product, not an asserted isometry to an analytic Hilbert tensor product. Actual orthonormal axis families therefore give orthonormal product columns. A coordinate update separates the changed factor without division, so zero mode entries are harmless.

```mermaid
flowchart TD
    coefficients["Native product coefficients"]
    finite["Finite sum/product distributivity and conjugation"]
    inner["Actual inner product factors over axes"]
    orth["Orthonormal axis families"]
    product["Actual orthonormal product family"]
    update["One updated factor times unchanged factors"]
    coefficients --> inner
    finite --> inner
    inner --> product
    orth --> product
    coefficients --> update
```

## Dependencies, consumer and limits

The sole import is Mathlib's native `Analysis.InnerProductSpace.PiL2`. There is no local physics, quantity or paper dependency. The actual outside-space consumer is [`PiabNd/Rectangular.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean), which instantiates the family geometry with the proved one-dimensional sine states and uses the update identity for actual stencil action.

These scalar-generic finite results require no distinct summed energies, analytic Fubini, continuum sampling or runtime array order. Empty products and inventories retain their native algebraic meanings. Declaration status is in the [manifest](../../../../../../../docs/theorem-manifest.md#finite-product-coordinate-geometry-and-rectangular-piabnd); [AUD-SRC-070](../../../../../../../docs/audit/source-library-provenance.md#aud-src-070), [AUD-VAL-197](../../../../../../../docs/audit/trusted-base-audit.md#aud-val-197) and the [complete companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex) record source, affected checks and full proofs.
