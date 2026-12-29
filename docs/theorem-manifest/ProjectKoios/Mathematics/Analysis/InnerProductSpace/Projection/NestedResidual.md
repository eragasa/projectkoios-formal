# `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.lean`

This exact identity in namespace `Submodule` supplies the squared training-gain formula in [OperatorModelComparison](../../../../BandGauge/Projection/OperatorModelComparison.md).

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-INNER-PROJ-THM-001` | `Submodule.norm_sub_starProjection_sq_eq_of_le` | theorem | proved; no admissions | the smaller squared projection residual equals the larger-model residual squared plus squared prediction change | nested real inner-product subspaces admitting projections, common target and metric; axioms: `propext`, `Classical.choice`, `Quot.sound` |
