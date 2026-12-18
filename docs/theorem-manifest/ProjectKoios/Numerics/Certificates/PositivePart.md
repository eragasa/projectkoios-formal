# `ProjectKoios/Numerics/Certificates/PositivePart.lean`

| Stable ID | Declaration | Kind | Status | Scope | Trust |
|---|---|---|---|---|---|
| `NUMERICS-CLIP-CERT-DEF-001` | `ProjectKoios.Numerics.Certificates.PositivePart.RationalComplex` | abbreviation | implemented | native rational quadratic algebra with square root of negative one | no new arithmetic carrier |
| `NUMERICS-CLIP-CERT-DEF-002` | `ProjectKoios.Numerics.Certificates.PositivePart.wordMatrix` | definition | implemented | FloatLib word denotation in the real/imaginary order | not finite-data validation |
| `NUMERICS-CLIP-CERT-DEF-003` | `ProjectKoios.Numerics.Certificates.PositivePart.Certificate` | structure | implemented | input and output words, two Gram factors, squared Frobenius budget | no memory or runtime binding |
| `NUMERICS-CLIP-CERT-DEF-004` | `ProjectKoios.Numerics.Certificates.PositivePart.Certificate.check` | definition | implemented | word, Hermiticity, Gram and rational-budget checks | sufficient acceptance only; no profiler or native computation premise |
| `NUMERICS-CLIP-CERT-DEF-005` | `ProjectKoios.Numerics.Certificates.PositivePart.rationalMatrix` | definition | implemented | componentwise rational decoder | total defaults excluded by validation |
| `NUMERICS-CLIP-CERT-DEF-006` | `ProjectKoios.Numerics.Certificates.PositivePart.validWords` | definition | implemented | canonical and finite real and imaginary words | no native buffer semantics |
| `NUMERICS-CLIP-CERT-DEF-007` | `ProjectKoios.Numerics.Certificates.PositivePart.budget` | definition | implemented | squared rational residual plus twice real trace pairing | meaningful as bound under Hermitian and PSD conditions |
| `NUMERICS-CLIP-CERT-THM-001` | `ProjectKoios.Numerics.Certificates.PositivePart.Certificate.check_sound` | theorem | proved; no admissions | decoded input Hermitian and decoded output PSD within the squared error tolerance of spectral clipping | audit reports standard axioms only; no foreign call accepted or authenticated |
| `NUMERICS-CLIP-CERT-DEF-008` | `ProjectKoios.Numerics.Certificates.PositivePart.WeightedGram` | structure | implemented | rational row factors with separately checked rational weights | no classification as PSD until checking |
| `NUMERICS-CLIP-CERT-DEF-009` | `ProjectKoios.Numerics.Certificates.PositivePart.WeightedGram.matrix` | definition | implemented | exact weighted Gram presentation | sign and reconstruction checks are separate |
| `NUMERICS-CLIP-CERT-DEF-010` | `ProjectKoios.Numerics.Certificates.PositivePart.WeightedGram.propose` | definition | implemented | exact unpivoted LDL witness proposal, zero-pivot row guard | proof does not rely on generator correctness, completeness, or runtime complexity |
| `NUMERICS-CLIP-CERT-DEF-011` | `ProjectKoios.Numerics.Certificates.PositivePart.checkWeighted` | definition | implemented | recheck weights, candidate reconstruction and clipping budget | finite supplied words only; no foreign provenance |
| `NUMERICS-CLIP-CERT-THM-002` | `ProjectKoios.Numerics.Certificates.PositivePart.checkWeighted_sound` | theorem | proved; no admissions | same PSD and spectral-clipping error bound as the unweighted checker | standard axioms only; conditional on acceptance, independent of witness generation |
