# `ProjectKoios/Mathematics/Analysis/Matrix/Order.lean`

Authoritative declaration manifest for the cited owner module. The norm is Mathlib's matrix Euclidean operator norm. Proof status records kernel acceptance and named axiom reports, not source or numerical validation.

| Statement ID | Lean declaration | Kind | Proof status | Scientific content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-MATRIX-PSD-LEM-001` | `ProjectKoios.Matrix.norm_negPart_le_norm_sub_of_posSemidef` | lemma | proved; no admissions | the negative-part norm is a lower bound on the error of a positive semidefinite competitor | complex Hermitian square input and positive semidefinite competitor; named axiom report |
| `MATH-MATRIX-PSD-LEM-002` | `ProjectKoios.Matrix.norm_negPart_eq_max_neg_eigenvalue` | lemma | proved; no admissions | the norm of the negative part is the nonnegative part of minus the smallest eigenvalue | last position of the native finite decreasing eigenvalue sequence supplied; named axiom report |
| `MATH-MATRIX-PSD-THM-001` | `ProjectKoios.Matrix.posPart_isMinOn_norm_sub_posSemidef` | theorem | proved; no admissions | the positive part is a nearest positive semidefinite competitor with error equal to the negative-part norm | finite complex Hermitian input, including the empty case; no uniqueness; named axiom report |
