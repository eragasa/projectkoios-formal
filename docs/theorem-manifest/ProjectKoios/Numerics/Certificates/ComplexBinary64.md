# `ProjectKoios/Numerics/Certificates/ComplexBinary64.lean`

| Stable ID | Declaration | Kind | Status | Scope and premises |
|---|---|---|---|---|
| `NUMERICS-COMPLEX64-DEF-001` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.Words` | abbreviation | implemented | typed rectangular logical matrix of real/imaginary word pairs |
| `NUMERICS-COMPLEX64-DEF-002` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.Exact` | abbreviation | implemented | Mathlib rational quadratic algebra with imaginary unit squared equal to minus one |
| `NUMERICS-COMPLEX64-DEF-003` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.ofRowMajor` | definition | implemented | exact logical array extent with in-bounds row-major indexing; no byte parser |
| `NUMERICS-COMPLEX64-DEF-004` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.valid` | definition | implemented | canonical finite FloatLib words in both components of every entry |
| `NUMERICS-COMPLEX64-DEF-005` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.decode` | definition | implemented | componentwise rational decoder, guarded separately by validity |
| `NUMERICS-COMPLEX64-DEF-006` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.denote` | definition | implemented | componentwise FloatLib real denotation in complex coordinates |
| `NUMERICS-COMPLEX64-DEF-007` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.embed` | definition | implemented | ring map from the exact complex rational carrier to Mathlib complex numbers |
| `NUMERICS-COMPLEX64-LEM-001` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.embed_apply` | lemma | proved; no admissions | the ring map gives the intended real and imaginary components |
| `NUMERICS-COMPLEX64-LEM-002` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.map_adjoint` | lemma | proved; no admissions | component embedding commutes with matrix adjoint |
| `NUMERICS-COMPLEX64-LEM-003` | `ProjectKoios.Numerics.Certificates.ComplexBinary64.map_decode_eq_denote` | lemma | proved; no admissions | accepted finite canonical words have identical rational-embedded and FloatLib complex denotations |
