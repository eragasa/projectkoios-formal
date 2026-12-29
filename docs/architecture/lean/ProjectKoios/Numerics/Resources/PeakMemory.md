# Peak modeled memory over a finite trace

A `MemoryProfile` assigns one shared charge and a uniform cost per slot in each finite class. An observation lists counts that are live **at the same time**. `liveUnits` charges that observation, and `peakUnits` takes the maximum of these totals, starting at zero. A trace with no observations therefore differs from an observation with no live slots.

```mermaid
flowchart TD
    S[Shared charge and slot costs] --> L[Weighted total for each observation]
    T[Trace of simultaneous counts] --> L
    L --> P[Maximum total over the trace]
    B[Pointwise limits on counts] --> U[Each total is at most the charge of the limits]
    P --> C[Uniform peak cap]
    U --> C
```

A cap on each class bounds the peak; it need not be sharp when the maxima occur at different observations. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Resources/PeakMemory.md) and the [three-class consumer](../Pareto/MemoryUse.md). The model neither measures allocations nor verifies the producer's trace.
