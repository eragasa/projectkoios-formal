# `ProjectKoios/Numerics/Pareto/Certification.lean`

Under one fixed operator cap, a supplied proof of closing a sound cover yields an additive comparison with every feasible point. A lower enclosure supports one prune; it does not establish the initial cover, termination or attainment.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-PARETO-COVER-LEM-001` | `ProjectKoios.Numerics.Pareto.fixedCap_prune_of_lipschitz` | lemma | proved; no admissions | combines regional lower and incumbent upper evidence into a valid prune | same operator cap; incumbent feasibility remains part of the cover invariant; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICS-PARETO-COVER-THM-001` | `ProjectKoios.Numerics.Pareto.fixedCap_cover_certificate_sound` | theorem | proved; no admissions | closed frontier proves a feasible incumbent and a global additive spectral gap under the same operator cap | proof-carrying refinement only; no executable checker or optimizer attainment hypothesis; axioms: `propext`, `Classical.choice`, `Quot.sound` |
