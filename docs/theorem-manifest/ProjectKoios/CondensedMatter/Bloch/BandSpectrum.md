# `ProjectKoios/CondensedMatter/Bloch/BandSpectrum.lean`

This page records exact results for ordered eigenenergies of a finite represented operator at supplied sample indices. Proof status does not establish smooth branch labels, runtime correspondence, or material accuracy.

The matrix index type is finite; the sample type need not be finite or topological. Ordering is native descending order, not the prescribed ascending mode order of the finite-well API. The gauge is supplied exactly on the same samples and square represented operator. The supporting difference identity uses one constant reference within each plotted field; it does not identify absolute energy zeros or authorize reference/gauge fitting of operator or observable errors. These conventions qualify the supplied rows without changing their kinds, IDs or propositions.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `CM-BLOCH-BANDS-DEF-001` | `ProjectKoios.CondensedMatter.Bloch.orderedBandEnergies` | definition | implemented | descending eigenenergy array at each sample with multiplicities | supplied Hermitian field and native Mathlib ordering; no occupation, eigenvector tracking, or interpolation assumed |
| `CM-BLOCH-BANDS-THM-001` | `ProjectKoios.CondensedMatter.Bloch.orderedBandEnergies_rightConjugation` | theorem | proved; no admissions | right-unitary conjugation preserves the entire ordered band array including repeated levels | common exact sampled Hermitian field up to supplied pointwise unitary; no spectral gap assumption; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `CM-BLOCH-BANDS-LEM-001` | `ProjectKoios.CondensedMatter.Bloch.orderedBandEnergyDifference_rightConjugation_sub_reference` | lemma | proved; no admissions | any difference between two labeled samples is invariant under the gauge and a constant shift of energy reference | one common reference within each plotted field, same two samples and indices across fields; no derivative or curvature assertion; axioms: `propext`, `Classical.choice`, `Quot.sound` |
