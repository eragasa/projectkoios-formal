# `ProjectKoios/BandGauge/Alignment/TrialOverlapWhitening.lean`

These results distinguish a change of trial coordinates from enlargement of the trial span against a fixed reference. They do not authenticate the physical overlap metric, establish any finite-precision rank gate, or change the reference space.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `BG-TRIAL-THM-001` | `ProjectKoios.BandGauge.Alignment.whitenedTrial_overlap_mulVec_eq_zero_iff` | theorem | proved; no admissions | inverse-square-root whitening preserves exactly the kernel of the trial cross overlap | positive definite trial Gram in common ambient coordinates; reference fixed; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-TRIAL-LEM-001` | `ProjectKoios.BandGauge.Alignment.whitenedTrialProjector_mul_of_factor` | lemma | proved; no admissions | the larger whitened trial projector fixes the smaller whitened columns | larger trial Gram positive definite and smaller columns factor through larger trials; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-TRIAL-THM-002` | `ProjectKoios.BandGauge.Alignment.whitenedTrialProjector_eq_of_mutual_factor` | theorem | proved; no admissions | the whitened projector depends only on the trial column span | two positive definite trial Grams and mutual column factorizations; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-TRIAL-THM-003` | `ProjectKoios.BandGauge.Alignment.trialOverlap_gram_sub_eq_addedAction_gram` | theorem | proved; no admissions | enlarged overlap Gram minus original Gram is the Gram of the extra-projector action | orthonormal nested trial frames, one fixed reference common to both; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-TRIAL-LEM-002` | `ProjectKoios.BandGauge.Alignment.trialOverlap_gram_sub_posSemidef_of_nested` | lemma | proved; no admissions | enlarging the trial span cannot decrease any squared-direction overlap | exact positive-semidefinite difference, not strict improvement or runtime rank; axioms: `propext`, `Classical.choice`, `Quot.sound` |
