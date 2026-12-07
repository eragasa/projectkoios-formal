# `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.lean`

This page is the authoritative declaration manifest for the Lean source file `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/Definitions.lean`. It records public declarations physically owned by that file in source order; imported declarations are not repeated.

Proof status records kernel acceptance and named axiom reports only. Source adaptation, citation identity, numerical correspondence, scientific adequacy and publication acceptance are separate.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `SMV2001-WANNIER-DEF-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierState` | definition | implemented | normalized negative-phase Wannier transform | normalized three-torus; explicit Haar-probability coordinate adaptation; source: [SouzaMarzariVanderbilt2001, Eqn. (1)] |
| `SMV2001-GAUGE-DEF-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.scalarGaugeAction` | definition | implemented | single-band scalar gauge action | pointwise unitary complex scalar; no regularity inferred; source: [SouzaMarzariVanderbilt2001, Eqn. (2)] |
| `SMV2001-GAUGE-DEF-002` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.compositeGaugeAction` | definition | implemented | composite-band right unitary frame action | finite column frame and pointwise matrix unitary; source: [SouzaMarzariVanderbilt2001, Eqn. (3)] |
| `SMV2001-SPREAD-DEF-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierPositionMean` | definition | implemented | first position moment | explicit measure and Euclidean coordinate map; source: [SouzaMarzariVanderbilt2001, Eqn. (4)] |
| `SMV2001-SPREAD-DEF-002` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.wannierSquaredPositionMoment` | definition | implemented | squared-position moment | explicit measure and Euclidean coordinate map; source: [SouzaMarzariVanderbilt2001, Eqn. (4)] |
| `SMV2001-SPREAD-DEF-003` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.totalQuadraticSpread` | definition | implemented | finite sum of quadratic spreads | finite band family; integrability and normalization not built in; source: [SouzaMarzariVanderbilt2001, Eqn. (4)] |
| `SMV2001-OVERLAP-DEF-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborOverlap` | definition | implemented | source-oriented overlap at k and k+b | additive momentum and finite complex frame field; source: [SouzaMarzariVanderbilt2001, Eqn. (5)] |
| `SMV2001-SPREAD-DEF-004` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread` | definition | implemented | finite weighted gauge-invariant spread | finite mesh type; explicit displacement inventory, weights, and cardinality normalization; source use requires nonemptiness; source: [SouzaMarzariVanderbilt2001, Eqn. (7)] |
