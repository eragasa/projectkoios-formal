# `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/Orthonormalization.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/Orthonormalization.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-MATRIX-ORTHONORMALIZATION-DEF-001` | `ProjectKoios.Matrix.inverseSqrtOrthonormalization` | definition | implemented | inverse-positive-square-root column orthonormalization | finite complex rectangular matrix; total inverse; exact identities require positive-definite Gram matrix |
| `MATH-MATRIX-ORTHONORMALIZATION-LEM-001` | `ProjectKoios.Matrix.inverseSqrtOrthonormalization_isOrthonormal` | lemma | proved; no admissions | inverse-square-root construction has Gram identity | positive-definite Gram matrix; standard axioms only |
| `MATH-MATRIX-ORTHONORMALIZATION-LEM-002` | `ProjectKoios.Matrix.inverseSqrtOrthonormalization_mul_sqrt_gram` | lemma | proved; no admissions | positive Gram square root reconstructs the input frame | positive-definite Gram matrix; standard axioms only |
