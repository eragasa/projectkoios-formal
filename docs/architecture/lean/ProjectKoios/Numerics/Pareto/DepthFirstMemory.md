# Charging a sequential depth-first observation

The [traversal invariant](../Search/DepthFirst.md) supplies the pending-record limit. A profile reserves all $D$ headers in the shared charge and one worker bundle including the current item. Certificate count is supplied alongside each reachable state and needs its own limit $R$.

```mermaid
flowchart TD
    G[Reachability under both guards] --> Q[Pending record cap]
    H[Reserve D frame headers] --> P[Three-class peak estimate]
    Q --> P
    W[One scratch bundle] --> P
    C[Separate certificate cap] --> P
```

The [three-class peak theorem](MemoryUse.md) applies pointwise: each listed state must be reachable from the same root, but successive observations need not form steps of one execution. The [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Pareto/DepthFirstMemory.md) and [proof dossier](../../../../../../proofs/Numerics/NUMERICS-DFS-MEM-THM-001-depth-first-storage.tex) describe the model charges, not a bound on native allocation.
