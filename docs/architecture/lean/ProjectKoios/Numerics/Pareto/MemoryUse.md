# Peak charge for pending work, worker scratch and certificates

`CoverSlot` specializes the [finite-class profile](../Resources/PeakMemory.md) to three live counts. For supplied limits $Q,P,R$ and costs $q,p,r$, every observed total is at most $s+Qq+Pp+Rr$, where $s$ is the shared charge. No scheduler is specified. In particular, $P$ counts allocated scratch bundles, not processors.

```mermaid
flowchart TD
    C[Independent limits on all three counts] --> U[Weighted cap on observed totals]
    U --> B[Peak bounded over supplied trace]
    W[Worker-only cap] --> X[Singleton trace with zero scratch and unbounded pending count]
    H[Positive pending cost] --> N[No uniform peak bound]
    X --> N
```

Failure of a uniform bound over these traces is not failure of a particular implementation. A scheduler-specific queue bound, trace completeness and a justified conversion from charges to bytes would be separate evidence. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Pareto/MemoryUse.md) and [proof dossier](../../../../../../proofs/Numerics/NUMERICS-PARETO-MEM-THM-002-peak-charge.tex).
