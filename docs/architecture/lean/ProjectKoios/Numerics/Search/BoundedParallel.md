# When one handoff occupies two records

An enqueue needs space in the ready FIFO. Dispatch moves its head into a source-only entry in a separately bounded handoff table. A copy step changes that entry's charge from one record to two without adding a table entry. Delivery removes the copied entry and installs the item in an idle worker slot; finishing clears a worker slot.

```mermaid
flowchart TD
    G[Ready and handoff admission guards] --> I[Queue and table lengths bounded along reachable paths]
    C[Each handoff phase charges at most two records] --> M[Pending records bounded by Q plus twice T]
    I --> M
```

The bound counts pending copies, not distinct jobs or worker-resident items. It does not establish job conservation, progress, native atomicity or the absence of extra runtime copies. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Search/BoundedParallel.md) and [peak-memory consumer](../Pareto/ParallelMemory.md).
