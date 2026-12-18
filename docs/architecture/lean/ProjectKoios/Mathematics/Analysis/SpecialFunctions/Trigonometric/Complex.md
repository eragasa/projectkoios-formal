# Finite trigonometric normalization

Source: [`ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean`](../../../../../../../../ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean). Namespace: `ProjectKoios.Real`. This new generic module uses the current direct Mathlib-subject layout, not the legacy `ForMathlib` tree.

## Mathematical role

For natural $0<k\le N$ and $\theta=k\pi/(N+1)$, the module proves the unweighted sums $\sum_{j=1}^N\cos(2j\theta)=-1$ and $\sum_{j=1}^N\sin^2(j\theta)=(N+1)/2$. The native finite cosine-sum identity is multiplied by $\sin\theta$; admissibility gives $0<\theta<\pi$ and permits cancellation. The squared-sine result follows from the double-angle identity.

```mermaid
flowchart TD
    admissible["0 < k ≤ N<br/>sin θ is nonzero"]
    native["Native finite cosine-sum identity"]
    cos["Double-angle cosine sum = -1"]
    sin["Squared-sine sum = (N+1)/2"]
    admissible --> cos
    native --> cos
    cos --> sin
```

## Dependencies and consumer

The only import is pinned Mathlib's `Analysis.SpecialFunctions.Trigonometric.Complex`. No local model or paper is imported. The real outside-space consumer is [`QuantumMechanics/Piab1d/SineBasis.lean`](../../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean), whose explicit normalization proof uses the scalar sum. This mathematical result alone defines no vector, unit system, quadrature interpretation or operator.

The zero and endpoint indices are excluded. When $N=0$, the hypotheses have no instance; a downstream empty-family basis does not assert this nonempty scalar sum without an admissible index. Angles use radians and sums use counting weights.

Declaration status remains in the [manifest](../../../../../../../../docs/theorem-manifest.md#finite-trigonometric-normalization). Source/API identity is [AUD-SRC-068](../../../../../../../../docs/audit/source-library-provenance.md#aud-src-068); affected validation is [AUD-VAL-195](../../../../../../../../docs/audit/trusted-base-audit.md#aud-val-195). The complete scalar derivation is included in the [finite sine-basis companion](../../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex), not replaced by this schematic.
