# `ProjectKoios/Numerics/Search/LipschitzRegionBounds.lean`

Each enclosure supplies its own Lipschitz domain, center error and covering radius. The proposed regional lower value must be no greater than the exact real formula.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `NUMERICS-REGION-LIP-DEF-001` | `ProjectKoios.Numerics.Search.LipschitzRegionBound` | structure | implemented | proof data for a center estimate, absolute error, containing radius and outward lower value | independent Lipschitz proof and exact-real enclosures; no evaluator, byte or floating-point binding |
| `NUMERICS-REGION-LIP-THM-001` | `ProjectKoios.Numerics.Search.LipschitzRegionBound.sound` | theorem | proved; no admissions | a certified outward formula bounds loss over the feasible part of the region | the center need only be in the Lipschitz domain; axioms: `propext`, `Classical.choice`, `Quot.sound` |
