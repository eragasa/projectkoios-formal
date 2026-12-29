# `ProjectKoios/Numerics/Pareto/ParallelMemory.lean`

The model reserves handoff headers and worker bundles separately from ready and transfer records. Each observation must be reachable and respect the supplied certificate cap; the theorem does not establish a native allocation trace.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-BPAR-MEM-DEF-001` | `ProjectKoios.Numerics.Pareto.parallelCoverSlots` | definition | implemented | binds pending copies, reserved worker bundles and certificate records to resource slots | handoff headers charged separately; idle scratch stays charged |
| `NUMERICS-BPAR-MEM-THM-001` | `ProjectKoios.Numerics.Pareto.peakUnits_le_of_boundedParallel` | theorem | proved; no admissions | guarded parallel queues give a peak bound accounting for simultaneous handoff copies | supplied sizes, header and worker reservations, and independently capped certificate buffer; axioms: `propext`, `Classical.choice`, `Quot.sound` |
