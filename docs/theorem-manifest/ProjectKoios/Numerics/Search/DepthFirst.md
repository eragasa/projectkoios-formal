# `ProjectKoios/Numerics/Search/DepthFirst.lean`

Guarded descent, finish, top-frame resumption and pop define the reachable logical states. The pending bound excludes the focus and counts deferred siblings, not occupied frame headers.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-DFS-DEF-001` | `ProjectKoios.Numerics.Search.DepthFirst.State` | structure | implemented | optional current work item and deferred sibling frames | nearest ancestor first; empty frames still occupy depth |
| `NUMERICS-DFS-DEF-002` | `ProjectKoios.Numerics.Search.DepthFirst.initial` | definition | implemented | focus the root with no occupied ancestor frames | single-root sequential model |
| `NUMERICS-DFS-DEF-003` | `ProjectKoios.Numerics.Search.DepthFirst.State.deferredCount` | definition | implemented | sum the number of deferred records in all occupied frames | does not count current item or frame headers |
| `NUMERICS-DFS-DEF-004` | `ProjectKoios.Numerics.Search.DepthFirst.Step` | inductive relation | implemented | guarded descent, finish, top-frame resumption and empty-frame pop | child list and pruning supplied externally; no coverage or runtime implementation |
| `NUMERICS-DFS-DEF-005` | `ProjectKoios.Numerics.Search.DepthFirst.Reachable` | definition | implemented | finite execution path from a single root | reflexive transitive closure of guarded steps |
| `NUMERICS-DFS-THM-001` | `ProjectKoios.Numerics.Search.DepthFirst.reachable_depth_deferred_le` | theorem | proved; no admissions | stack depth at most `D`, deferred records at most `D * (B - 1)` | `B` bounds all children and one becomes current; no certified splitting or allocator; axioms: `propext`, `Quot.sound` |
