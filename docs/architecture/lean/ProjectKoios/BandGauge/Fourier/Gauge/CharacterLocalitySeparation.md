# Character mixing and finite locality separation

Source: [`CharacterLocalitySeparation.lean`](../../../../../../../ProjectKoios/BandGauge/Fourier/Gauge/CharacterLocalitySeparation.lean). Namespace: `ProjectKoios.BandGauge.Fourier.Gauge`. Ownership is the local BandGauge consumer of the established finite transform, support-power and right-gauge conventions, not a new state carrier or a proposed generic-library facade.

On a complete finite abelian momentum group, the supplied real amplitudes satisfy $c^2+s^2=1$. The two-coordinate mixer has upper-right entry $-s\overline{\chi(k)}$ and lower-left entry $s\chi(k)$; its extension is identity on an arbitrary finite complement. For the constant parent with distinguished entries $a,b$, right conjugation $A\mapsto U(k)^\dagger A U(k)$ preserves the complex spectrum as a set and gives selected Fourier entry $cs(b-a)$. No Hermiticity or nonsingularity of the parent is needed. A support that contains the trivial character and omits $\chi$ captures the constant parent fully but misses a nonzero gauged entry when $c,s,b-a$ are nonzero.

```mermaid
flowchart TD
    amplitudes[Real unit-circle amplitudes and unit-modulus character] --> unitary[Exact mixer extended by identity]
    unitary --> spectrum[Unchanged pointwise spectrum as a set]
    unitary --> coefficient[Selected coefficient is mixing product times parent difference]
    coefficient --> tail[Omitting this mode gives positive coefficient power]
    constant[Support keeps zero: constant parent tail vanishes] --> separation[Same spectrum but different finite support locality]
    spectrum --> separation
    tail --> separation
```

The established $3/5,4/5$ construction and all its prior declaration bodies remain unchanged. The new controls identify the rational specialization exactly, use a signed $5/13,-12/13$ mixer at retained dimension three, and check vanishing coefficients at zero mixing and equal parent entries. The complement may be empty. This is not an ordered-spectrum, physical-distance, continuum-decay or runtime-array theorem. The [complete companion](../../../../../../../proofs/BandGauge/Fourier/BG-FOURIER-GAUGE-THM-029-variable-character-locality.tex) explains the actual entry calculation, orthogonality and spectrum preservation. Declaration status remains in the [root-linked ledger](../../../../../../theorem-manifest.md); integrated checks and the inherited lint finding are in [AUD-VAL-230](../../../../../../audit/trusted-base-audit.md#aud-val-230).
