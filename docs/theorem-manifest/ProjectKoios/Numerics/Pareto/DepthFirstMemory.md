# `ProjectKoios/Numerics/Pareto/DepthFirstMemory.lean`

Each observation must contain a reachable state, with an independently bounded certificate count. Reachability of individual states does not establish that the list is a chronological execution trace.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-DFS-MEM-DEF-001` | `ProjectKoios.Numerics.Pareto.depthFirstCoverSlots` | definition | implemented | map reachable depth-first observations to deferred, scratch and certificate counts | one reserved worker includes the current item; frame headers charged separately |
| `NUMERICS-DFS-MEM-THM-001` | `ProjectKoios.Numerics.Pareto.peakUnits_le_of_depthFirst` | theorem | proved; no admissions | guarded depth-first reachability yields a peak bound with reserved frame and scratch charges | finite modeled observations, separate certificate buffer cap and supplied sizes; axioms: `propext`, `Classical.choice`, `Quot.sound` |
