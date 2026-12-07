# `ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Mathematics/ForMathlib/Analysis/InnerProductSpace/KyFan.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-INNERPRODUCT-SPECTRAL-LEM-001` | `ProjectKoios.LinearMap.symmetric_re_inner_eq_eigenvalue_sum` | lemma | proved; no admissions | Hermitian quadratic-form spectral expansion | finite-dimensional complex inner-product space; standard axioms only |
| `MATH-INNERPRODUCT-SPECTRAL-DEF-001` | `ProjectKoios.LinearMap.leadingEigenvectorFamily` | definition | implemented | first retained vectors of decreasing orthonormal eigenbasis | explicit dimension equality and retained-rank bound |
| `MATH-INNERPRODUCT-SPECTRAL-LEM-002` | `ProjectKoios.LinearMap.leadingEigenvectorFamily_orthonormal` | lemma | proved; no admissions | leading eigenvector family is orthonormal | finite-dimensional complex inner-product space; standard axioms only |
| `MATH-INNERPRODUCT-SPECTRAL-LEM-003` | `ProjectKoios.LinearMap.leadingEigenvectorFamily_score` | lemma | proved; no admissions | leading family attains leading eigenvalue sum | decreasing Mathlib spectral ordering; standard axioms only |
| `MATH-INNERPRODUCT-SPECTRAL-THM-001` | `ProjectKoios.LinearMap.sum_re_inner_le_sum_leading_eigenvalues` | theorem | proved; no admissions | finite complex Ky Fan family maximum principle | orthonormal finite family and retained-rank bound; standard axioms only |
