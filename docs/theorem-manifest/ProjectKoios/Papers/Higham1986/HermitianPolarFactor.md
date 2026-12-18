# `ProjectKoios/Papers/Higham1986/HermitianPolarFactor.lean`

Authoritative declaration manifest for Higham §2.3's source-facing adapter. The source norm is the Euclidean operator norm; no numerical algorithm or evidence is inferred.

| Statement ID | Lean declaration | Kind | Proof status | Scientific content | Assumptions / authorities |
|---|---|---|---|---|---|
| `HIGHAM1986-HERMITIAN-LEM-001` | `ProjectKoios.Papers.Higham1986.polarMidpoint_minimizes` | lemma | proved; no admissions | the polar midpoint is positive semidefinite and attains the exact minimum, given by the negative part of the last eigenvalue and by half the polar-factor error | `[Higham1986, Lemma 2.4(i)–(ii)]`; last eigenvalue supplied; named axiom report |
| `HIGHAM1986-HERMITIAN-LEM-002` | `ProjectKoios.Papers.Higham1986.norm_sub_positiveFactor_le_two_mul_norm_sub` | lemma | proved; no admissions | the positive factor incurs at most twice the error of every positive semidefinite competitor | `[Higham1986, Lemma 2.4(iii)]`; no rank or nonempty premise; named axiom report |
| `HIGHAM1986-HERMITIAN-LEM-003` | `ProjectKoios.Papers.Higham1986.positiveFactor_eq_eigenvectorUnitary_diagonal_abs` | lemma | proved; no admissions | the positive factor is diagonal in the input's native eigenbasis, with absolute eigenvalues | `[Higham1986, Eqn. (2.10), positive-factor formula, and Lemma 2.4(iv)]`; named axiom report |
