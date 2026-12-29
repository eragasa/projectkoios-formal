# A spectral fit that leaves action leakage

The reference is the identity on the first of two equal-size blocks. A single real amplitude $t$ sets the retained block and both coupling blocks. At $t=1$ every compressed eigenvalue is correct, but the off-block action has not vanished. This is a one-sample, positive-rank model; the conclusions below are exact for this family, not for arbitrary Hermitian fits.

```mermaid
flowchart TD
    H[Tied Hermitian blocks and fixed frame] --> A[Squared action error counts mismatch and leakage]
    H --> S[Ordered spectral RMS counts retained mismatch only]
    A --> I[Feasible squared-action cap gives a closed interval]
    I --> C[Clip the spectral center to that interval]
    S --> C
    C --> J[Exact threshold for both caps at one amplitude]
    A --> P[Opposing monotonicity between the centers]
    S --> P
    P --> E[Efficient amplitudes from one half through one]
```

The owner uses the [ordered spectral budget](OrderedSpectralBudget.md) for the loss conventions and `Decision.FinitePareto` for dominance. The [declaration manifest](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/ParetoLeakageExample.md) and [proof dossier](../../../../../../proofs/BandGauge/Projection/BG-PARETO-EXAMPLE-THM-003-joint-caps.tex) distinguish a cap on squared action RMS from a cap on spectral RMS.
