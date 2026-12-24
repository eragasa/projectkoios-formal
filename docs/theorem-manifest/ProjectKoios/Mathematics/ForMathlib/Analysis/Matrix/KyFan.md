# `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-MATRIX-SPECTRAL-DEF-001` | `ProjectKoios.Matrix.leadingEigenframe` | definition | implemented | leading Hermitian eigenvectors as rectangular frame | finite complex Hermitian matrix and retained-rank bound |
| `MATH-MATRIX-SPECTRAL-LEM-001` | `ProjectKoios.Matrix.leadingEigenframe_isOrthonormal` | lemma | proved; no admissions | leading eigenframe has Gram identity | finite complex Hermitian matrix; standard axioms only |
| `MATH-MATRIX-SPECTRAL-LEM-002` | `ProjectKoios.Matrix.leadingEigenframe_score` | lemma | proved; no admissions | leading eigenframe compressed trace is leading eigenvalue sum | decreasing Mathlib spectral ordering; standard axioms only |
| `MATH-MATRIX-SPECTRAL-THM-001` | `ProjectKoios.Matrix.re_trace_compression_le_leadingEigenframe` | theorem | proved; no admissions | finite matrix Ky Fan maximum principle | exact orthonormal candidate frame; standard axioms only |
| `MATH-MATRIX-SPECTRAL-LEM-003` | `ProjectKoios.Matrix.range_mulVecLin_le_iff_projector_mul_eq` | lemma | proved; no admissions | native range containment iff outer projector fixes the frame | exact outer Gram identity; arbitrary contained frame; standard axioms only |
| `MATH-MATRIX-SPECTRAL-LEM-004` | `ProjectKoios.Matrix.gram_conjTranspose_mul_of_range_le` | lemma | proved; no admissions | outer coordinate extraction preserves a contained frame's Gram matrix | exact outer Gram identity and native range inclusion; standard axioms only |
| `MATH-MATRIX-SPECTRAL-THM-002` | `ProjectKoios.Matrix.re_trace_compression_le_lifted_leadingEigenframe` | theorem | proved; no admissions | lifted compressed leading eigenframe maximizes the ambient trace within an outer range | Hermitian ambient operator, exact outer/candidate Gram identities, contained candidate and rank fitting outer dimension; standard axioms only |
| `MATH-MATRIX-TRACE-LEM-001` | `ProjectKoios.Matrix.re_trace_mul_nonneg_of_posSemidef` | lemma | proved; no admissions | real trace pairing of positive semidefinite matrices is nonnegative | finite complex matrices; no commutation premise; standard axioms only |
| `MATH-MATRIX-TRACE-LEM-002` | `ProjectKoios.Matrix.posSemidef_and_complement_of_isHermitian_idempotent` | lemma | proved; no admissions | an orthogonal projector and its complement are positive semidefinite | separate exact Hermiticity/idempotence; no nonempty/rank premise; standard axioms only |
| `MATH-MATRIX-TRACE-LEM-003` | `ProjectKoios.Matrix.re_trace_mul_le_of_gram_decomposition` | lemma | proved; no admissions | difference-of-Grams dual trace upper bound for orthogonal projectors | checked decomposition; arbitrary real shift and rectangular witnesses; no eigensolver/gap/uniqueness premise; standard axioms only |
