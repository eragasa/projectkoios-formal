# `ProjectKoios/BandGauge/Projection/CompressionFunctionalCalculus.lean`

This module-owned page is authoritative only through the root-linked declaration manifest. Kernel acceptance and named axiom reports do not establish upstream, runtime or scientific acceptance.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `BG-PROJECTION-LEM-021` | `ProjectKoios.BandGauge.Projection.compressOperator_cfc_of_leakage_eq_zero` | lemma | proved; no admissions | evaluating a scalar spectral function commutes with invariant compression | finite Hermitian parent and exact orthonormal frame with zero leakage; includes a strict energy step; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `BG-PROJECTION-THM-029` | `ProjectKoios.BandGauge.Projection.forall_compressOperator_cfc_eq_iff_leakage_eq_zero` | theorem | proved; no admissions | compression commutes with every real spectral function iff the discarded action vanishes | exact finite Hermitian parent and orthonormal frame; the converse uses the square, not a single occupation law; axioms: `propext`, `Classical.choice`, `Quot.sound` |
