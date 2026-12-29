# Depth and deferred records in a sequential traversal

A state has one optional current item and a stack of sibling lists. A descent immediately selects one child, pushes its siblings, and checks both remaining depth and total child count. Finishing clears the focus. Only the nearest frame may supply the next focus; a frame that has become empty still occupies depth until popped.

```mermaid
flowchart TD
    R[Root with empty stack] --> I[At most D frames and at most B minus one siblings per frame]
    G[Both guards on descent] --> I
    T[Finish, resume and pop do not increase either limit] --> I
    I --> H[Invariant along finite paths]
    H --> S[Sum deferred counts over occupied frames]
```

Natural subtraction saturates: if $B=0$ no descent is legal, while $B=1$ permits descents but no deferred siblings. The [memory consumer](../Pareto/DepthFirstMemory.md) uses the bound, not a claim that a search terminates or explores every item. See the [declaration manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Search/DepthFirst.md).
