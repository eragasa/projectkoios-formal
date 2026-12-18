# `ProjectKoios.Numerics.Certificates.PositivePartSnapshot`

The adapter consumes immutable dense square packet snapshots, verifies the fixed header and exact byte extent, and reads the real/imaginary words at proved in-bounds offsets. The weighted Gram proposals are ordinary exact data and independently rechecked in the [word-level checker](PositivePart.md). Successful delivery returns the original accepted candidate bytes. No native runtime is imported by the proof cone.

```mermaid
flowchart TD
    pack[Input, candidate and auxiliary packets] --> words[Layout check and exact indexed words]
    words --> gram[Generate weighted Gram witnesses]
    gram --> check[Check reconstruction and clipping budget]
    check --> same[Original candidate packet on acceptance]
```

See the [owner handoff](../../../../../tasks/numerics/spectral-clipping.md) for the ABI, capture limits and remaining production gate.
