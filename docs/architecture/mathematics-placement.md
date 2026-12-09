# Mathematics source placement inventory

Scope: `ProjectKoios/Mathematics/` on the layout migration candidate. Compare against the pinned Mathlib tree at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. A matching file is an appropriate subject counterpart, not a claim that the local results are already upstream. A local filename is retained where the work forms a distinct subject within an existing Mathlib directory.

| Subject path relative to `ProjectKoios/Mathematics/` | Appropriate files in the pinned Mathlib tree | Distinct local files and what they own |
|---|---|---|
| `Analysis/Distribution/` | `Sobolev.lean` (global first- and second-order Sobolev criteria and localization); `TemperedDistribution.lean` (weak Schwartz product rules) | `LocalSobolev.lean`: local representability, cutoff calculus and weak local regularity, including generic scalar-potential identities. These use mathematical weak-equation hypotheses, not an adopted physical carrier or a paper-specific state. |
| `Analysis/Distribution/SchwartzSpace/` | `CompactSupport.lean` (compactly supported Schwartz cutoffs); `Deriv.lean` (Schwartz derivatives of a real square) | — |
| `Analysis/FunctionalSpaces/` | `BesselPotentialSpace.lean` (actual function and derivative realizations and density); `SobolevInequality.lean` (critical Sobolev bounds) | `SobolevForm.lean`: form closure and extension to Sobolev tests, distinct from Bessel membership and Sobolev inequalities. |
| `Analysis/InnerProductSpace/` | `PiL2.lean` (orthonormal basis extension in finite Euclidean coordinates) | `KyFan.lean`: finite variational maximum for sums of leading eigenvalues, built on the spectral theorem. |
| `Analysis/Matrix/` | — | `KyFan.lean` (matrix compression maximum); `Orthonormalization.lean` (inverse-square-root Gram orthonormalization); `PolarDecomposition.lean` (thin matrix factors and their properties); `ProjectorDistance.lean` (frame spillage and projector equality); `SingularValues.lean` (finite matrix Gram and trace formulas using the inner-product-space singular-value API); `UnitaryProcrustes.lean` (complex right-unitary fitting). |
| `Analysis/Normed/Group/` | `Basic.lean` (general norm estimates) | — |
| `Analysis/SpecialFunctions/Pow/` | `Asymptotics.lean` (real-power bounds); `Integral.lean` (inverse-power integrability) | — |
| `MeasureTheory/Constructions/` | `Pi.lean` (almost-everywhere identities on product measures) | — |
| `MeasureTheory/Covering/` | `DensityTheorem.lean` (Haar density points and ball complements) | — |
| `MeasureTheory/Function/` | `L2Space.lean` (actual squared norm and mass estimates); `LpSeminorm/CompareExp.lean` (finite-measure Hölder bounds across exponents) | — |
| `MeasureTheory/Integral/` | `Bochner/Set.lean` (ball set-integral bounds and monotonicity) | `WeightedPairing.lean`: complex integral pairing controlled by weighted squared masses. |
| `MeasureTheory/Measure/Lebesgue/` | `EqHaar.lean` (Haar ball scaling in the critical measure factor) | — |

The inventory covers all 26 current modules: 16 have a matching Mathlib file and 10 have a distinct local filename under a Mathlib subject directory. Every module imports only Mathlib and local Mathematics modules and is used, directly or transitively, by a repository source outside Mathematics and the audit. Those consumers include the SpaceD Sobolev binding, Garrigue's scalar unique-continuation route, the Löwdin and SMV adaptations, BandGauge alignment and the DFT shared-eigenstate argument. The source-specific adaptations remain with those consumers.
