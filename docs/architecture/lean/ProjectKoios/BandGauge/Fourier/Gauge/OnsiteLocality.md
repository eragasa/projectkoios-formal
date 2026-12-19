# Onsite power and the relative gauge

Source: [`OnsiteLocality.lean`](../../../../../../../ProjectKoios/BandGauge/Fourier/Gauge/OnsiteLocality.lean). Namespace: `ProjectKoios.BandGauge.Fourier.Gauge`. This local finite-Fourier consumer reuses the existing transform, Parseval identity and native matrix unitary group.

For a complete finite momentum group of size $N>0$, the coefficient at the trivial character is the uniform mean $\overline F$. The omitted coefficient power for the onsite mask is exactly $N^{-1}\sum_k\|F(k)-\overline F\|_F^2$. The matrix-entry sum is not divided by the retained dimension. Consequently this tail vanishes precisely for a constant field. Rectangular fields and empty row/column carriers are included; Hermiticity is unnecessary.

For a constant square parent $A$ and a supplied pointwise unitary gauge, the represented field is $F(k)=U(k)^\dagger A U(k)$. Given any base point $k_0$, equality $F(k)=F(k_0)$ is equivalent to commutation of $U(k)U(k_0)^\dagger$ with $A$. Combining the two equivalences gives the exact positive-tail criterion, without treating gauge variation alone as operator variation.

```mermaid
flowchart TD
    parseval[Onsite residual and finite Parseval] --> variance[Uniform mean squared deviation]
    variance --> constant[Zero tail iff the field is constant]
    cancel[Two-sided unitary cancellation in the right-action order] --> relative[Equal conjugates iff the relative gauge commutes]
    constant --> criterion[Positive onsite tail iff a relative gauge fails to commute]
    relative --> criterion
```

The five controls include a genuinely varying swap within a degenerate block of a nonscalar rank-three parent (zero tail), the same swap applied to a coordinate projector (positive tail and a noncommuting relative gauge at any base), and an arbitrary constant unitary (zero tail). The [complete companion](../../../../../../../proofs/BandGauge/Fourier/BG-FOURIER-GAUGE-THM-031-onsite-relative-gauge.tex) proves the variance, constancy and cancellation ingredients. The root-linked ledger owns declaration status; [AUD-VAL-230](../../../../../../audit/trusted-base-audit.md#aud-val-230) records fresh checks. This is only the trivial-character mask on the stipulated finite mesh, not a higher-cutoff criterion, a physical Wannier-state binding, continuum localization or a runtime certificate.
