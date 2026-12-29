# `ProjectKoios/Numerics/Pareto/MemoryUse.lean`

The three classes count live copies, not merely scheduled workers. The negative result ranges over arbitrary supplied traces; it does not assert reachability by a particular scheduler.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-PARETO-MEM-DEF-001` | `ProjectKoios.Numerics.Pareto.CoverSlot` | inductive type | implemented | pending record, allocated scratch bundle, and buffered certificate classes | charge every represented live copy |
| `NUMERICS-PARETO-MEM-DEF-002` | `ProjectKoios.Numerics.Pareto.coverMemoryProfile` | definition | implemented | storage charges specialized to cover search | supplied costs; no allocation or scheduler implementation |
| `NUMERICS-PARETO-MEM-LEM-001` | `ProjectKoios.Numerics.Pareto.coverMemoryProfile_liveUnits` | lemma | proved; no admissions | expands the profile into shared, pending, scratch and certificate terms | single snapshot; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICS-PARETO-MEM-THM-001` | `ProjectKoios.Numerics.Pareto.peakUnits_le_of_cover_limits` | theorem | proved; no admissions | independent queue, scratch and buffer limits bound the total peak | limits supplied by a strategy, not inferred from runtime; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICS-PARETO-MEM-THM-002` | `ProjectKoios.Numerics.Pareto.no_peak_cap_from_worker_limit` | theorem | proved; no admissions | worker limit alone does not give a uniform bound over traces with positively charged pending records | unconstrained trace model, not a scheduler reachability claim; axioms: `propext`, `Classical.choice`, `Quot.sound` |
