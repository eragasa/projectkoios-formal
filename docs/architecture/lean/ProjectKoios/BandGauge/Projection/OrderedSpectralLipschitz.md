# How far can ordered spectral RMS move?

Keep the orthonormal frames and the reference spectrum fixed. Unstacking an action vector into complex matrix entries preserves its Euclidean norm as total Frobenius norm. The frame adjoint and Hermitian-part map contract this norm. Ordered Hoffman–Wielandt then controls the displacement of the entire ordered spectrum, without pairing eigenvectors or assuming simple eigenvalues.

```mermaid
flowchart TD
    X[Action displacement] --> C[Compression displacement]
    C --> V[Ordered spectrum displacement]
    V --> L[Change of normalized loss]
    D[Euclidean design norm] --> Q[Coefficient loss bound]
    L --> Q
```

The reverse triangle inequality at one reference turns spectral displacement into a bound on change of loss. For positive sample count $m$ and retained rank $n$, the normalization factor is $1/\sqrt{mn}$. Composing with the sampled coefficient design adds its induced norm as a factor, not its inverse. A [regional lower enclosure](../../Numerics/Search/LipschitzRegionBounds.md) still needs a radius, coverage and center evaluation evidence; the constant supplies none of those inputs. See the [manifest](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/OrderedSpectralLipschitz.md) and [proof dossier](../../../../../../proofs/BandGauge/Projection/BG-SPECTRAL-LIP-THM-001-action-displacement.tex).
