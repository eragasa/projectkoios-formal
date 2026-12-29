# `ProjectKoios/Numerics/Resources/PeakMemory.lean`

A fixed profile charges simultaneously live counts at each observation. The peak is the maximum total, not the sum of the maxima of individual classes. An empty trace has peak zero.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-MEMORY-DEF-001` | `ProjectKoios.Numerics.Resources.MemoryProfile` | structure | implemented | shared and per-class live-slot charges | common units, uniform per-class charges; no runtime byte or allocator binding |
| `NUMERICS-MEMORY-DEF-002` | `ProjectKoios.Numerics.Resources.MemoryProfile.liveUnits` | definition | implemented | weighted total of simultaneously live counts | one supplied observation |
| `NUMERICS-MEMORY-DEF-003` | `ProjectKoios.Numerics.Resources.MemoryProfile.peakUnits` | definition | implemented | maximum total charge over a finite trace | empty trace has zero observables; trace completeness separate |
| `NUMERICS-MEMORY-LEM-001` | `ProjectKoios.Numerics.Resources.MemoryProfile.liveUnits_mono` | lemma | proved; no admissions | componentwise count increase cannot lower modeled usage | fixed profile; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICS-MEMORY-LEM-002` | `ProjectKoios.Numerics.Resources.MemoryProfile.peakUnits_le_iff` | lemma | proved; no admissions | peak cap iff every supplied observation satisfies it | finite trace; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICS-MEMORY-THM-001` | `ProjectKoios.Numerics.Resources.MemoryProfile.peakUnits_le_of_slot_bounds` | theorem | proved; no admissions | per-class limits give a uniform weighted peak bound | class limits need not be jointly attained; axioms: `propext`, `Classical.choice`, `Quot.sound` |
