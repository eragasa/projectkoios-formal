# What justifies removing a region?

A sound state has a feasible incumbent. Each feasible point either lies in some remaining region or already satisfies the incumbent comparison. Only membership in the union matters: the regions can overlap or repeat.

```mermaid
flowchart TD
    C[Initial feasible incumbent and full cover] --> I[Cover or gap]
    S[Children cover feasible portion of parent] --> P[Invariant preserved]
    L[Regional lower bound and monotone allowance] --> P
    U[No-worse feasible update or permutation] --> P
    I --> T[Sound state after a finite path]
    P --> T
```

The order on costs need only be a preorder. A prune compares the incumbent to the allowed value of a lower bound on the feasible part of the removed region. The [fixed-cap consumer](../Pareto/Certification.md) uses a real additive allowance. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Search/CoverRefinement.md).
