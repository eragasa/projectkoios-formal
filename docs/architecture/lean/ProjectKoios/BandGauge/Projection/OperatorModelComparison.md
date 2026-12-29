# Fixed-frame operator model comparison

At each training point the observation is the full ambient action $HF$, not just the compressed block $F^\dagger HF$. For orthonormal columns the residual Gram splits into the compressed mismatch Gram and the discarded-action Gram. A nonzero supplied discarded action can be realized by a Hermitian operator whose compression is zero.

```mermaid
flowchart TD
    gram[Orthonormal columns] --> split[Compressed mismatch and discarded action]
    gram --> witness[Hermitian off-block witness]
    discarded[Nonzero action orthogonal to the columns] --> witness
    fixed[Common sampled frames and channel matrices] --> design[Real and imaginary action columns]
    design --> ident[Column independence iff identifiability]
    design --> nested[Nested active sets give nested ranges]
    nested --> gain[Squared residual saving equals squared prediction shift]
    projection[Nested orthogonal projection identity] --> gain
```

The design stacks the real and imaginary entries with unit weights. Its linearity, identifiability and nesting use fixed frames, not orthonormality. The gain compares closest predictions for one target and one training metric; it gives neither coefficient conditioning nor held-out accuracy.

- [Lean owner](../../../../../../ProjectKoios/BandGauge/Projection/OperatorModelComparison.lean) and [declaration manifest](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/OperatorModelComparison.md).
- [Generic nested residual identity](../../Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.md).
- [Complete model-ladder proof](../../../../../../proofs/BandGauge/Projection/BG-MODEL-DESIGN-THM-002-fixed-embedding-model-ladder.tex).
