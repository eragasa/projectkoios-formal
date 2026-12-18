# `ProjectKoios.Numerics.Certificates.PositivePart`

The checker decodes supplied real/imaginary binary64 words into rational complex values. It rejects non-Hermitian input, nonmatching candidate Gram factors and insufficient squared error budgets. The auxiliary PSD matrix is the Gram matrix of a rational factor. Exact LDL elimination can propose weighted Gram data without square roots; the checker independently tests the reconstruction, weight signs and residual budget. Acceptance gives the mathematical statement about the original logical words; it cannot identify where those words came from or whom a foreign routine gave them to.

```mermaid
flowchart LR
    words[Input and output binary64 words] --> decode[Exact rational complex matrices]
    witness[Exact Gram witnesses] --> check[Hermiticity, PSD and rational budget]
    decode --> check --> bound[PSD output close to the spectral clip]
```

The [test-only native pilot](../../../../../../tests/native/positive-part/README.md) demonstrates fixed-layout capture and exact replay of accepted/rejected words; it is not imported by this module. The [packed boundary](PositivePartSnapshot.md) uses weighted Gram generation with the same word semantics. Production buffer provenance, additional layouts and witness-coverage guarantees remain [proposals](../../../../../proposed_proofs/higham-numerical-certification.md#ffi-binding-for-spectral-clipping).
