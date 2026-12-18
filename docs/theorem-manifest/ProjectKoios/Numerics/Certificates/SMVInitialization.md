# `ProjectKoios/Numerics/Certificates/SMVInitialization.lean`

| Stable ID | Declaration | Kind | Status | Scope and premises |
|---|---|---|---|---|
| `NUMERICS-SMV-INIT-DEF-001` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate` | structure | implemented | logical binary64 words for outer frame, trials, candidate and root; untrusted rational floor Gram factor, floor and squared frame-error budget |
| `NUMERICS-SMV-INIT-DEF-002` | `ProjectKoios.Numerics.Certificates.SMVInitialization.residualPower` | definition | implemented | exact rational sum of squared complex magnitudes |
| `NUMERICS-SMV-INIT-DEF-003` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check` | definition | implemented | checks finite words, exact outer Gram, exact root square against recomputed overlap, floor via an exact Gram factor, and squared budget |
| `NUMERICS-SMV-INIT-THM-001` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_sound` | theorem | proved; no admissions | acceptance proves the decoded outer Gram identity, positive floor and exact root conditions, and bounds squared Frobenius error to the specific decoded-input Löwdin frame; no runtime provenance or exact candidate orthonormality |
| `NUMERICS-SMV-INIT-DEF-004` | `ProjectKoios.Numerics.Certificates.SMVInitialization.ApproximateRootCertificate` | structure | implemented | shared word fields and squared frame-error budget, with a separate overlap Gram floor and rational bounds on the two unsquared residuals |
| `NUMERICS-SMV-INIT-DEF-005` | `ProjectKoios.Numerics.Certificates.SMVInitialization.ApproximateRootCertificate.check` | definition | implemented | check exact outer Gram, both strictly positive floors, squared residual enclosures and combined error budget; allows a nonzero root-square residual |
| `NUMERICS-SMV-INIT-THM-002` | `ProjectKoios.Numerics.Certificates.SMVInitialization.ApproximateRootCertificate.check_sound` | theorem | proved; no admissions | acceptance proves the exact outer Gram, positive definite decoded overlap, bounds on both decoded residuals and squared Frobenius error to the specific decoded-input Löwdin frame; no runtime provenance |
