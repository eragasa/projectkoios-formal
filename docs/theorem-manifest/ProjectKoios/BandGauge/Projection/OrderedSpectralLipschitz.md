# `ProjectKoios/BandGauge/Projection/OrderedSpectralLipschitz.lean`

For one fixed orthonormal frame field and retained reference, the action-coordinate bound applies on and off the prediction range. Its coefficient-coordinate counterpart includes the sampled design norm. Neither computes a numerical enclosure of that norm.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `BG-SPECTRAL-LIP-DEF-001` | `ProjectKoios.BandGauge.Projection.orderedActionSpectralRms` | definition | implemented | complete ordered spectral RMS as a function of action observations | self-adjoint extension outside model predictions |
| `BG-SPECTRAL-LIP-LEM-002` | `ProjectKoios.BandGauge.Projection.orderedActionSpectralRms_frameActionColumn` | lemma | proved; no admissions | action-space evaluation agrees with the Hermitian model's ordered compression loss | same reference, no energy reshift; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-SPECTRAL-LIP-THM-001` | `ProjectKoios.BandGauge.Projection.orderedActionSpectralRms_abs_sub_le` | theorem | proved; no admissions | action-space loss difference bounded by action distance divided by the RMS scale | orthonormal fixed frames, repeated eigenvalues allowed, Hermitian extension on all observations; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-SPECTRAL-LIP-DEF-002` | `ProjectKoios.BandGauge.Projection.actionSpectralLipschitzConstant` | definition | implemented | reciprocal square root of sample count times rank | positive dimensions for RMS interpretation |
| `BG-SPECTRAL-LIP-LEM-001` | `ProjectKoios.BandGauge.Projection.lipschitzWith_orderedActionSpectralRms` | lemma | proved; no admissions | action-space bound in the Mathlib Lipschitz carrier | fixed orthonormal frames, all observations; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-SPECTRAL-LIP-DEF-003` | `ProjectKoios.BandGauge.Projection.euclideanFixedFrameActionDesign` | definition | implemented | original sampled action design with Euclidean active coefficients | changes input norm, not channel synthesis |
| `BG-SPECTRAL-LIP-THM-002` | `ProjectKoios.BandGauge.Projection.lipschitzWith_fixedFrameCoefficientSpectralRms` | theorem | proved; no admissions | coefficient-space constant multiplies the action-space constant by the Euclidean design norm | no injectivity or certified numerical norm estimate; axioms: `propext`, `Classical.choice`, `Quot.sound` |
