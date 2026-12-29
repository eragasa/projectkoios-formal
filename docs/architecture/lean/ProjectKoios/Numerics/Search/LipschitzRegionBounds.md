# From a center evaluation to a regional lower bound

The regional evidence includes a Lipschitz constant, a domain, a center in that domain, an evaluation with an absolute error bound, and a radius containing the feasible part of the region. The center need not itself be feasible. The reported lower value may be weaker than the exact formula, but must round in the lower direction.

```mermaid
flowchart LR
    E[Center estimate minus evaluation error] --> F[Subtract K times radius]
    B[Feasible region inside ball and domain] --> F
    F --> L[Regional lower enclosure]
    O[Reported value at most the formula] --> L
```

The [metric lemma](../../Mathematics/Topology/MetricSpace/Lipschitz/LowerBound.md) provides the variation estimate. The [prune consumer](../Pareto/Certification.md) uses the lower value only after a separate incumbent comparison. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Search/LipschitzRegionBounds.md).
