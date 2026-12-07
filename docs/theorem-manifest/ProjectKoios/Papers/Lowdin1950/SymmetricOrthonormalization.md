# `ProjectKoios/Papers/Lowdin1950/SymmetricOrthonormalization.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Papers/Lowdin1950/SymmetricOrthonormalization.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `LOWDIN1950-ORTHONORMALIZATION-DEF-001` | `ProjectKoios.Papers.Lowdin1950.overlapCorrection` | definition | implemented | Löwdin equation (1) overlap correction S = FᴴF - I | finite complex coordinate adaptation; normalization not built into value; source: [Lowdin1950NonOrthogonality, Eqn. (1)] |
| `LOWDIN1950-ORTHONORMALIZATION-LEM-001` | `ProjectKoios.Papers.Lowdin1950.one_add_overlapCorrection` | lemma | proved; no admissions | identity plus overlap correction equals the Gram matrix | no rank or orthonormality premise; standard axioms only; source: [Lowdin1950NonOrthogonality, Eqn. (1)] |
| `LOWDIN1950-ORTHONORMALIZATION-DEF-002` | `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization` | definition | implemented | [Lowdin1950NonOrthogonality, Eqn. (15)] symmetric inverse-square-root construction; Eqn. (16) series unproved | total inverse; full-rank use requires positive-definite Gram matrix; source: [Lowdin1950NonOrthogonality, Eqn. (15)] |
| `LOWDIN1950-ORTHONORMALIZATION-LEM-002` | `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_eq_inverseSqrtOrthonormalization` | lemma | proved; no admissions | source construction equals reusable Gram inverse-square-root construction | exact source-to-generic rewrite; standard axioms only; source: [Lowdin1950NonOrthogonality, Eqn. (15)] |
| `LOWDIN1950-ORTHONORMALIZATION-LEM-003` | `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_isOrthonormal` | lemma | proved; no admissions | [Lowdin1950NonOrthogonality, Eqn. (17)] orthonormality for the Eqn. (15) construction | positive-definite Gram matrix; standard axioms only; source: [Lowdin1950NonOrthogonality, Eqn. (17)] |
| `LOWDIN1950-ORTHONORMALIZATION-LEM-004` | `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_mul_sqrt_gram` | lemma | proved; no admissions | reader-derived reconstruction from [Lowdin1950NonOrthogonality, Eqn. (15)], not a second printed relation | positive-definite Gram matrix; standard axioms only; source: [Lowdin1950NonOrthogonality, Eqn. (15)] |
