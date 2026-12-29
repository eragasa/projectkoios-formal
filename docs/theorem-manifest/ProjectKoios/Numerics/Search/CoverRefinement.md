# `ProjectKoios/Numerics/Search/CoverRefinement.lean`

In a preorder, a feasible point remains covered or already meets the incumbent comparison. The allowance must be monotone; the frontier need not be a partition.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-COVER-DEF-001` | `ProjectKoios.Numerics.Search.CoverRefinement.coveredBy` | definition | implemented | points in at least one region of the live frontier | overlaps and duplicate regions permitted |
| `NUMERICS-COVER-LEM-001` | `ProjectKoios.Numerics.Search.CoverRefinement.coveredBy_nil` | lemma | proved; no admissions | empty frontier covers no points | arbitrary point type; axioms: `propext`, `Quot.sound` |
| `NUMERICS-COVER-LEM-002` | `ProjectKoios.Numerics.Search.CoverRefinement.coveredBy_append` | lemma | proved; no admissions | concatenated frontiers cover the union of their covered sets | no disjointness assumption; axioms: `propext`, `Quot.sound` |
| `NUMERICS-COVER-LEM-003` | `ProjectKoios.Numerics.Search.CoverRefinement.coveredBy_cons` | lemma | proved; no admissions | prepending a region adds that region to the covered set | no disjointness assumption; axioms: `propext`, `Quot.sound` |
| `NUMERICS-COVER-DEF-002` | `ProjectKoios.Numerics.Search.CoverRefinement.State` | structure | implemented | logical unresolved regions and an incumbent | not a physical queue or an authenticated runtime snapshot |
| `NUMERICS-COVER-DEF-003` | `ProjectKoios.Numerics.Search.CoverRefinement.State.Sound` | definition | implemented | feasible incumbent and every feasible point covered or already bounded by the allowance | preordered objective values, no completed-search premise |
| `NUMERICS-COVER-DEF-004` | `ProjectKoios.Numerics.Search.CoverRefinement.Step` | inductive relation | implemented | proof-carrying split, prune, feasible improvement and permutation | no splitter, lower-bound evaluator, or live-ticket binding |
| `NUMERICS-COVER-THM-001` | `ProjectKoios.Numerics.Search.CoverRefinement.Step.preserves_sound` | theorem | proved; no admissions | guarded cover refinement preserves feasibility and the cover-or-gap invariant | monotone allowance and actual regional proof obligations; axioms: `propext`, `Quot.sound` |
| `NUMERICS-COVER-THM-002` | `ProjectKoios.Numerics.Search.CoverRefinement.State.sound_of_reachable` | theorem | proved; no admissions | full initial cover and feasible incumbent imply soundness after finite valid refinement | no search termination or numerical bound validity inferred; axioms: `propext`, `Quot.sound` |
