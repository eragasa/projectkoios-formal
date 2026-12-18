# `ProjectKoios/Numerics/Certificates/PositivePartSnapshot.lean`

| Stable ID | Declaration | Kind | Status | Scope | Trust |
|---|---|---|---|---|---|
| `NUMERICS-CLIP-SNAPSHOT-DEF-001` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.Snapshot` | structure | implemented | immutable dimension-indexed packed complex payload, exact shape and extent | no pointers or native ownership premise |
| `NUMERICS-CLIP-SNAPSHOT-DEF-002` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.Snapshot.parse` | definition | implemented | length, layout tag and both dimensions checked without modular size aliasing | no arbitrary views, padding or layout conversion |
| `NUMERICS-CLIP-SNAPSHOT-LEM-001` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.Snapshot.parse_preserves_bytes` | lemma | proved; no admissions | parser retains the original bytes | no provenance inference |
| `NUMERICS-CLIP-SNAPSHOT-DEF-003` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.Snapshot.word` | definition | implemented | eight in-bounds little-endian byte reads for one component | no default byte use |
| `NUMERICS-CLIP-SNAPSHOT-DEF-004` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.Snapshot.words` | definition | implemented | logical row-major pairs of complex binary64 words | finite-word inspection is separate |
| `NUMERICS-CLIP-SNAPSHOT-DEF-005` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.check` | definition | implemented | validate all words, generate and check two weighted Gram witnesses and error budget | auxiliary proposal reconstructed exactly; no budget adjustment |
| `NUMERICS-CLIP-SNAPSHOT-DEF-006` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.deliver` | definition | implemented | successful acceptance returns the original typed output snapshot | no application consumer contract enforced |
| `NUMERICS-CLIP-SNAPSHOT-THM-001` | `ProjectKoios.Numerics.Certificates.PositivePartSnapshot.deliver_sound` | theorem | proved; no admissions | byte identity, Hermitian input, PSD candidate and squared Frobenius clipping error | standard axioms only; no native provenance or backend conformance |
