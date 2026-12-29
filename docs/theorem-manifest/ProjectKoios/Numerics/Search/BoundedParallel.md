# `ProjectKoios/Numerics/Search/BoundedParallel.lean`

The ready queue and handoff table have distinct admission guards. In the copied phase a single handoff entry charges two live pending records; worker-resident items are not pending records.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-BPAR-DEF-001` | `ProjectKoios.Numerics.Search.BoundedParallel.Handoff` | inductive type | implemented | distinguishes source-only and simultaneous source/destination transfer states | at most two represented copies per logical handoff |
| `NUMERICS-BPAR-DEF-002` | `ProjectKoios.Numerics.Search.BoundedParallel.Handoff.recordCount` | definition | implemented | charges one or two live work records per handoff | uniform per-record cost is supplied separately |
| `NUMERICS-BPAR-DEF-003` | `ProjectKoios.Numerics.Search.BoundedParallel.State` | structure | implemented | ready FIFO, handoff entries, and indexed optional worker items | one current item per worker index; no native thread mapping |
| `NUMERICS-BPAR-DEF-004` | `ProjectKoios.Numerics.Search.BoundedParallel.initial` | definition | implemented | empty ready queue and handoff table with idle worker slots | initial resource state, not evidence that native scratch is unallocated |
| `NUMERICS-BPAR-DEF-005` | `ProjectKoios.Numerics.Search.BoundedParallel.State.pendingRecordCount` | definition | implemented | counts ready records and each live transfer copy | worker-resident records and headers are separate |
| `NUMERICS-BPAR-DEF-006` | `ProjectKoios.Numerics.Search.BoundedParallel.Step` | inductive relation | implemented | guarded enqueue and dispatch, explicit copy interval, delivery to an idle slot, and finish | interleavings only; no fairness or native atomicity |
| `NUMERICS-BPAR-DEF-007` | `ProjectKoios.Numerics.Search.BoundedParallel.Reachable` | definition | implemented | finite modeled execution from the empty state | reflexive transitive closure of guarded steps |
| `NUMERICS-BPAR-THM-001` | `ProjectKoios.Numerics.Search.BoundedParallel.reachable_queue_record_bounds` | theorem | proved; no admissions | enforced entry caps `Q` and `T` imply at most `Q + 2 * T` live pending records | modeled source and destination overlap; not a byte or job-coverage guarantee; axioms: `propext`, `Quot.sound` |
