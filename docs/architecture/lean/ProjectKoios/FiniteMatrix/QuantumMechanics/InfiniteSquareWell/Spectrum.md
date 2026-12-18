# Exact scalar mode analysis and downstream stencil comparisons

Source: [`Spectrum.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Spectrum.lean). The established namespace is `ProjectKoios.QuantumMechanics.Piab1d`.

The independently defined signed stencil is analyzed using antisymmetric combinations of counter-propagating complex translation characters. Nonzero phase and endpoint quantization give the exact local recurrence and finite boundary restriction; the canonical phase supplies unchanged cosine eigenvalues and actual matrix action. This is not normalized completeness or continuum spectral realization.

```mermaid
flowchart TD
    construction["Actual signed real stencil and explicit corner closure"]
    carriers["Native complex difference and declared periodic carriers"]
    comparisons["Preserved complexification / periodic comparison bridges"]
    phase["Nonzero phase and endpoint quantization"]
    recurrence["Actual antisymmetric recurrence and finite restriction"]
    canonical["Canonical phase and exact cosine levels"]
    action["Actual signed parent matrix eigen-equation"]
    construction --> comparisons
    carriers --> comparisons
    phase --> recurrence
    recurrence --> canonical
    comparisons --> action
    canonical --> action
```

The unchanged `PIAB1D-FD-THM-002` and `PIAB1D-BOUNDARY-THM-003/004` declarations move here from [FiniteDifference](FiniteDifference.md), preserving exact names, IDs, propositions and proofs. Their native carriers import legacy mode analysis, so keeping them in construction would retain a spectral dependency despite removing a direct import named Spectrum. Construction now imports neither this owner nor the legacy mode chain.

The 29 legacy declaration docstrings now lead with mathematical meaning and explicit conventions. In particular, the old sine-convention word `normalized` is not unit norm, and unrestricted natural-index action equations need not supply nonzero eigenvectors. No declaration name, ID, proposition or proof body changes in this scalar owner. The actual downstream consumers are [SineBasis](SineBasis.md), which proves the prescribed normalized complete finite basis, and [SpectralDecomposition](SpectralDecomposition.md), which binds it to the adopted parent's actual parameters/energies. The [existing cosine companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SPECTRUM-THM-015-canonical-mode-cosine-eigenpair.tex) and its attached proposition remain unchanged. No native sorted-spectrum, boundary-condition equivalence, continuum sampling or runtime identity is inferred. The [manifest](../../../../../../theorem-manifest.md), [AUD-SRC-072](../../../../../../audit/source-library-provenance.md#aud-src-072) and [AUD-VAL-199](../../../../../../audit/trusted-base-audit.md#aud-val-199) retain separate status/source/validation authority.
