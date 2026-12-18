# Logical complex binary64 matrix words

The reusable decoder takes pairs of natural numbers representing the binary64 real and imaginary words in that order. `ofRowMajor` takes an already logically ordered array, checks exact length $mn$, and reads the pair at $in+j$ for row $i$ and column $j$ without a default. The type `Words m n` fixes the logical dimensions. Neither the adapter nor its type checks that an external producer obeyed the declared shape, order or layout; arrays for different shapes with the same extent cannot be distinguished without metadata.

`valid` invokes the existing [`DotProduct.validWord`](../../../../../../ProjectKoios/Numerics/Certificates/DotProduct.lean) for both components of every entry. The rational complex decode uses FloatLib's scalar decoder and Mathlib's `QuadraticAlgebra ℚ (-1) 0`. Its map into complex numbers respects multiplication and adjoints, and agrees on all checked words with the componentwise FloatLib real semantics. NaN, infinity and natural numbers outside the canonical 64-bit range are not accepted; signed zeros denote the same exact number while their supplied words remain distinct. The clipping checker's private embedding, adjoint and valid-word interpretation proofs specialize this shared helper; its established public API remains unchanged and both use the same native rational quadratic-algebra carrier. There is no byte parser, external format negotiation or runtime ownership claim.

```mermaid
flowchart TD
    extent[Declared shape and checked exact extent] --> words[Typed logical words]
    words --> valid[Canonical finite FloatLib decode]
    valid --> equal[Rational image agrees with complex semantics]
```
