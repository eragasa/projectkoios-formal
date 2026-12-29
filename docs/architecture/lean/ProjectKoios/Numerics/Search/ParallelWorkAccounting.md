# Logical tickets across parallel handoffs

A ready item, an in-flight handoff and an occupied worker each contribute one ticket to the live multiset. The [scheduler](BoundedParallel.md) charges two pending records during a copy, but both phases of the handoff carry the same ticket. Distinct queue entries with equal tickets are still counted with multiplicity: it takes a freshness guard, not the inventory definition, to exclude duplicates.

```mermaid
flowchart TD
    S[Raw scheduler step] --> B[Unique balanced submit, internal or retire event]
    B --> I[Live plus completed equals admitted]
    F[Fresh against the entire admission history] --> N[No duplicate admissions]
    I --> D[Completed is duplicate-free and disjoint from live]
    N --> D
    D --> R[Retired ticket stays out of the live inventory]
    C[Completion history only grows along a continuation] --> R
```

Forgetting a reachable ledger yields a reachable scheduler state, so its queue and transfer bounds still apply. The ledger histories are proof data, not additional storage charged to the scheduler. [Manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Search/ParallelWorkAccounting.md) · [Proof dossier](../../../../../../proofs/Numerics/NUMERICS-BPAR-WORK-THM-002-ticket-conservation.tex). No guarantee of eventual service or exactly-once external execution follows.
