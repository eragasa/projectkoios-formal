# `ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.lean`

This page records exact uniform-mesh aliasing statements, not an FFT or native-source, interpolation, or runtime certificate.

The aliasing and synthesis statements use one common positive count on every axis of an unshifted mesh; the final witness is one-dimensional. They supply sufficient period-shift identities, not a converse classification of all aliases. The phase sign is positive with a factor $2\pi$, and coincident displacement representatives retain all their original term contributions. The scalar phase witness is not a Hermitian matrix or material-band counterexample. These contextual premises qualify the abbreviated supplied rows without changing their IDs, kinds or propositions.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `BG-FOURIER-ALIAS-DEF-001` | `ProjectKoios.BandGauge.Fourier.Support.integerLatticePhase` | definition | implemented | positive ordinary-lattice phase in fractional reciprocal coordinates | integer displacement and finite coordinate dimension |
| `BG-FOURIER-ALIAS-LEM-001` | `ProjectKoios.BandGauge.Fourier.Support.integerLatticePhase_add_period_on_uniformMesh` | lemma | proved; no admissions | adding componentwise integer mesh periods leaves the sampled phase unchanged | exact unshifted mesh `j/N`, common positive mesh count per axis; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-FOURIER-ALIAS-THM-001` | `ProjectKoios.BandGauge.Fourier.Support.uniformMesh_synthesis_eq_of_displacement_shifts` | theorem | proved; no admissions | shifting every displacement to a congruent representative preserves finite synthesis at all supplied mesh samples | finite coefficient blocks over a complex module; sums count all terms, including coincident representatives; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-FOURIER-ALIAS-THM-002` | `ProjectKoios.BandGauge.Fourier.Support.oneDimensional_uniformMesh_alias_separates_at_halfStep` | theorem | proved; no admissions | period and zero displacements agree on the full mesh but have opposite phase at a half mesh step | one dimension and positive unshifted mesh count; phase witness, not a material or Hermitian matrix counterexample; axioms: `propext`, `Classical.choice`, `Quot.sound` |
