# Transporting a center lower estimate

For a real function that is $K$-Lipschitz on a supplied domain, a center lower estimate $a\le f(c)$ gives $a-Kr\le f(x)$ whenever both points lie in the domain and $d(x,c)\le r$. The result uses neither a feasible set nor an optimization problem.

```mermaid
flowchart LR
    D[Both points in the Lipschitz domain] --> V[Variation at most K times radius]
    R[Distance bounded by radius] --> V
    V --> L[Lower estimate at comparison point]
    C[Lower estimate at center] --> L
```

The [regional enclosure consumer](../../../../Numerics/Search/LipschitzRegionBounds.md) applies the result only where it has domain and radius witnesses. See the [manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/Topology/MetricSpace/Lipschitz/LowerBound.md).
