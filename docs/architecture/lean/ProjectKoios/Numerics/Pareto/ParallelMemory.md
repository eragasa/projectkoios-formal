# Peak charge during handoff

Each observation pairs a [reachable queue state](../Search/BoundedParallel.md) with a certificate count. Pending records include the ready records and every live transfer copy. Worker bundles and handoff headers are reserved at capacity, including idle slots; workers' current items are not charged again as pending.

```mermaid
flowchart TD
    Q[Reachable pending-record bound] --> B[Bound each simultaneous charge]
    H[Reserved handoff headers and worker bundles] --> B
    R[Independent certificate limit] --> B
    B --> M[Peak over listed observations]
```

The [three-class peak bound](MemoryUse.md) requires no chronological relation between consecutive observations, but the bound says nothing about an omitted native allocation. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Pareto/ParallelMemory.md) and the [proof and 48-unit example](../../../../../../proofs/Numerics/NUMERICS-BPAR-MEM-THM-001-handoff-storage.tex).
