# `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean`. It records declarations physically owned by that file in source order. Imported or downstream declarations are not repeated here.

Proof status records Lean acceptance and named axiom reports only. Source fidelity, numerical applicability, novelty, evidence acceptance and publication status remain separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-MATRIX-SINGULAR-LEM-001` | `ProjectKoios.Matrix.singularValues_eq_sqrt_gram_eigenvalues₀` | lemma | proved; no admissions | a native rectangular matrix singular value is the square root of its corresponding sorted Gram eigenvalue | finite complex matrices; native Euclidean realization and first column-dimension positions; extracted/generalized from the old private square polar helper for actual equation (2.5) consumers; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `MATH-MATRIX-SINGULAR-LEM-002` | `ProjectKoios.Matrix.trace_gram_re_eq_sum_sq_singularValues` | lemma | proved; no admissions | the real Gram trace is the finite sum of squared singular values, with multiplicity | supports Higham 1986 Theorem 2.2 eq. (2.5); includes rank-deficient, wide and empty cases; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `MATH-MATRIX-SINGULAR-LEM-003` | `ProjectKoios.Matrix.trace_sqrt_gram_re_eq_sum_singularValues` | lemma | proved; no admissions | the real Gram-square-root trace is the finite sum of singular values, with multiplicity | native Hermitian functional calculus, unitary trace invariance and finite reindexing; no new singular-value or matrix-norm carrier; axioms: `propext`, `Classical.choice`, `Quot.sound` |
