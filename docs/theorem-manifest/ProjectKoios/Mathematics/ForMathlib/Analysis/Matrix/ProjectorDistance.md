# `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-MATRIX-PROJECTOR-DEF-001` | `ProjectKoios.Matrix.frameSpillage` | definition | implemented | equal-rank overlap-entry spillage | finite complex frames; no orthonormality built into the value; source: [SouzaMarzariVanderbilt2001, Eqn. (9)] |
| `MATH-MATRIX-PROJECTOR-LEM-001` | `ProjectKoios.Matrix.frameSpillage_eq_re_trace_projector_mul_complement` | lemma | proved; no admissions | overlap-entry loss equals the frame-projector/complement trace | equal finite retained type and exact orthonormal columns; standard axioms only; source: [SouzaMarzariVanderbilt2001, Eqn. (9)] |
| `MATH-MATRIX-PROJECTOR-LEM-002` | `ProjectKoios.Matrix.frameSpillage_nonneg` | lemma | proved; no admissions | equal-rank orthonormal-frame spillage is nonnegative | exact endpoint orthonormality; positive-semidefinite complement argument; standard axioms only; source: [SouzaMarzariVanderbilt2001, Eqn. (9)] |
| `MATH-MATRIX-PROJECTOR-LEM-003` | `ProjectKoios.Matrix.frameSpillage_eq_zero_iff_projector_eq` | lemma | proved; no admissions | zero spillage iff equal ambient projector matrices | exact equal-rank orthonormal frames; square unitary overlap; standard axioms only; source: [SouzaMarzariVanderbilt2001, Eqn. (9)] |
