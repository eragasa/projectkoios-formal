# `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/Budget.lean`

The residual split and feasibility criterion assume a projection. Attainment additionally uses finite dimension of the ambient real inner-product space and continuity of the secondary loss on the model subspace.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-INNER-PROJ-THM-002` | `Submodule.norm_sub_sq_eq_projection_residual_add_sq` | theorem | proved; no admissions | exact squared residual floor plus squared prediction displacement | common target and real inner product; projection exists; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `MATH-INNER-PROJ-LEM-001` | `Submodule.normBudget_nonempty_iff` | lemma | proved; no admissions | distance cap is reachable iff at least the closest prediction distance | common target; projection exists; closed cap; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `MATH-INNER-PROJ-THM-003` | `Submodule.exists_lexicographic_minimum_on_normBudget` | theorem | proved; no admissions | a nonempty distance cap admits a least secondary loss and a nearest tie, yielding an exact joint threshold criterion | finite-dimensional real inner-product prediction carrier; secondary loss continuous on the model subspace; axioms: `propext`, `Classical.choice`, `Quot.sound` |
