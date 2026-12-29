# `ProjectKoios/Mathematics/Topology/MetricSpace/Lipschitz/LowerBound.lean`

Transport a one-sided estimate from a center to a point in the same Lipschitz domain. The two distances and the variation constant refer to one pseudometric.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `MATH-METRIC-LIP-LEM-001` | `LipschitzOnWith.lower_bound_of_center` | lemma | proved; no admissions | transports a center lower estimate by subtracting a Lipschitz variation allowance | both points in the same Lipschitz domain, distance upper bound supplied; axioms: `propext`, `Classical.choice`, `Quot.sound` |
