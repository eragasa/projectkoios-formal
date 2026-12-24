# Library and proof-provenance source records

External proof provenance and source-neutral internal derivation records. These records identify inspected sources and limitations; they do not transfer ownership, theorem status, scientific validity, or publication authority.

<a id="aud-src-011"></a>

## `AUD-SRC-011` — Zeroth-Bessel integral proof provenance and local-port selection

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-011` |
| Status | `current` |
| Source class | Library or internal proof provenance |
| Authority | Inspected identity, bytes, locators, and stated limitations only |

Pinned Mathlib defines `Complex.besselJ` through `regularizedHGFun`, but its Bessel module does not
expose the required finite trigonometric integral representation or a Jacobi--Anger theorem. A
separate public Lean proof was inspected read-only and selected as the source for a minimal
attributed local port:

- repository: `https://github.com/naoki-cpp/LeanCondensedMatter`;
- merged pull request: `https://github.com/naoki-cpp/LeanCondensedMatter/pull/3802`;
- merge commit: `47d64b9d2e85522dbbef295bf0ce3d2a1d0afe87`;
- parent: `638810c74afd8154bcc96b7dcc9d97466ff395db`;
- tree: `20efdb151b64d0b18826de9beb4010d965f10b1a`;
- source path: `LeanCondensedMatter/Transport/Analysis/PolarFourier.lean`;
- source theorem: `QuantumTheory.Transport.polarFourierZerothAngularKernel_eq_besselJ`;
- source blob: `adb66f516780cbe8f63d82054ca7a3b7dbb096cc`;
- source-file SHA-256: `608fdf0281c7a25c3d132e669ac25ce18ce25f2b8300458e29a4d9e7146facac`;
- source size: 54,549 bytes;
- license: Apache License 2.0; and
- merge-commit author: `naok1`.

The exact external checkout at `/tmp/LeanCondensedMatter-bessel-audit` was clean and detached at the
merge commit. Its module built successfully with 3,603 jobs under the same Lean `4.35.0` and
Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. The external theorem's axiom report was
`[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit`, repository-owned axiom, or `sorryAx`
was found in the theorem file.

`ProjectKoios/BandGauge/SpecialFunctions/BesselJZeroIntegral.lean` adapts only the source-neutral
proof chain: full-angle cosine moments, dominated termwise integration of the exponential series,
identification of the even coefficients with Mathlib's regularized-hypergeometric definition, and
`∫₀²π exp(i z cos θ) dθ = 2π J₀(z)` for real `z`. The Project Koios module retains explicit
Apache-2.0 provenance in its source header. `LeanCondensedMatter` is not added as a dependency, and
no unrelated transport, condensed-matter, or project-specific API is copied.

`ProjectKoios/BandGauge/Fourier/Torus/NormalizedCircleBessel.lean` is a separately owned thin bridge. It
fixes the carrier to `UnitAddCircle`, its standard Haar probability measure, the period-one
coordinate `sin(2πx)`, positive phase `i b sin(2πx)`, and no extra `2π` in `b`. It proves the
normalized one-circle identity and exact finite-product powers, including source-neutral 2-D
`J₀(a)²` and 3-D `J₀(2a/3)³` scaling corollaries. These results do not identify KSD's notation or
runtime values with the exact carrier, coordinate, phase, amplitude, or measure; authenticate
quadrature or a finite mesh; establish finite-to-continuum convergence; or certify either analytic
comparator. The current checked runtime-certificate count remains zero.

<a id="aud-src-026"></a>

## `AUD-SRC-026` — Source-neutral integer lattice radius bridge

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-026` |
| Status | `internal` |
| Source class | Library or internal proof provenance |
| Authority | Inspected identity, bytes, locators, and stated limitations only |

`ProjectKoios/BandGauge/Fourier/Support/LatticeRadius.lean` is derived from the repository's
existing exact integer shell-index definitions rather than from new owner-repository bytes. The
square and simple-cubic realizations use ordinary Euclidean coordinates. The triangular realization
uses `(x + y/2, √3 y/2)`. The normalized FCC realization uses the four coordinates
`((x+y+z)/√2, x/√2, y/√2, z/√2)`. Expanding the Euclidean norm squares gives exactly the existing
square, triangular, simple-cubic, and normalized FCC indices.

The triangle inequalities are inherited from the Euclidean norm, and inversion invariance follows
from negating the additive realizations. These facts yield the elementwise `R_A + 2 R_U` bound for
`-u₁ + a + u₂` and the corresponding inclusion between complete set-valued radius shells. They do
not identify an infinite integer coordinate with a finite Fourier
character. Any concrete periodic application must separately specify the quotient map, centered
representatives, seam/Nyquist convention, and a wraparound-compatible quotient radius. No runtime
mesh, coefficient array, physical length, source-defined hopping range, applicability, or scientific
claim is introduced.

<a id="aud-src-037"></a>

## `AUD-SRC-037` — Sobolev/Laplacian compatibility and promotion-shaped localization

| Field | Value |
|---|---|
| Status | `internal`: independently written source-neutral derivation using adopted pinned APIs |
| Formal base | `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with pre-existing dirty work preserved |
| Toolchain | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Mathlib | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, detached tracked-clean checkout |
| Physlib/Alpha | `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, detached tracked-clean checkout; no owner-source mutation |
| Scope | eleven supporting lemmas, no definitions or new physical/scientific assumptions; global regularity and nonsmooth Schwartz localization only |

The Bessel identity `J²u = u − (2π)⁻² Δu` is derived from Mathlib's actual Fourier symbol
`−(2π)²‖ξ‖²`, not from an assumed elliptic-regularity theorem. It supplies the missing converse;
the forward implication uses existing `MemSobolev.laplacian` and `.mono`. Schwartz test duality
proves the directional/second/Laplacian product rules for an arbitrary tempered distribution.
Its input need not be a classically smooth function. Bounded Schwartz derivatives and the actual
L∞-by-L² product then establish global H² localization. The adopted Physlib Sobolev carrier and
underlying L² quotient are not replaced.

| Inspected pinned path | SHA-256 |
|---|---|
| Mathlib `Analysis/Distribution/Sobolev.lean` | `8957fd12e31999f259fa9f56509d0e3cb6286fd1a6a69220e61bb334dd920fb0` |
| Mathlib `Analysis/Distribution/TemperedDistribution.lean` | `3f02c639fb6e303f163463130a5d426730708d4a2a601fdcfa58bdde805bb59b` |
| Mathlib `Analysis/Distribution/FourierMultiplier.lean` | `257af15836084255cba940348dcb3f2052ded79d497ea1facb2f66174054893e` |
| Mathlib `Analysis/Distribution/SchwartzSpace/Basic.lean` | `74aa83d5af28c317ab0de66397e04b7d387c79073887992ee8f1c6a13c9909d4` |
| Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` |
| Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` |
| Alpha `Mathematics/Distribution/OfFun.lean` (overlap inspection) | `47516f14dd42b903041f22d9615a048fd6d26990d248caf812203ce48d05156b` |

Alpha's `Distribution.lineDerivCLM_ofFun` handles a smooth input function; it is not the new
arbitrary-distribution product rule and was not reimplemented. Physlib's ForMathlib distribution,
cutoff and temperate-growth utilities were also inspected for overlap. No external proof script
was translated or copied. Csirik/PF/GptLean remains inspection-only and is not imported or run.

The operator explicitly selected an upstream-shaped semantic space with promotion intent.
The two generic modules now live in `Mathematics/ForMathlib/Analysis/Distribution/`, target the
existing Mathlib distribution/Sobolev files and use namespace `ProjectKoios.TemperedDistribution`.
The real outside consumer is `QuantumMechanics/HilbertSpaces/SpaceD/SobolevLaplacian.lean`, targeting
Physlib's existing `SobolevSubmodule.lean` and semantic namespace
`ProjectKoios.QuantumMechanics.SpaceDHilbertSpace`. The first uncommitted `Analysis/Distribution`
paths were relocated before registration, with no retained forwarding modules and no proposition,
name or ID change. Established paths elsewhere were not migrated.

The pinned Physlib `AGENTS.md`, `AI-POLICY.md`, `docs/ReviewGuidelines.md`, `CONTRIBUTING.md` and
ForMathlib linter were read to assess this organization. Their import-boundary/real-consumer
requirements informed the local staging check. These read-only checks do not establish current
upstream portability or human contribution certification. Future ports must recheck then-current
rules/toolchains; human authors retain reference certification and reviewer communication.
No fork, dependency modification, contribution submission or upstream acceptance is implied.

The [Garrigue map](../api-maps/garrigue-2018-scalar-ucp.md#8-implemented-foundation-and-intended-promotion-spaces)
records the live boundary. No actual partial Laplacian, self-adjoint realization, source-defined
local H² equivalence, Caccioppoli/fractional Sobolev/Carleman estimate, UCP, or electronic HK
completion is claimed. No new external-literature identity or completed publication crosswalk
is minted by this source-neutral milestone.

<a id="aud-src-038"></a>

## `AUD-SRC-038` — Ordinary weak-local Sobolev and guarded Schrödinger localization

| Field | Value |
|---|---|
| Status | `internal`: independently written supporting analysis using the pinned adopted APIs |
| Formal base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, pre-existing dirty work preserved |
| Toolchain | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Dependencies | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; no dependency edit |
| Selected source context | corrected Garrigue arXiv:1804.07564v7, Theorem 1.1, pp. 2–3 and Proposition 2.1 / §2 Steps 1–2, pp. 5–6; source identity/rights limits remain [`AUD-SRC-036`](source-literature.md#aud-src-036) |
| Implemented scope | three predicates, nineteen generic supporting lemmas and two actual adopted-carrier bindings; no new carrier, scientific premise or UCP result |

The owning `Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean` docstring fixes the
conventions. Ordinary distributions use real compact tests even for complex outputs. Local L² is
compact-subset `MemLp`; weak H²-local means actual local L² representatives of the distribution
and every first and mixed second directional derivative. No totalized classical derivative is
used as a substitute for a weak derivative. This is a predicate on existing carriers.

Local Hölder proves the rough real-potential product genuinely locally integrable. Native test
transposition proves first/mixed-second product rules, orthonormal trace localization and local
H² cutoff stability. The guarded weak equation improves its potential product to local L² via
actual derivative witnesses and `ofFun_injective`. A real compact test embeds into complex
Schwartz space with its derivative explicitly identified; this transports L² tempered weak
derivatives and proves the global H²-to-weak-local direction. The converse compact-cutoff Bessel
characterization is not claimed. Existing Physlib L²/H² carriers supply a real outside consumer.

| Inspected pinned path | SHA-256 |
|---|---|
| Mathlib `Analysis/Distribution/Distribution.lean` | `26cb4fca0c5b4854719b3197612d8f241cddd37f534c530c754c42e43ebfb1f3` |
| Mathlib `Analysis/Distribution/TestFunction.lean` | `ffc8715a23e6547f3afb044f359e6a9c430f43294f43180ea5c9309496896472` |
| Mathlib `Analysis/Distribution/Sobolev.lean` | `8957fd12e31999f259fa9f56509d0e3cb6286fd1a6a69220e61bb334dd920fb0` |
| Mathlib `MeasureTheory/Function/LocallyIntegrable.lean` | `0c70e77ea47ff505c78510889d4049a49b05658c51275fecd244298773c5a35f` |
| Mathlib `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` |
| Alpha `Mathematics/Distribution/CompactSupport.lean` | `60b4c723a7ece96d83a794ce9211098abb35aad14dc42914a22c7789e0b0c17b` |
| Alpha `Mathematics/Distribution/OfFun.lean` | `47516f14dd42b903041f22d9615a048fd6d26990d248caf812203ce48d05156b` |
| Alpha `Mathematics/Distribution/SchwartzDensity.lean` | `4a2ce26f370bf715885437a2b72f0f566bc8e33a99920c57e8534ef0a646a362` |
| Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` |

The Alpha overlap check found `multiplyDistribution` on the whole space, smooth-input
`lineDerivCLM_ofFun` and real Schwartz test-density. We reuse the native Mathlib multiplication
transpose directly rather than add a second public multiplication operator, copy Alpha proofs,
or introduce an Alpha dependency into generic staging. The new rough weak-derivative identities
are not a reimplementation of the smooth-input result. Compact-test transport does not need a
new density theorem. No PF/GptLean source is reused or run.

Intended generic promotion: proposed Mathlib `Analysis/Distribution/LocalSobolev.lean`, namespaces
`MeasureTheory` and `Distribution`. Carrier promotion: existing Physlib
`QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`, namespace
`QuantumMechanics.SpaceDHilbertSpace`. No source namespace contains a Physlib maturity label.
The complete `ANALYSIS-LOCAL-LEM-017` companion proves the support chain with point-of-use source
citations; its corrected-Garrigue display label is noncanonical, not a References identity.

Remaining obligations are the converse local weak/Bessel equivalence, physical operator/form
regularity, scaled cutoff/local-energy/fractional/lifting/Carleman estimates, UCP/nonvanishing and
concrete electronic HK. No historical HK1964 statement, either existing HK interface, dependency,
owner repository, source asset or canonical reference is changed. Promotion intent is not an
external port, contribution, scientific-validation claim or publication authorization.

<a id="aud-src-039"></a>

## `AUD-SRC-039` — Garrigue weighted-finiteness analytic slice

| Field | Value |
|---|---|
| Status | `internal`: independently written generic estimate and source-facing analytic adaptation |
| Formal base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, pre-existing dirty source retained |
| Toolchain | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Dependencies | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source statement | corrected Garrigue arXiv:1804.07564v7, §2 Step 2 opening remark before Lemma 2.2, pp. 5–6; weighted-integrability-to-infinite-order direction and displayed converse mass comparison |
| Source identity boundary | [`AUD-SRC-036`](source-literature.md#aud-src-036), selected corrected PDF SHA-256 `c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`; no new work/version promotion |
| Scope | one source-specific integral-mass predicate, two source-facing supporting lemmas and one source-neutral estimate; not Lemma 2.2, Carleman or UCP |

The source's finite inverse-power integrals are represented by actual `IntegrableOn` premises,
not by finiteness of a totalized real integral. The source-specific state is Mathlib's actual
complex L² class, also underlying the Physlib carrier. All real nonnegative exponents and the
full radius range `0 < r ≤ 1` are retained. Choosing the source coefficient as the weighted
integral plus one supplies a strictly positive radius-independent coefficient. Infinite order
is an integral-mass predicate, not pointwise or neighborhood vanishing.

The independent generic estimate uses a normed Borel domain, any null-singleton measure and a
nonnegative density integrable together with its inverse-weighted version. It cancels powers
only off the center and then applies integral monotonicity/restriction. Null singletons are
essential: an explicit Dirac-at-center contract makes the comparison false if a totalized
inverse power is used at an atom. In the source specialization, a nontrivial finite-dimensional
real inner-product domain with Lebesgue volume discharges that condition. No zero-dimensional
extension of the source implication is claimed.

| Inspected pinned path | SHA-256 |
|---|---|
| Mathlib `MeasureTheory/Integral/Bochner/Set.lean` | `72c9da385a7e07c40cdf5fbca08bcee9c3710b726f026ff27a3afa9ee746caa6` |
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` |
| Mathlib `MeasureTheory/Measure/Haar/NormedSpace.lean` | `db277847935146bdefabc02fe488d37dd86e1ada785d8ec077959502b5428166` |
| Mathlib `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` |

The generic lemma lives in `Mathematics/ForMathlib/MeasureTheory/Integral/WeightedBallMass.lean`,
namespace `ProjectKoios.MeasureTheory`, targeting Mathlib
`MeasureTheory/Integral/Bochner/Set.lean`. Its genuine outside consumer is the source-facing
`Analysis/UniqueContinuation/Garrigue.lean`, namespace
`ProjectKoios.Analysis.UniqueContinuation.Garrigue`. That paper-specific analytic leaf remains
Project Koios-owned rather than exporting source/audit identity as a generic upstream API.
It contains proved mathematics, not only a roadmap, imports or a conditional HK comparison.

The corrected-source fragment was inspected read-only with its existing source account. Private
source TeX was not executed or copied into tracked source; no PDF/transcript, PF/GptLean source,
new owner asset, canonical reference or publication crosswalk was added. The companion's `.bib`
contains explicitly noncanonical display metadata and point-of-use citations. Module docstrings
own exact scope, conventions and current status; the supplementary map only indexes them.

The opposite weighted-finiteness implication, Lemma 2.2 derivative propagation, corrected
Carleman equation (8) and its extension, absorption, propagation, UCP/nonvanishing and electronic
HK remain unproved. The Carleman estimate is a source import from sequel [8, Corollary 1.2];
that sequel proof has not been independently inspected by this slice. No Carleman/UCP package
is introduced to stand in for those obligations, and HK1964 and both HK interfaces are unchanged.

<a id="aud-src-040"></a>

## `AUD-SRC-040` — Garrigue opening weighted-finiteness equivalence

| Field | Value |
|---|---|
| Status | `internal`: independently written Tonelli/inverse-moment derivation and source-facing converse |
| Formal base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, pre-existing dirty work preserved |
| Toolchain | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Dependencies | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source statement | corrected Garrigue arXiv:1804.07564v7, §2 Step 2 opening radius-integration remark before Lemma 2.2, pp. 5–6; reverse weighted-finiteness implication and full opening equivalence |
| Existing source authority | [`AUD-SRC-036`](source-literature.md#aud-src-036); selected PDF and draft/reference acceptance boundaries unchanged |
| Scope | two generic measure/density lemmas and two source-facing supporting lemmas; no new definition, carrier or scientific input assumption |

The source integrates its ball-mass estimate over radii. The formal proof follows this Tonelli/
layer-cake method using reciprocal radius t = 1/r and the pinned positive-power layer-cake theorem.
For positive order k, the source decay order k+1 bounds the inverse-norm superlevel tail by
C t^(-(k+1)), so multiplying by the layer-cake kernel t^(k-1) gives C t⁻² on t > 1.
On 0 < t ≤ 1, finite total mass bounds the kernel by μ(univ) t^(k-1), which is integrable since
k > 0. The source's intermediate radius identity is displayed and attributed in the companion,
but is not claimed as a separately formalized change-of-variables equality.

For an actual integrable nonnegative density on the unit ball, the adopted `withDensity` measure
is proved finite. Its ball masses and inverse moment are transported through the actual a.e.
measurability and nonnegative-integral identities. Only then is weighted Bochner integrability
concluded. No finiteness inference is made from a totalized real integral. The order-zero source
case is independently supplied by the actual complex L² class. Every real nonnegative order is
retained, rather than replacing the source quantifier with integer exponents.

| Inspected pinned path | SHA-256 |
|---|---|
| Mathlib `MeasureTheory/Integral/Layercake.lean` | `acb7f5ad6b1e4d8ce2261725178bacb25180e83170664e63d189bd048e72e7c3` |
| Mathlib `Analysis/SpecialFunctions/Pow/Integral.lean` | `fb203502404e3470a608185a3c9173621a6527c0f9e1cefa340b8ba00eb22750` |
| Mathlib `Analysis/SpecialFunctions/ImproperIntegrals.lean` | `d0dcbd1fb1c3047330cd0f49ac14b478bd10b5314acf7e7180e20f78e6de709c` |
| Mathlib `MeasureTheory/Measure/WithDensity.lean` | `0cea76fff649ebbd85075ef8556f9bdf8a0245241336dfcab845ccfdad49a7c0` |

The new Mathlib-only staging module is
`Mathematics/ForMathlib/MeasureTheory/Integral/InverseMoments.lean`, namespace
`ProjectKoios.MeasureTheory`, targeting Mathlib `Analysis/SpecialFunctions/Pow/Integral.lean`.
The genuine outside consumer remains `Analysis/UniqueContinuation/Garrigue.lean`. The generic
inverse-moment direction needs no null-singleton premise; its positive superlevel sets omit the
totalized center. The source reverse alone also needs no positive-dimension premise. The full
opening equivalence preserves the existing nontrivial-domain requirement for the other direction;
no atomic or zero-dimensional equivalence is inferred.

`GARRIGUE2018-UCP-LEM-003/004` complete only this opening observation, preserving the old predicate,
IDs, propositions and proofs. The new equivalence companion gives complete proofs; the earlier
implication companion changes only its remaining-work appendix and retains its original proof.
Both reuse the existing noncanonical source-display bibliography. Private source fragments and
source-reading notes are unchanged; no source TeX is executed or copied, no canonical reference
or publication crosswalk is promoted, and no PF/GptLean source is reused or run.

Lemma 2.2 derivative flatness, local weak/Bessel converse, physical domain regularity,
local-energy/fractional/lifting estimates, corrected Carleman and its extension, absorption,
propagation, UCP/nonvanishing and electronic HK remain unproved. No assumed analytic package,
namespace-root change, dependency edit, owner mutation/contact or external submission occurs.

<a id="aud-src-041"></a>
## `AUD-SRC-041` — First-order approximation and guarded potential-form preparation

| Field | Value |
|---|---|
| Status | `internal`: independently proved first-order prerequisites; the authorized weak-testing/local-energy target remains incomplete |
| Formal base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; pre-existing dirty work preserved |
| Toolchain | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Dependencies | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source locator | corrected Garrigue arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i) and proof, pp. 5–6 |
| Source identity | existing `AUD-SRC-036`; selected corrected PDF SHA-256 `c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`; transcript remains `agent-proofread-draft`, human acceptance pending |
| Source method retained | prepare uniform cutoffs, extend the potential form to nonsmooth cutoff inputs, justify weak testing, then absorb with a < 1; no replacement by an assumed Caccioppoli/UCP package |
| Completed scope | actual global H¹ characterization and smooth approximation, first-derivative L² convergence, fixed-cutoff support control, quantitative cutoff construction, nonnegative form closure and weighted-difference convergence |

### Statement and source deltas

The full target remains a weak H¹-local solution of −Δψ + Vψ = 0 with local L¹ potential,
|V|1_B1 ≤ a(−Δ)+c in the form sense, a < 1 and c > 0. The desired radius-uniform local-energy
estimate and gradient-flatness conclusion are **not** premises or results of this slice.
No H² regularity is added to simplify Lemma 2.2(i). The global H¹ inputs used by the proved
preparatory lemmas are explicit; their realization from ordinary compact-local weak-H¹ after
cutoff is not yet proved. The source's kinetic form is the actual orthonormal sum of first-derivative
L² norms, not a J¹ norm with an undisclosed Fourier rescaling.

The preparatory potential is explicitly complex and enters only through its norm. The printed
source display does not explicitly identify a coefficient scalar field; this norm-only preparation
is independently proved, not a claim to have generalized the full source theorem. Real coefficients
are included by their ordinary complex embedding. The closure argument needs no sign/smallness
restrictions on its real coefficients: each supplied quadratic bound dominates an actually
nonnegative integral. Source smallness is reserved for later absorption.

### Actual proof ingredients

- The first-order converse uses L² first derivatives to put the weak Laplacian in H⁻¹. The previously
  proved J² = I − (2π)⁻²Δ identity then gives H¹. No second L² derivatives are assumed.
- The Schwartz-to-Bessel map transports through J^s, the native L² isometry and J^(-s). Its
  distribution image is proved to be the original Schwartz input. Surjectivity of the Schwartz
  Bessel multiplier and native compact-support Schwartz density give actual Bessel-norm density.
  Native `toLp` is never identified with the original function at order one.
- Actual original-function and first-derivative L² realizations are unique through the native
  injective distribution embedding. Their graphs, and the H¹ Schwartz multiplier graph, are
  closed via continuous maps into tempered distributions. The native Banach closed-graph theorem
  supplies continuity. Thus one smooth sequence controls the function and every fixed first
  direction in L²; multiplying it by a fixed cutoff confines all supports without losing convergence.
- A fixed bump with radii 1 and 3/2, not 1 and 2, gives topological support strictly inside B(a,2r).
  Existing derivative bounds and exact dilation/translation identities give a single positive
  constant for derivative orders j ≤ 2, for every r > 0. The unit-ball source binding includes r = 1/2.
- The generic nonnegative form extension uses an a.e.-convergent subsequence of the proved L²
  approximation, explicitly identifies the smooth/L² representatives, and applies guarded Fatou
  before concluding actual Bochner integrability. Applying the same bound to H¹ differences and
  squeezing proves weighted squared-difference convergence.
- In the source binding local L¹ of V gives actual integrability of |V||f|² on the outer compact
  closed unit ball, then on B1, before any compact-test real integral inequality is used. Indicator
  transport applies the generic weight w = 1_B1 |V| without a totalized-integral shortcut.

| Inspected pinned Mathlib path | SHA-256 |
|---|---|
| `Analysis/FunctionalSpaces/BesselPotentialSpace.lean` | `133d48858269ffe86ef5aa43901071e263177a3f04fa46e8e39254fbe90dcb98` |
| `Analysis/Distribution/SchwartzSpace/CompactSupport.lean` | `da20ec04c88296d572e12ec8eccd8341ec0965b6b1af5a61162045842fe83fea` |
| `Analysis/Distribution/Sobolev.lean` | `8957fd12e31999f259fa9f56509d0e3cb6286fd1a6a69220e61bb334dd920fb0` |
| `Analysis/Normed/Operator/Banach.lean` | `0dad8ec2e7d50f0df7bf9efeabbcd5dde02ca7fb55ae36c0eaa0169d9894a7ab` |
| `Analysis/Calculus/BumpFunction/Basic.lean` | `fe42443a0c9cbffb75ec66c8c8b5cb42f43b0fdec8a5ced6a164132fb786551c` |
| `Analysis/Calculus/ContDiff/Basic.lean` | `6c1e6d50db7f012e273974895646e11bb258db7b709878f899635e8e94e31d46` |
| `Analysis/Calculus/ContDiff/Operations.lean` | `5f7ddddf74f7f532c15a98590fcb1f065cd96e55eb7c64b8bfa49242c6eb4412` |
| `MeasureTheory/Function/ConvergenceInMeasure.lean` | `9d8db1062b13e3a2c60d2bb06c2d8b37410ff9d5cec7f2dba9cffb09e9a0ebb6` |
| `MeasureTheory/Integral/Lebesgue/Add.lean` | `9a176d5a7dbbfc501d5c30fd5a4853d243540d5ec9ab761f5e4b19bd729c70e4` |
| `MeasureTheory/Function/LocallyIntegrable.lean` | `0c70e77ea47ff505c78510889d4049a49b05658c51275fecd244298773c5a35f` |

### Ownership, reuse and limits

`SobolevFirstOrder.lean` targets Mathlib `Analysis/Distribution/Sobolev.lean`;
`FunctionalSpaces/BesselPotentialSpace.lean` targets the existing Mathlib Bessel file;
`Distribution/SchwartzSpace/ScaledCutoff.lean` targets native `SchwartzSpace/CompactSupport.lean`;
`FunctionalSpaces/SobolevForm.lean` targets a proposed Mathlib subject file. Namespaces remain
semantic beneath ProjectKoios. All four import Mathlib or same-staging foundations only and have
actual outside consumers: the adopted SpaceD approximation binding and the Garrigue cutoff/form
preparation. No new wavefunction/distribution/Sobolev carrier or global partial Laplacian is added.

The bounded pinned-library search found native Mathlib compact-support Schwartz density,
qualitative Physlib cutoffs and Alpha's classical hydrogen Green/weighted Klein–Gordon identities,
but no ready-made source-compatible weak-H¹ Caccioppoli theorem. The latter observation is a bounded
search result, not a nonexistence proof. Alpha candidates were source-inspected, not newly compiled
or imported. No Alpha proof is copied or physics dependency introduced in generic staging.

Ordinary compact-local weak-H¹ transport, complex potential pairing identification/convergence,
admissible η² conjugate ψ testing, weak product/Green identities, cutoff Laplacian-trace conversion,
Caccioppoli, gradient flatness, Lemma 2.2(ii), corrected Carleman, UCP and concrete electronic HK
remain open. The three new complete companions distinguish these obligations from the checked
precursors; earlier companions, old declaration/proof tokens and HK interfaces are retained.
Source owners, draft transcripts, canonical reference status, pins and Git state are not promoted.
No owner mutation/contact, PF/GptLean reuse, dependency edit, submission or publication occurs.

<a id="aud-src-042"></a>
## `AUD-SRC-042` — Weak-local first-derivative cutoff bridge

| Field | Value |
|---|---|
| Status | `internal`: independently proved local-to-cutoff first-order Sobolev realization; not the full admissible-test or local-energy result |
| Base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus checked precursor Lean tree `431628670dc5d5086153fde7c9aa0a3466191809dcd217a5282399e61f1897af`; prior dirty work preserved |
| Toolchain and pins | Lean 4.36.0 / Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source motivation | corrected Garrigue arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i) and proof, pp. 5–6; same selected source and draft-acceptance boundaries as `AUD-SRC-036/041` |
| Generic input | actual function compact-locally L² on an open set, locally L² representatives of every first ordinary weak directional derivative, and a real smooth cutoff with compact topological support inside the set |
| Generic conclusion | actual global L² class equal a.e. to the cutoff product, with native tempered image in global Bessel H¹ |
| Excluded premises | global L² or H² of the original function, classical differentiability, a physical operator domain, a potential, Schrödinger equation, Carleman/UCP package or assumed energy estimate |

### Proof and exact analytic guards

`ANALYSIS-LOCAL-LEM-020` applies the native bounded-multiplier L² product on the compact cutoff
support with restricted volume, then transports through a measurable indicator. The cutoff
vanishes outside that support, so the indicator product is the desired product everywhere.
Global integrability or measurability of the original function outside the open set is not needed.

`ANALYSIS-LOCAL-LEM-022` multiplies an arbitrary global compact real test by the cutoff, making a
valid local test. The cutoff function product, cutoff derivative-witness product and derivative-
of-cutoff function product are proved global L² before any Bochner integral is split. The local
weak equation tested on φg gives −(A+B)=C, hence −A=C+B, exactly the global weak product rule.
The first-derivative cutoff support is a closed subset of the compact original support.

`ANALYSIS-LOCAL-LEM-021` reflects ordinary global derivative equality of two actual L² classes
into tempered equality. Ordinary distributions use real compact tests; tempered ones use complex
Schwartz tests. The proof explicitly identifies the derivative of the complex embedding of each
real compact test, decomposes compact complex tests into real and imaginary parts, then uses
native compact-support density in the full Schwartz topology and continuity. It does not assume
a missing ordinary-to-tempered injection or infer equality from merely L²-dense tests.

`ANALYSIS-LOCAL-LEM-023` chooses actual L² classes for the cutoff function and its first weak
basis derivatives, uses guarded a.e. `ofFun` transport, applies that reflection, and invokes
`ANALYSIS-SOBOLEV-LEM-007`. The latter uses the Fourier-normalized J² identity and H⁻¹ weak
Laplacian, not H² of the input. The result includes zero dimension and proves only the needed
direction, not a full equivalence of local regularity definitions. Equality of the constructed
state with the product is a.e., not a representative-wise assertion.

The actual outside consumer `GARRIGUE2018-UCP-LEM-008` combines this result with the previously
proved uniform source cutoffs. It deliberately keeps the existing global L² state carrier: that
carrier supplies local L² of the state, while local first derivatives on B1 are explicit weak
representability assumptions. The same radius-independent constant and strict supports are
retained, including r = 1/2. The generic bridge itself has no global L² premise on its original
function. No weak equation or potential is needed for this cutoff-regularity preparation.

### Source attribution and ownership

This is supporting formalization of established analysis, not a new mathematical claim or a
separately printed theorem attributed to Garrigue. The source gives its own cutoff/energy proof
of Lemma 2.2 without separately citing this regularity realization. Figueiredo–Gossez remains
credited for the distinct preceding positive-measure step; the corrected Carleman remains from
the distinct sequel. The source account and canonical bibliography are unchanged.

The four generic lemmas extend the existing Mathlib-only `Analysis/Distribution/LocalSobolev.lean`
staging module, targeting the proposed Mathlib file of that subject, in `MeasureTheory` and
`Distribution` namespaces. Only Mathlib and same-staging imports are used. The source-facing
assembly remains in Garrigue; no new module, carrier, global partial Laplacian or Alpha dependency
is added. The Bessel approximation module changes only a scope comment acknowledging this bridge.
The complete new companion is `ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex`; the earlier source
preparation companion updates only its remaining-work appendix, retaining mathematical proofs.

| Inspected pinned Mathlib path | SHA-256 |
|---|---|
| `Analysis/Distribution/Distribution.lean` | `26cb4fca0c5b4854719b3197612d8f241cddd37f534c530c754c42e43ebfb1f3` |
| `Analysis/Distribution/TestFunction.lean` | `ffc8715a23e6547f3afb044f359e6a9c430f43294f43180ea5c9309496896472` |
| `Analysis/Distribution/SchwartzSpace/CompactSupport.lean` | `da20ec04c88296d572e12ec8eccd8341ec0965b6b1af5a61162045842fe83fea` |
| `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` |
| `MeasureTheory/Function/LpSeminorm/Indicator.lean` | `896f578365f6990562c618725d6a476770e21cd33c0d3d3d9c12578c1514417c` |
| `Topology/Separation/Hausdorff.lean` | `b9155404d7d4267719a52918803ca9cf088212104ed30d5bc1f560060afda9f9` |

Complex potential pairing, η² conjugate ψ admissible testing and weak energy identities,
Laplacian-trace cutoff conversion, Caccioppoli, gradient flatness, corrected Carleman, UCP and
concrete electronic HK remain open. No endpoint estimate is assumed to bypass them. Historical
HK1964, both HK interfaces, all older declaration/proof tokens, dependency/source-owner identities,
source-reading notes and draft/reference acceptance boundaries are preserved. No Git promotion,
external port/submission/publication, PF/GptLean reuse or owner mutation/contact is authorized or done.

<a id="aud-src-043"></a>
## `AUD-SRC-043` — Actual complex potential pairing and its H¹ limit

| Field | Value |
|---|---|
| Status | `internal`: classical weighted Hölder analysis supporting weak testing, not a completed weak equation or local-energy estimate |
| Base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus checked predecessor Lean tree `a5cc0b651e9a4d021ce10ced39b61c7b1a39bf29faae6d62826b7942abd9c654`; 753-file dirty-state baseline preserved outside intentional edits |
| Toolchain/pins | Lean 4.36.0 / Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source motivation | corrected Garrigue arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i) and proof, pp. 5–6; source/version/agent-proofread-draft acceptance boundaries from `AUD-SRC-036/041` remain unchanged |
| Generic inputs | arbitrary measure space; complex a.e. strongly measurable V,u,v; actual weighted squared-mass integrability; convergence additionally uses actual weighted differences with mass tending to zero |
| Generic conclusions | actual complex pairing integrability, weighted Cauchy–Schwarz; fixed-first-slot pairing convergence, with every sequence pairing proved integrable |
| Source binding | existing native global Bessel H¹ and original-function L² realization, same local-L¹ potential and compact-test form bound on B1; weighted hypotheses derived from proved form closure/mass convergence |

### Exact proof and representative boundaries

`ANALYSIS-PAIRING-LEM-001` constructs real L² factors sqrt(|V|)|u| and sqrt(|V|)|v| using
actual integrable squares. Native L² multiplication proves their product integrable, and its
pointwise equality with |V u conjugate(v)| gives actual complex integrability. The norm-integral
inequality and native Hölder 2,2 then give the product of square roots of weighted masses.
There is no finite-measure, non-atomicity, nonzero-mass, global unweighted-L², spatial or PDE
hypothesis. Complex V remains in the pairing; only the estimate uses its norm.

`ANALYSIS-PAIRING-LEM-002` applies that bound to target and difference pairings. Their sum proves
integrability of each sequence pairing before Bochner integral subtraction. Exact conjugation
in the second slot gives the difference identity. Continuous square root at zero and squeezing
prove convergence. A.e. sequence convergence is not assumed, and a totalized integral does not
replace an actual integrability premise.

`GARRIGUE2018-UCP-LEM-009/010` are actual outside consumers. Existing source form closure gives
both weighted masses, and existing weighted-difference convergence gives the vanishing mass.
The latter uses the L² class P(v_n-v); complex linearity of P and native `Lp.coeFn_sub` identify
it a.e. under restricted volume with the difference P(v_n)(x)-Pv(x). Actual integrability and
integral values transport through this identity. P realizes the original function; native
Bessel toLp represents J¹u and is not substituted. No a < 1 or c > 0 is needed before absorption.

### Placement, attribution and remaining obligations

The new Mathlib-only staging file `MeasureTheory/Integral/WeightedPairing.lean` targets the
proposed Mathlib file of that subject, namespace `MeasureTheory`; local namespace
`ProjectKoios.MeasureTheory` mirrors semantic mathematics, not Physlib/PhyslibAlpha ownership.
No new carrier, operator or abstract form package is introduced. The source application stays
in Garrigue. Promotion intent is not upstream acceptance, port readiness or authority to submit.
The complete companion `ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex` proves all four
supporting statements; the earlier source-preparation companion changes only its scope appendix.

These statements formalize established analysis. They are not separately printed source lemmas,
novel mathematics, an algorithm/rate, or a generalization of Garrigue's entire source theorem
to complex coefficients. Attribution remains step-specific: no separate external citation is
printed for Lemma 2.2's prerequisite; Figueiredo–Gossez concerns Step 1, and the sequel supplies
the corrected Carleman in Step 3. No source account, canonical bibliography or draft acceptance
is changed.

| Inspected pinned Mathlib path | SHA-256 |
|---|---|
| `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` |
| `MeasureTheory/Function/L1Space/Integrable.lean` | `a40186aeebde0ea0a6aa95feadddee7b896b2c1d642546cffe7271897ed99d39` |
| `MeasureTheory/Function/LpSpace/Basic.lean` | `fa893bbca0d4862acb4ca5ab4cdc20a5cf5cc601b2921c1563aa4c806dd894bf` |
| `MeasureTheory/Integral/Bochner/Basic.lean` | `15aee311854e096b8dd0b78085be6211131762abec9c8e4a9c7bee55747a2c12` |
| `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` |
| `Basic/Real/ConjExponents.lean` | `71c71d7ca88631ce88405ee3bc640eb7872d67e759505cd3a1f29eba5f77baec` |

Identification with an uncut weak-local solution on common test supports, complex weak equation
extension, η² conjugate ψ admissibility, weak Green/energy identities, cutoff Laplacian bounds,
Caccioppoli and gradient flatness remain unproved. Carleman, UCP/nonvanishing and electronic HK
are further work. No H² strengthening or assumed endpoint bypasses them. Historical HK1964,
both HK interfaces, earlier mathematical proof tokens, source-owner/pin identities and unrelated
dirty work are preserved. No staging/commit/push, port/contact/submission/publication, owner
mutation, PF/GptLean reuse, canonical promotion or scientific validation is performed.

<a id="aud-src-044"></a>
## `AUD-SRC-044` — Mathlib-shaped generic helper path alignment

| Field | Value |
|---|---|
| Status | `internal`: bounded subject-placement review and source-path migration only; no new mathematical claim |
| Base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus checked predecessor Lean tree `7f1b08739e8d77534185194a20eeb4cf4454cec94b26008ec92d0de8eef30b6c`; 755-file dirty-state baseline |
| Toolchain/pins | Lean 4.36.0 / Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Owner/source inspected | local pinned Mathlib checkout, detached at that immutable revision, tracked-clean; exact subject files and hashes below; no dependency modification or external port |
| Scope | align three local generic source files with their selected existing Mathlib homes; update active imports/path references, preserve semantic namespaces and earlier receipts |

### Exact path map and placement evidence

All paths in the destination column are below `ProjectKoios/Mathematics/ForMathlib/`.

| Retired local path | Current mirrored destination | Intended Mathlib namespace |
|---|---|---|
| `ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/WeightedBallMass.lean` | `MeasureTheory/Integral/Bochner/Set.lean` | `MeasureTheory` |
| `ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/InverseMoments.lean` | `Analysis/SpecialFunctions/Pow/Integral.lean` | `MeasureTheory` |
| `ProjectKoios/MeasureTheory/SeparatedCoordinates.lean` | `MeasureTheory/Constructions/Pi.lean` | `MeasureTheory` |

The first two destinations were already stated in the owning module overviews. The ball comparison
uses the set-integral monotonicity and restriction APIs owned by native `Bochner/Set.lean`.
The inverse-moment converse uses the power layer-cake integral owned by native `Pow/Integral.lean`.
Their local source files move byte-for-byte. Their `ProjectKoios.MeasureTheory` declaration
namespaces remain unchanged even though the inverse-moment subject directory is under Analysis.

The older separated-coordinate module received a bounded placement review before moving.
Pinned `MeasureTheory/Constructions/Pi.lean` owns finite indexed product measures, `Measure.pi_univ`
(line 295), `Measure.ae_eq_pi` (line 430), and `measurePreserving_piFinSuccAbove` (line 809), the
exact constructions and a.e. transport APIs used by its three supporting lemmas. The source-neutral
finite-product rigidity fits that subject, not a physics/DFT source file. Its overview now records
the intended Mathlib file/namespace and genuine outside consumer in the a.e. HK foundation;
all mathematical declaration/proof tokens remain unchanged. This review selects a local candidate
home; it does not establish upstream readiness, absence of an adequate alternative theorem or
maintainer acceptance.

The destination files contain only our existing additions. No native Mathlib file is copied,
no new carrier or broad catch-all layer is created, and no forwarding module is left at a retired
path. `WeightedPairing.lean` already matches its proposed Mathlib home and remains byte-identical.
This bounded alignment does not mass-migrate the rest of the repository's earlier staging APIs.

| Inspected pinned Mathlib path | SHA-256 |
|---|---|
| `MeasureTheory/Integral/Bochner/Set.lean` | `72c9da385a7e07c40cdf5fbca08bcee9c3710b726f026ff27a3afa9ee746caa6` |
| `Analysis/SpecialFunctions/Pow/Integral.lean` | `fb203502404e3470a608185a3c9173621a6527c0f9e1cefa340b8ba00eb22750` |
| `MeasureTheory/Constructions/Pi.lean` | `2977aead3629b6a925c89a186f429e0a84de9f7f2ec3fb9ecfd23ac2601c7cfc` |

### Preservation and current versus historical references

There are no new declarations, declaration renamings, ID/kind changes, proposition changes or
proof changes. Current source imports, layout/inventory/API references and three companion path
strings use the new homes. The companions retain all mathematical statements and proof exposition.
Historical `AUD-SRC-034/039/040` and `AUD-VAL-119/132/135` receipts retain old paths and byte hashes
at their recorded source trees; they are not silently rewritten as though the new paths existed
then. The present record is the migration crosswalk, not a replacement for that evidence.

The complete bounded affected set includes the three relocated modules, Garrigue, the a.e. HK
foundation, both historical HK1964 leaves and Audit. The historical strict argument, both HK
interfaces, prior supporting propositions and all unresolved analytic obligations are preserved.
No namespace root, package configuration, dependency or source-reading account changes. Reused
ignored build caches may still contain retired `.olean` files; this record claims retirement of
active source/import paths, not that an old cache makes every historical import unresolvable.

No Git promotion, dependency cleanup/rematerialization, new worktree, source-owner mutation,
contact, external port/submission/publication, source/reference acceptance, scientific-validation
claim or PF/GptLean reuse is performed. Validation is recorded separately in `AUD-VAL-147`–`149`.

<a id="aud-src-045"></a>
## `AUD-SRC-045` — Admissible cutoff testing in the first-order weak formulation

| Field | Value |
|---|---|
| Status | `internal`: eight supporting analytic lemmas; the source cutoff test is proved in the explicitly stated first-order complex weak formulation, not a completed energy/UCP/HK theorem |
| Base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus checked predecessor Lean tree `fc3622594b7402378a63b95821624318050448e7cc87e2cda437c12b50a8e72c`; 755-file dirty-state baseline |
| Toolchain/pins | Lean 4.36.0 / Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; unchanged |
| Source/version | Louis Garrigue, corrected arXiv:1804.07564v7, §2 Step 2 Lemma 2.2(i) and cutoff/integration-by-parts proof, pp. 5–6; retained work key `Garrigue2018`, not a new 2019 work |
| Source authority limits | same selected v7 and agent-proofread-draft acceptance boundaries as `AUD-SRC-036/041`; no new source bytes, transcript acceptance, reference identity or scientific-validation claim |
| Starting regularity | actual ψ and ordinary first weak basis derivative representatives G_i are compact-locally L² on B1; no global L²/H¹, H², classical differentiability or physical operator-domain premise on the original function |
| Starting equation | complex compact smooth tests f supported in B1 satisfy the first-order residual Σ∫G_i conjugate(D_i f) + ∫Vψ conjugate(f) = 0; this is not a supplied H¹-testing endpoint |
| Potential assumptions | local L¹ of complex V and the same compact-test norm-potential quadratic bound; a < 1 and c > 0 are not needed before later absorption |
| Source conclusion in this slice | actual global H¹ test t with P t = η²ψ a.e., exact first weak derivative formula, genuine integrability of each original-coefficient term and zero first-order residual |

### Proved analytic dependencies and actual consumers

`ANALYSIS-DENSITY-LEM-013/014` identify actual L² products and weak derivatives after Schwartz
multiplication. Native L∞×L² products have the same tempered images as the transposed products;
injectivity gives equality of classes, and native a.e. product/addition identities give function
formulas. The rough H¹ input is never differentiated classically, and Bessel toLp = J¹u is not
mistaken for the original-function realization P.

`ANALYSIS-FORM-LEM-004` derives actual potential-pairing integrability and continuity in the H¹
test argument from proved form closure and weighted-difference convergence. Sequential continuity
implies continuity because the adopted H¹ carrier is metrizable. `LEM-005` adds arbitrary finite
actual L² coefficient fields: native L² inner products supply genuine kinetic integrability and
continuity. The residual is complex-valued with conjugated test slot; it is not falsely bundled
as complex-linear in that slot. Its coefficient fields are not automatically the gradient of its
fixed H¹ input; that source interpretation must be supplied where needed.

`ANALYSIS-FORM-LEM-006` composes the continuous residual with a fixed compact Schwartz multiplier.
The previously proved Schwartz density in the native Bessel norm, followed by native
`Continuous.ext_on`, extends zero from compact smooth equations to every cutoff H¹ test. The
multiplied Schwartz inputs have all supports inside the supplied set. Integrability, continuity
and density are proved, not assumed as an analytic endpoint package. The Bessel embedding/density
API is local staging built on native Mathlib ingredients, not claimed already upstream.

`ANALYSIS-CUTOFF-LEM-002` selects a smaller positive radius around a compact subset of an open
ball, then a native bump with an intermediate outer radius. Its closed-ball topological support
lies strictly in the original open ball, and it is one near the compact set. This auxiliary
qualitative cutoff is not a replacement for the previously proved radius-uniform source cutoffs.

`ANALYSIS-LOCAL-LEM-024` uses only ordinary first weak basis witnesses to construct an actual
cutoff H¹ element together with its a.e. function and weak derivative identities. The existing
compact L² products, guarded local-to-global test identity, ordinary-to-tempered reflection and
first-order characterization apply, with no H² strengthening. Native L² injectivity identifies
the actual function and derivative realizations; zero dimension is included.

The real source-facing consumer `GARRIGUE2018-UCP-LEM-011` chooses χ = 1 near K = tsupport η,
constructs χψ and ηψ as actual H¹ elements, and χG_i as global L² coefficients. It does not
assert χG_i is the full gradient of χψ globally or that χψ solves a global homogeneous equation.
For W = indicator(B1) V, local L¹ proves the actual compact-test integrability guards for the
same quadratic bound. On common test supports the localized residual is the original weak
residual. Continuity and density extend it to t = η(ηψ). Actual a.e. product identities give
P t = η²ψ and D_i t = η²G_i + 2η(D_iη)ψ. Outside K the test and its derivative realizations vanish
a.e.; inside K χ = 1. These identities transport both actual integrability and integral values
back to the original local coefficients. Existing source cutoffs satisfy the support premise,
including r = 1/2, without changing their uniform constants.

### Weak-equation convention and source fidelity

This is source-faithful corrected-paper development in progress, not a strict/nondegenerate
variant of Garrigue's modern HK argument. The H¹-local assumption is realized explicitly by
ordinary first weak basis representatives. The equation is deliberately stated in the standard
first-order complex compact-test convention. No equivalence to an alternate second-order ordinary
real-test Schrödinger equation is asserted here; its guards/complexification remain a separate
compatibility obligation before claiming automatic interchange of those encodings. The starting
equation on smooth tests is not the desired admissibility identity, and no energy estimate or
nonvanishing/UCP endpoint is assumed.

Garrigue gives the Lemma 2.2 cutoff calculation without separately citing this analytic prerequisite.
The constructions here are supporting formalizations of established mathematics, not separately
printed source statements, novelty/priority evidence, an algorithm/rate, or a generalization of the
whole source theorem to complex coefficients. Figueiredo–Gossez remains the Step 1 attribution;
the corrected Carleman belongs to the distinct sequel in Step 3 and remains unproved. Author's
v7 corrections are retained; other printed discrepancies are not silently repaired.

Generic additions extend the existing Mathlib-shaped Bessel, SobolevForm, LocalSobolev and
Schwartz cutoff staging subjects, with their recorded intended Mathlib file/namespace homes.
Only Mathlib and same-staging imports are added, and Garrigue is the actual outside consumer.
No new carrier, H¹₀ space, form framework, global partial operator, Alpha import or forwarding
facade is introduced. Source-specific assembly remains in Garrigue, not the generic HK core.

| Inspected pinned Mathlib path | SHA-256 |
|---|---|
| `Analysis/Distribution/TemperedDistribution.lean` | `3f02c639fb6e303f163463130a5d426730708d4a2a601fdcfa58bdde805bb59b` |
| `Analysis/Distribution/SchwartzSpace/Basic.lean` | `74aa83d5af28c317ab0de66397e04b7d387c79073887992ee8f1c6a13c9909d4` |
| `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` |
| `MeasureTheory/Function/Holder.lean` | `a6b0654923e8f6b84b5da20c6ddd5cd8f8831b232577230dbe7a4458e85d318a` |
| `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` |
| `Topology/Sequences.lean` | `fc1aac3a45c86b94a2e603371d6f41fb5203ec0896f888d43a9c0041b468478e` |
| `Topology/MetricSpace/ProperSpace/Lemmas.lean` | `4e390dcaaf3cf59da7ae3bff963ba119c35d154bbbbb37ebaa47abf33b8ea737` |
| `Analysis/Calculus/BumpFunction/Basic.lean` | `fe42443a0c9cbffb75ec66c8c8b5cb42f43b0fdec8a5ced6a164132fb786551c` |

### Exposition and remaining claims

The new complete companion `GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex` gives eight
literal lemma/proof derivations, including the exact conjugation, support, integrability and
representative steps. The source-preparation and complex-pairing companions update scope
appendices only, preserving their mathematical statements/proofs. Bounded validation/rendering
is recorded separately in `AUD-VAL-150`–`152`.

Real-energy expansion, any needed cutoff Laplacian trace, absorption, Caccioppoli and gradient
flatness remain unproved. Lemma 2.2(ii), corrected Carleman, UCP/nonvanishing and the concrete
continuum HK application remain further work. Historical HK1964 keeps the original strict,
nondegenerate source argument and existing IDs; both pointwise and a.e. reusable interfaces and
the dependency separation are preserved. No historical HK result is relabelled as Garrigue.

No Git staging/commit/push, root/package/dependency change, new worktree, .lake cleanup, owner
mutation/contact, external port/submission/publication, canonical/source acceptance, scientific
validation claim or PF/GptLean reuse is performed.

<a id="aud-src-048"></a>
## `AUD-SRC-048` — Exact weak real energy and Garrigue's local gradient-energy estimate

| Field | Value |
|---|---|
| Status | `internal`: six supporting lemmas; exact weak real energy and a radius-uniform local gradient-energy bound, not derivative flatness, Proposition 2.1 or UCP |
| Source | Louis Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), proof p. 6; DOI `10.1007/s11040-018-9287-z`; unchanged selected version and draft-transcript limits |
| Comparison | de Figueiredo–Gossez (1992), Lemma 1, equation (8), pp. 343–344, inspected original under `AUD-SRC-047`; its infinitesimal potential-form bound is not substituted for Garrigue's fixed a < 1 proof |
| Naming | Garrigue's local gradient-energy estimate, conventionally a Caccioppoli estimate; Caccioppoli's original historical proof has not been inspected or imported |
| Base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; original 756-file energy baseline followed by a 757-file resumption baseline containing four partially integrated support lemmas and the new derivative module |
| Toolchain | Lean 4.36.0, `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117`; immutable dependency identity unchanged |
| Mathematics | finite-dimensional real inner-product domain, canonical Lebesgue volume, finite orthonormal basis; complex ψ and first ordinary weak basis representatives compact-locally L² on B1; zero dimension included |
| Equation | supplied first-order complex compact-smooth equation Σ∫Gᵢ conjugate(Dᵢf) + ∫Vψ conjugate(f) = 0 for support inside B1; no assumed H¹-testing or energy endpoint |
| Potential | ambient local L¹ complex V and the same compact-smooth norm-potential form bound; complex coefficients allowed only for these supporting steps, not asserted for the whole source theorem |
| Exact energy | all individual terms genuinely integrable; no sign conditions on a,c |
| Uniform bound | a < 1,c > 0, actual `IntegrableOn (fun x => ‖ψ x‖ ^ 2) B1 volume`, one C > 0 before every 0 < r ≤ 1/2; no added a ≥ 0 |

### All-three-library inspection and exact fit

Mathlib remains at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and PhyslibAlpha share
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The dependency checkouts were inspected read-only,
with tracked clean/detached identity; ignored/untracked dependency bytes are not exhaustively
certified. Fresh bounded searches cover all three library trees. A bounded unsuccessful search
is not an absence theorem or a complete UCP library census.

| Library and inspected file | SHA-256 | Candidate and fit |
|---|---|---|
| Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` | native `integral_bilinear_lineDerivOp_right_eq_neg_left`, `laplacian_eq_sum`, `laplacian_apply`, `iteratedLineDerivOp_eq_iteratedFDeriv`; reused, not assumed to handle rough inputs directly |
| Mathlib `Analysis/FunctionalSpaces/BesselPotentialSpace.lean` | `133d48858269ffe86ef5aa43901071e263177a3f04fa46e8e39254fbe90dcb98` | adopted H¹ carrier; original-function realization/density are the already proved staging extensions, not native toLp = original function |
| Mathlib `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` | `L2.inner_def`, `L2.integrable_inner`; actual integrability and representative-safe pairing |
| Mathlib `Analysis/InnerProductSpace/Basic.lean` | `e775fe26f95425ce3f8a995b2d935ec9e484cccfb76f796522f1d9d8e0e37884` | `norm_add_sq`, `norm_sq_eq_re_inner` and inner continuity; exact L² norm algebra avoids unguarded integral expansions |
| Mathlib `Analysis/Calculus/FDeriv/Mul.lean` | `c99495d625f4710f9c96a084fe35c96e5dbb251ceed0da63fecd88e0b0439ea5` | `fderiv_fun_mul`; differentiates only the real smooth cutoff |
| Mathlib `Analysis/InnerProductSpace/Laplacian.lean` | `c83593ca303b3b40c8a286d00e342573b85bf276fec9f39b871bfcd68a89ff91` | native ordinary Laplacian and basis trace convention; no Fourier normalization change |
| Physlib `Physlib/QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | `mem_sobolevSubmodule_iff` and existing adopted global carrier; compatible with the retained outside binding, not a rough-local Green/Caccioppoli endpoint |
| PhyslibAlpha `PhyslibAlpha/QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | `integral_ofReal_mul_sum_deriv_deriv` needs classical C² and polynomial bounds; unsuitable for original weak-local H¹ ψ |
| PhyslibAlpha `PhyslibAlpha/ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | `EnergyFields` carries classical hyperbolic derivative/evolution data; different PDE and regularity, not a substitute |

### Six lemmas and the proved dependency route

`ANALYSIS-SCHWARTZ-LEM-001/002` extend the Mathlib-shaped
`Analysis/Distribution/SchwartzSpace/Deriv.lean` subject in the semantic `ProjectKoios.SchwartzMap`
namespace. Native smooth multiplication and the basis trace prove
Δ(η²) = 2Σᵢ((Dᵢη)² + ηDᵢ²η). Explicit integrability of each weighted derivative term then proves
actual integrability and the integral expansion of ½Δ(η²)‖ψ‖². No differentiation or global
measurability of the rough uncut function is inferred. This is a new staging file, not a copied
upstream module or a forwarding facade; Garrigue is its real outside consumer.

`ANALYSIS-DENSITY-LEM-015` passes native real-bilinear Schwartz integration by parts to two
actual H¹ inputs through the already proved simultaneous function/derivative L² approximation.
It proves Re⟪Pu,Dv⟫ + Re⟪Du,Pv⟫ = 0, including complete complex Hilbert codomains, without
compact support or H² of the inputs. It extends the existing Bessel subject rather than adding
a competing weak-function or form framework.

`ANALYSIS-LOCAL-LEM-025` realizes ηψ and (Dᵢη)ψ as actual global H¹ elements using only local
ordinary first weak basis representatives. Every local square and cross pairing is genuinely
integrable by actual compact-product L² and Hölder. Green gives 2Cᵢ + Jᵢ + Lᵢ = 0; native L²
norm-square algebra gives ‖Dᵢv‖² = Aᵢ + 2Cᵢ + Jᵢ. Here Aᵢ = ∫‖ηGᵢ‖²,
Jᵢ = ∫‖(Dᵢη)ψ‖², Lᵢ = ∫ηDᵢ²η‖ψ‖², and Cᵢ is the real cross inner pairing.

`GARRIGUE2018-UCP-LEM-012` consumes the already proved admissible η²ψ test, with exact first
weak gradient and every original-coefficient term integrable. Its real kinetic term is
Aᵢ + 2Cᵢ = Aᵢ − Jᵢ − Lᵢ, hence A + Re Q = J + L = ∫½Δ(η²)‖ψ‖². The cutoff kinetic norm is
A − L. Actual potential-form closure on v, together with −Re Q ≤ ∫B1‖V‖‖ηψ‖², gives
(1−a)A ≤ J + (1−a)L + c‖Pv‖² without any signs on a,c. No H¹-testing, energy identity, residual
continuity or approximation package is assumed as an endpoint.

`GARRIGUE2018-UCP-LEM-013` sets α = 1−a > 0 and n = card I. From the proved uniform cutoff
constant K > 0 it chooses C = (nK² + αnK + c + 1)/α before r. With M = ∫B₂ᵣ‖ψ‖²,
J ≤ nK²r⁻²M, L ≤ nKr⁻²M and ‖Pv‖² ≤ M. Actual B1 mass integrability supplies M < ∞ even at
r = 1/2; compact-local L² on open B1 alone does not. Since 1 ≤ r⁻² and η = 1 on the inner ball,
absorption yields actual integrability of each inner gradient term and Σᵢ∫Bᵣ‖Gᵢ‖² ≤ Cr⁻²M.
The fixed outer cutoff scale 3/2 < 2 retains strict support at the endpoint. Empty basis and
arbitrary, possibly nonmeasurable original function values outside B1 remain allowed.

### Exposition, authority and remaining gates

The new complete companion
[`GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex`](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex)
contains six textbook-style lemma/proof derivations, explicit integrability and norm algebra,
the literal square-Laplacian identity, point-of-use bibliography-backed source citations and
the radius/zero-dimension bookkeeping. Earlier preparation, admissible-test and pairing
companions update scope appendices only; their mathematical statements and proofs are preserved.
Local bibliography display metadata is not canonical References identity or rights acceptance.

Derivative infinite-order decay, the density-point/Sobolev/dyadic proof of Proposition 2.1,
Lemma 2.2(ii), alternate second-order ordinary real-test encoding compatibility, the corrected
Carleman chain and propagation/UCP/nonvanishing remain separate. Neither de Figueiredo–Gossez's
weighted eigenvalue-monotonicity results nor a bounded-potential book UCP endpoint is substituted.
The historical strict HK1964 proof, original IDs/propositions/proofs, and both generic HK
interfaces are unchanged; the a.e. shared-state route remains the primary continuum binding.

Affected-target compilation, named reports, controls, pin and preservation checks are recorded
separately in `AUD-VAL-155`–`157`; targeted compilation is not a repository-wide build. No Git
staging/commit/push, dependency/root change, new worktree, .lake cleanup, owner mutation/contact,
external submission/publication, canonical/source acceptance, scientific-validation claim or
PF/GptLean reuse is authorized or performed by this slice.

<a id="aud-src-049"></a>
## `AUD-SRC-049` — First-derivative infinite-order mass decay

Status: `internal`. Source class: corrected-source consequence using the proved local energy
estimate and pinned real-power algebra. Authority: Formal owns the kernel proof and exposition;
this record does not accept source identity/transcripts/rights, scientific validity or publication.
The operator's existing bounded proof recommendation authorization covers this continuation.

Direct source: corrected Garrigue arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), statement
pp. 5–6 and final implication of its proof p. 6. The inspected source displays an arbitrary
input order k and output order k−2. The formalization fixes desired real output order q ≥ 0
and chooses input order q+2. The selected v7 asset retains SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`; its existing page-6
image was reread. The agent-proofread transcript remains a draft pending human acceptance.
No new extraction/transcription, asset acquisition or source-owner mutation occurs.

### Native-library search and scalar fit

Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and Alpha remain
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Fresh bounded searches inspect all three trees
before the new ingredient. Unsuccessful keyword searches are not proof of mathematical absence.

| Library and inspected file | SHA-256 | Candidate and fit |
|---|---|---|
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` | `Real.mul_rpow`, `Real.rpow_add`, `Real.rpow_two`, `Real.rpow_pos_of_pos`; exact positive-radius real-order multiplication, exponent shift and coefficient positivity, directly reused |
| Physlib `Physlib/QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | `mem_sobolevSubmodule_iff` and adopted carrier remain compatible; not a local gradient-decay endpoint or reason to impose global membership on ψ |
| PhyslibAlpha `PhyslibAlpha/QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | classical C²/polynomially bounded Green candidate, not this rough-local infinite-order consequence; not substituted |
| PhyslibAlpha `PhyslibAlpha/ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | classical hyperbolic `EnergyFields`, a different PDE; not an endpoint for the selected weak stationary equation |

### Exact statement and source delta

The single new supporting lemma is `GARRIGUE2018-UCP-LEM-014`,
`ProjectKoios.Analysis.UniqueContinuation.Garrigue.exists_gradient_mass_decay_of_weak_eq`.
It retains the explicit first-order complex compact-smooth equation, ordinary local first weak
basis representatives, compact-test norm-potential form bound, a < 1,c > 0 and actual B1 mass
integrability. The additional original infinite-order mass hypothesis is written directly for
ordinary local ψ, for every real s ≥ 0 and 0 < t ≤ 1. It is not an assumed gradient-flatness
or energy package. No new predicate, global-L²/H¹/H² original-function premise, a ≥ 0,
classical derivative or nontrivial-dimension assumption is introduced.

The proved uniform Caccioppoli estimate supplies K > 0 before q and r. Choose original mass
coefficient B(q+2) and Cq = K B(q+2) 2^(q+2) > 0. For 0 < r ≤ 1/2, the input estimate applies
to 0 < 2r ≤ 1; native real-power algebra gives
Σᵢ∫Bᵣ‖Gᵢ‖² ≤ K r⁻² M(2r) ≤ K r⁻² B(q+2)(2r)^(q+2) = Cq r^q.
Actual integrability of each inner gradient term is returned, not inferred from totalized-integral
inequalities. The half-unit neighborhood is sufficient for the local infinite-order conclusion;
no claim of original gradient integrability on all B1 is made. The established L²-class
`HasInfiniteOrderZero` definition, native carriers and earlier propositions are unchanged.
Complex V remains limited to the norm-controlled supporting steps, not a generalization of
all source theorems.

All extra scalar identities are native Mathlib, so no new generic wrapper or staging subject is
needed. Only source-specific assembly is added to Garrigue. The
[complete companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-014-gradient-infinite-order-decay.tex)
provides the full real-order proof, constant/radius ordering, actual integrability and local
interpretation. Earlier companion mathematics is preserved; four scope appendices are updated.
Affected compilation, named reports, boundary controls, pins, links, preservation and bounded
renders are recorded separately in `AUD-VAL-158`–`160`, not a repository-wide build.

This closes the first-derivative mass-decay implication of Lemma 2.2(i) for the explicit weak
formulation, not alternate second-order ordinary real-test encoding compatibility, Proposition
2.1, Lemma 2.2(ii), Carleman, propagation, UCP/nonvanishing or physical HK. Historical strict
HK1964 and both reusable HK interfaces retain their statements/proofs and independence.
No Git promotion, dependency/root change, cleanup, worktree creation, owner mutation/contact,
external submission/publication, canonical acceptance, scientific-validation claim or PF/GptLean
reuse is performed.

<a id="aud-src-050"></a>
## `AUD-SRC-050` — Critical Sobolev on actual H¹ local cutoffs

Status: `internal`. Source class: native-library analysis and a source-facing prerequisite.
Authority: Formal owns the checked statements, proofs and exposition, not canonical literature,
source/transcript/rights acceptance, scientific validation or publication. The operator authorized
this next bounded prerequisite for Proposition 2.1, not an assumed Sobolev or UCP endpoint.

Source role: corrected Garrigue arXiv:1804.07564v7, §2 Step 1, Proposition 2.1, p. 5 adapts
de Figueiredo–Gossez Proposition 3. Its original proof pp. 344–345 uses a density point,
scaled Sobolev/energy comparison and finite dyadic iteration. The inspected Sobolev calculation
there has N ≥ 3. The present critical p = 2 ingredient explicitly requires n > 2; it is not
advertised as all dimensions of Garrigue's printed proposition. Native GNS and its proved rough
closure are analytic prerequisites, not a separately printed Garrigue theorem or an alternative
UCP proof. The earlier arbitrary-small-ε potential bound is not substituted for Garrigue's fixed
a < 1 energy absorption. No new extraction/transcription pipeline or canonical promotion occurs.

### All-three-library candidates and exact fit

Mathlib stays at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and Alpha stay at
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Fresh bounded searches and declaration reads cover
all three trees before this ingredient. Checkouts are read-only, detached and tracked-clean;
ignored/untracked dependency bytes are not exhaustively certified. Unsuccessful searches do not
prove absence of other implementations.

| Library and inspected file | SHA-256 | Candidate and fit |
|---|---|---|
| Mathlib `Analysis/FunctionalSpaces/SobolevInequality.lean` | `1139f3ecd68d3ba519ade51c1f95156270421c2e9e064c6abbd76623eadbcc56` | `eLpNorm_le_eLpNorm_fderiv_of_eq_inner`, `eLpNormLESNormFDerivOfEqInnerConst`; exact native smooth compact GNS with real inner-product codomain, p = 2 and critical q, not a rough-local endpoint |
| Mathlib `Analysis/InnerProductSpace/PiL2.lean` | `6a94e8f22b235bd6cd978b9ccbdfa5c232c253cb079955410434a8cf527637b4` | `OrthonormalBasis.sum_repr'`, `sum_sq_norm_inner_right`; actual basis reconstruction and Parseval, reused for smooth operator-norm control |
| Mathlib `Analysis/Real/Sqrt.lean` | `1f19e1d6722b2f51c2cd676d0b28ede856c7915ac815b597cef4b3919040c204` | `Real.sum_mul_le_sqrt_mul_sqrt`, root monotonicity/continuity; no sign or denominator guard suppressed |
| Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` | `fderivCLM`, `fderivCLM_apply`, `lineDerivOp_apply_eq_fderiv`; ordinary smooth derivatives and actual Schwartz integrability, not classical derivatives of rough u |
| Mathlib `MeasureTheory/Function/LpSeminorm/LpNorm.lean` | `43f807ebd24dff1ff1fccc4fe485593ae1d26e31d003c78aa29f3f5b25771e9b` | finite real lpNorm formulas and nonnegativity; extended seminorms are checked finite before real conversion |
| Mathlib `MeasureTheory/Function/L1Space/Integrable.lean` | `a40186aeebde0ea0a6aa95feadddee7b896b2c1d642546cffe7271897ed99d39` | `MemLp.integrable_norm_rpow`, `integrable_norm_rpow_iff`; actual power integrability then Lq membership, not totalized-integral finiteness |
| Mathlib `MeasureTheory/Function/ConvergenceInMeasure.lean` | `9d8db1062b13e3a2c60d2bb06c2d8b37410ff9d5cec7f2dba9cffb09e9a0ebb6` | `tendstoInMeasure_of_tendsto_Lp`, `exists_seq_tendsto_ae`; one actual a.e. subsequence with representative transport, not whole-sequence a.e. convergence |
| Mathlib `Analysis/SpecialFunctions/Pow/Continuity.lean` | `3f70949b83210d5fcac5bef1a70ead8658a2f172ee2ca74c45b33ab3dd99e19b` | `Real.continuous_rpow_const`, `Tendsto.rpow_const`; positive finite critical q makes the power limit continuous including zero |
| Mathlib `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` | actual L² inner-product integral and quotient representatives; no Bessel J¹/original-function identification |
| Physlib `Physlib/QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | compatible adopted Sobolev carrier and `mem_sobolevSubmodule_iff`, not the required rough critical embedding or a reason to impose global membership on original ψ |
| PhyslibAlpha `PhyslibAlpha/QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | classical C²/polybounded Green identity; not the selected weak-local Sobolev prerequisite |
| PhyslibAlpha `PhyslibAlpha/ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | pointwise classical hyperbolic `EnergyFields`; different PDE/data, not a rough stationary embedding endpoint |

### Four supporting lemmas and exact proof boundary

The three generic additions target Mathlib's existing
`Analysis/FunctionalSpaces/SobolevInequality.lean` subject in `ProjectKoios.MeasureTheory` and
`ProjectKoios.BesselPotentialSpace`. They import only Mathlib/same staging; Garrigue is an actual
outside consumer. No private top-level proof lemmas are left outside the declaration manifest:
operator-norm and integral subclaims are local proof steps of the first audited supporting lemma.
There is no new weak-function, Sobolev, Lp or physical carrier, broad root or forwarding facade.

- `ANALYSIS-GNS-LEM-001`: native reconstruction and finite Cauchy–Schwarz/Parseval give
  ‖T‖² ≤ Σᵢ‖Tbᵢ‖². Apply to the ordinary smooth fderiv and integrate actual Schwartz squared
  norms to obtain lpNorm₂(df) ≤ sqrt(Σᵢ‖Dᵢf‖₂²). This comparison alone includes zero dimension;
  compact support and codomain completeness are not required.
- `ANALYSIS-GNS-LEM-002`: for n > 2 and q > 0 with 1/q = 1/2−1/n, native smooth compact GNS
  applies to the complex inner-product codomain viewed as real. Finiteness is checked before converting
  extended norms to real values. With native S ≥ 0 and C = S+1 > 0, the actual power integral
  is bounded by (C sqrt(Σᵢ‖Dᵢf‖₂²))^q. No rough-input embedding is assumed.
- `ANALYSIS-GNS-LEM-003`: the already proved simultaneous H¹/function/derivative approximation,
  actual a.e. subsequence, countable representative equality and guarded Fatou establish genuine
  q-power integrability of Pu before deriving actual Lq membership. C precedes every H¹ input.
  Native Bessel toLp = J¹u is not substituted for the original-function realization Pu. No
  compact support, classical derivative or H² of that input is required.
- `GARRIGUE2018-UCP-LEM-015`: ordinary local ψ/Gᵢ and any real compact cutoff inside B1 give
  an actual H¹ state v with Pv = ηψ a.e. The previously proved local Green identities imply
  Σᵢ‖Dᵢv‖₂² = A−L ≥ 0, with A = Σ∫‖ηGᵢ‖² and L = Σ∫ηDᵢ²η‖ψ‖², all terms actually
  integrable. The new H¹ inequality transports actual Lq and power integrability and yields
  ∫|ηψ|^q ≤ (C sqrt(A−L))^q. C precedes the cutoff. No potential/PDE, original global
  L²/H¹/H², original boundary trace, or global measurability of original outside values is assumed.

The [complete four-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex)
provides the actual operator-norm comparison, guarded norm/integral conversion, subsequence/Fatou
closure and local kinetic correction. Dossier-local display bibliography is not canonical reference
identity. Affected compilation, axioms, controls, pins, preservation and bounded renders are
`AUD-VAL-161`–`163`; targeted compilation is not a repository-wide build.

Still required: quantitative cutoff kinetic control by doubled-ball mass, zero-set Hölder,
a fixed density point, translated weak domains/forms and dyadic iteration. Lower dimensions are
not covered by this critical ingredient. Alternate second-order equation encoding, Lemma 2.2(ii),
corrected Carleman/Hardy/source obligations, propagation/UCP/nonvanishing and physical HK remain
separate. Historical strict HK1964 and both reusable HK interfaces are unchanged. Kernel proof
and bounded self-review are not independent expert/human/scientific acceptance or publication.
No staging/commit/push, dependency/root change, cleanup, new worktree, owner mutation/contact,
external submission, canonical promotion or PF/GptLean reuse is performed.

<a id="aud-src-051"></a>
## `AUD-SRC-051` — Uniform cutoff kinetic control and critical a.e. zero-set Hölder

The operator authorized the preceding recommendation. This tranche closes the kinetic and
zero-set Hölder prerequisites left open at `AUD-SRC-050`, not the density-point/iteration endpoint.
It adds four supporting `LEM` declarations and no definitions, principal theorem or assumed
embedding/energy endpoint. Original historical declarations/proofs, fixed a < 1,c > 0, actual
B1 mass and weak-local regularity are preserved. Source tree, toolchain/manifest identity,
commands, controls, preservation and rendering are separately `AUD-VAL-164`–`166`.

### Source route, versions and inspection limits

The selected source remains Garrigue, arXiv:1804.07564v7, SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.
Existing page images 5 and 6 were reread; the private selected PDF hash was replayed, without
new extraction/transcription or owner mutation. Proposition 2.1, §2 Step 1 p. 5, refers to de
Figueiredo–Gossez Proposition 3 for positive-measure-to-infinite-order reduction. Its comparison
proof p. 344 (existing PDF page 7 image reread) uses a fixed density point, Hölder, scaled
Sobolev/gradient control and relative complement measure; iteration continues p. 345. The
original comparison is real N ≥ 3. Only its selected mechanism is used here, not unrelated
spectral statements or an assertion that all printed dimensions have been covered.

The direct energy input is Garrigue's local gradient-energy estimate (a Caccioppoli estimate),
Lemma 2.2(i), proof p. 6, using the already proved exact identities in `AUD-SRC-048`. The fixed
a < 1 is not replaced by the comparison paper's arbitrarily-small form coefficient. No original
Caccioppoli proof has been newly inspected, and historical acquisition is not a blocker.
Human transcript/reference acceptance and canonical identity/rights remain separate. No
Carleman/sequel estimate or alternative UCP route is smuggled into this tranche.

### Fresh pinned Mathlib, Physlib and PhyslibAlpha fit

Mathlib is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and its Alpha tree are
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The workspace
`/private/tmp/projectkoios-cutoff-kinetic-holder.u5l70ct5/` retains bounded search output,
exact candidate reads/hashes, scratch history and final production evidence. No dependency
checkout is modified. Unsuccessful bounded searches are not absence theorems.

| Pinned candidate file | SHA-256 | Fit and limitation |
| --- | --- | --- |
| Mathlib `MeasureTheory/Function/LpSeminorm/CompareExp.lean` | `ac975d9f7ded8e2003e175500b4bcf91ae5dcabfb9401749c6605bcce3c2f9bf` | native `eLpNorm_le_eLpNorm_mul_rpow_measure_univ`, `MemLp.mono_exponent` and finite-measure Hölder; requires actual Lq/restriction data, not a rough PDE endpoint |
| Mathlib `MeasureTheory/Function/LpSeminorm/LpNorm.lean` | `43f807ebd24dff1ff1fccc4fe485593ae1d26e31d003c78aa29f3f5b25771e9b` | real seminorm and actual integral formulas; finiteness guards are not discarded |
| Mathlib `MeasureTheory/Integral/Bochner/Set.lean` | `72c9da385a7e07c40cdf5fbca08bcee9c3710b726f026ff27a3afa9ee746caa6` | integrable-set decomposition `integral_inter_add_sdiff`, integral congruence and support reduction; a totalized integral is not evidence of integrability |
| Mathlib `MeasureTheory/Function/L1Space/Integrable.lean` | `a40186aeebde0ea0a6aa95feadddee7b896b2c1d642546cffe7271897ed99d39` | actual `MemLp.integrable_norm_pow`; square integrability precedes algebra |
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` | nonnegative real powers, guarded cancellation/root monotonicity; no division by zero kinetic norm or null measure |
| Mathlib `Analysis/SpecialFunctions/Pow/NNReal.lean` | `97460d19d443da6c056e9644b995aa53a500c3406536e95821840fddc864357a` | extended measure powers, `rpow_lt_top_of_nonneg`, real conversion; finite factors proved before converting |
| Mathlib `MeasureTheory/Measure/Haar/NormedSpace.lean` | `db277847935146bdefabc02fe488d37dd86e1ada785d8ec077959502b5428166` | finite-dimensional Lebesgue/local-finiteness context; ball volume is bounded by compact closed-ball measure; no density-point endpoint used |
| Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean` | `7bb0cafb07ef24901a1a09b81367beb493a2ec4009a093598c5d00a2903c3f7a` | ordinary directional/iterated derivative comparison and derivative-support containment for the smooth cutoff, not classical regularity of ψ |
| Physlib `Physlib/QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | adopted carrier compatibility; no supplied rough stationary critical zero-set estimate |
| PhyslibAlpha `PhyslibAlpha/QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | classical C²/polybounded input; not a substitute for the proved weak H¹ energy identity |
| PhyslibAlpha `PhyslibAlpha/ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | classical hyperbolic `EnergyFields`; different PDE and regularity, not this cutoff kinetic endpoint |
| PhyslibAlpha `PhyslibAlpha/ProbabilisticTheory/HilbertSpace/Unbounded/Existence/GaussianKernelGrowth.lean` | `4dd8a98c258a8c27e3f5a9c1fc551355a4dbedd88ea4e92021f2014435106b93` | native exponent-two Hölder for actual Gaussian/Hermite integrals; supports native reuse, not rough finite-set critical zero-set assembly |

The new generic helper mirrors native
`MeasureTheory/Function/LpSeminorm/CompareExp.lean`, importing only Mathlib in semantic
`ProjectKoios.MeasureTheory`, with a genuine outside Garrigue consumer. The source assembly
remains in Garrigue. The proved actual-H¹ Sobolev result from `AUD-SRC-050` is reused as a theorem,
not an assumed approximation/embedding package. No new carrier, facade or broad root is introduced.

### Exact mathematical and Lean delta

- `GARRIGUE2018-UCP-LEM-016`: for the same actual energy-produced v,
  T(v) = A−L and αA ≤ J+αL+c‖Pv‖² give **αT(v) ≤ J+c‖Pv‖²**, α = 1−a > 0.
  No lower/absolute L bound, L ≥ 0 or a ≥ 0 is needed. With cutoff derivative B > 0,
  m = card I and C_K = (mB²+c+1)/α > 0 before the radius, actual support majorants give
  ‖Pv‖² ≤ M(2r) and T(v) ≤ C_K r⁻² M(2r). The real compact cutoff retains [0,1], equality
  on the inner closed ball, and strict B₂ᵣ/B1 support, including r = 1/2. Zero dimension is
  included; original global L²/H¹/H², classical derivatives or original zero trace are not added.
- `ANALYSIS-HOLDER-LEM-001`: actual global Lq on arbitrary μ, finite q ≥ 2 and finite μ(s)
  give actual square integrability on s, then ∫s‖f‖² ≤ μ(s)^(1−2/q) lpNorm_q(f)².
  Native comparison on the finite restricted measure and ambient restriction monotonicity are
  combined while extended factors remain finite. Ambient μ may be infinite, s need not have
  positive measure, and q = 2/null sets retain 0^0 = 1. The finite guard prevents top.toReal = 0
  from masquerading as a finite-measure estimate.
- `ANALYSIS-HOLDER-LEM-002`: measurable Z and a.e. vanishing remove s∩Z using actual integrable
  decomposition. The same bound uses μ(s minus Z), finite by monotonicity. No pointwise-zero
  representative or finite μ(Z) is required.
- `GARRIGUE2018-UCP-LEM-017`: for n > 2 and positive finite critical q, derive q > 2 and
  1−2/q = 2/n. Apply generic actual-H¹ Sobolev **to the same v from the energy construction**;
  genuine q-power integrability gives lpNorm_q(Pv)² ≤ S²T(v). Transport a.e. zero membership
  and η = 1 on the inner ball, then use finite-set Hölder. With C = S²C_K > 0 **before Z/r**,
  M(r) ≤ C vol(Bᵣ minus Z)^(2/n) r⁻² M(2r), and inner mass integrability is returned.
  Radii are exactly r and 2r. The actual B1 mass guard remains; no original global measurability
  or boundary trace is introduced. Complex V is allowed only for this norm-controlled support,
  not asserted for the whole source UCP theorem.

The [complete four-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex)
contains all cancellation, integrability, finite conversion, zero-set transport, exponent and
same-witness arguments. Earlier companions are unchanged except the preceding critical-Sobolev
scope appendix, whose mathematical body is preserved. Display bibliography is noncanonical.

Still required: ball-volume scaling, a fixed density-point selection, translated weak
forms/domains, order-dependent thresholds/radii and finite dyadic iteration. Lower-dimensional
cases, alternate equation encoding, Lemma 2.2(ii), corrected Carleman/sequel/Hardy obligations,
propagation/UCP/nonvanishing and concrete electronic HK remain separate. Historical strict
HK1964 and both reusable HK interfaces remain unchanged. Kernel checking and bounded self-review
are not independent expert/human/scientific acceptance or publication authority. No Git
promotion, dependency/root change, cleanup, worktree creation, owner mutation/contact, external
submission, canonical promotion or PF/GptLean reuse is performed.

<a id="aud-src-052"></a>
## `AUD-SRC-052` — Haar normalization, a fixed density point and origin mass contraction

The operator requested the next prerequisites after `AUD-SRC-051`. This tranche proves five
supporting lemmas, with no new definition, principal theorem, assumed density/decay package or
source claim of full Proposition 2.1. The actual selected-point weak-PDE/form transport and
finite dyadic iteration remain open. Source/API fit and formal/kernel/agent/human/scientific
acceptance remain distinct; affected evidence is `AUD-VAL-167`–`169`.

### Exact source route and scope

Selected source: corrected Garrigue arXiv:1804.07564v7, §2 Step 1 Proposition 2.1 p. 5,
SHA-256 `c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.
Its cited mechanism is de Figueiredo–Gossez Proposition 3 proof p. 344: select one fixed density
point, make relative complement volume small, obtain (10), then finite iteration pp. 344–345.
That comparison is real N ≥ 3. The critical PDE assembly here is n > 2; generic Haar volume
requires n > 0, while generic fixed-point/threshold density includes zero dimension. No claim
of all dimensions of the printed proposition is made. Existing source images/extraction are
reused, with selected pages reread and PDF identity replayed; no new acquisition/transcription,
canonical acceptance or owner mutation occurs.

Direct energy remains Garrigue's local gradient-energy estimate (a Caccioppoli estimate),
Lemma 2.2(i), proof p. 6. The fixed a < 1 is not replaced by an arbitrarily small potential-form
coefficient. The small ε here is a geometric density threshold. Original Caccioppoli full-proof
inspection remains unavailable and is not needed for this selected Garrigue step. No spectral
result from the comparison paper or Carleman/sequel endpoint is imported as an assumption.

### Fresh immutable native candidates and bounded all-three-library fit

Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and Alpha remain
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Workspace:
`/private/tmp/projectkoios-density-volume-cjwd3qja/`, with fresh baseline, search/hashes, exact
candidate probes, scratch history and accepted production evidence. Initial bounded searches,
not exhaustive absence proofs, found the following fit. No dependency checkout is changed.

| Pinned candidate file | SHA-256 | Fit and limitation |
| --- | --- | --- |
| Mathlib `MeasureTheory/Measure/Lebesgue/EqHaar.lean` | `60ad5fb23be0ef08fdd5cf50b53ceab303a89907607d2eb5fce9cba512b9241d` | exact `Measure.addHaar_real_closedBall'` and native Haar uniform local doubling; no explicit π/Γ formula or boundary equality needed |
| Mathlib `MeasureTheory/Covering/DensityTheorem.lean` | `c0dff9d69106b479b887756f7087575afcdf79f8652172d42b82539836ebff1e` | `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div` on closed balls; specialized to a fixed center and positive shrinking radius, not an infinite-order endpoint |
| Mathlib `MeasureTheory/Measure/OpenPos.lean` | `d9be781cc6e01dfd97125215e8d4989090a10eaf4e4ac37ab1179d73101f251c` | actual positive-radius closed-ball measure before real division |
| Mathlib `MeasureTheory/Measure/Typeclasses/Finite.lean` | `141cf9418a1a34482023bb523ce2ac153a2fbda398210c883aa4af9409cb6a9b` | compact/proper closed-ball finite measure, not a totalized-integral inference |
| Mathlib `MeasureTheory/Measure/MeasureSpace.lean` | `f6d7662c124cacc05b7b37f1976ef749402df6f9a224af91550b5bb7b747c6a5` | `measure_inter_add_sdiff`, nonzero restricted measure and a.e. selection; no finite μ(Z) premise |
| Mathlib `Data/ENNReal/Inv.lean` | `07c0c85538bfc96ce3494eba48e1f87a4b1f97a1a9f7dcd4a2f2120db3b78ba1` | native `toReal_div` and guarded nonzero/finite ratio algebra |
| Mathlib `Topology/Instances/ENNReal/Lemmas.lean` | `87a3a0d467ff07add7daede9abc8859b4a86971175582ea84266ba2e52c1e8de` | real conversion continuous at extended value one; not continuity at infinity |
| Mathlib `Topology/Order/LeftRightNhds.lean` | `626559d0bc9f9d86b5cf60c225bee225ab986577e5cd98c36b84c9490650b859` | `mem_nhdsGT_iff_exists_Ioc_subset` supplies positive closed upper radius, then min with 1/2 |
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` | nonnegative product powers and positive-radius/positive-threshold cancellations; dimension and exponent guards explicit |
| Physlib `Physlib/ClassicalMechanics/RigidBody/SolidSphere.lean` | `13d26d15081bc1082754ec27b823a2fb8767199cb3a1680111ba34fb9569ab26` | actual closed-ball positivity/finiteness in mass normalization, not density or a rough PDE endpoint |
| Physlib `Physlib/SpaceAndTime/Space/Integrals/Basic.lean` | `8c3cdc8da59c873b004e6fc70e21d376783b6569f6b11bf2e3e4b5914f56d3da` | canonical Haar binding and two/three-dimensional unit-ball evaluations; exact general Haar scaling is reused instead |
| PhyslibAlpha `PhyslibAlpha/Mathematics/Geometry/Sphere/Polar.lean` | `8997b56b8a32617fc6e915a35427ddd99ae9069dd37b26b93c9f351fd9f7703b` | native Haar two-dimensional ball scaling and coordinate slicing; not fixed-point density/weak-PDE transport/UCP |

New generic modules mirror the native `MeasureTheory/Measure/Lebesgue/EqHaar.lean` and
`MeasureTheory/Covering/DensityTheorem.lean` subjects in semantic `ProjectKoios.MeasureTheory`,
importing only Mathlib, with actual Garrigue consumers. Staging is not an accepted upstream port;
any contribution needs separate import-layer/placement review. No framework/predicate/facade,
new carrier, shared root or dependency is added.

### Exact proved delta, quantifiers and remaining implications

- `ANALYSIS-VOLUME-LEM-001`: for positive finite n, r > 0 and ε ≥ 0, the actual closed-complement
  bound implies μ(open-ball minus Z)^(2/n) r⁻² ≤ μ(closed-unit-ball)^(2/n) ε^(2/n). The open
  complement is only a subset majorized by the closed complement. Native finite Haar scaling,
  nonnegative powers and r > 0 cancel the radius; no boundary equality or n = 0 is claimed.
- `ANALYSIS-DENSITYPOINT-LEM-001`: measurable μ(Z) ≠ 0 makes the restricted a.e. filter nontrivial.
  Intersect membership and native density events, select ONE x ∈ Z, and specialize centers to x
  and shrinking radius to the identity. No μ(Z) finite premise is imposed, and x precedes all
  thresholds/radii. Zero dimension is included. No function pointwise-zero assertion follows.
- `ANALYSIS-DENSITYPOINT-LEM-002`: at a fixed native density-one point, for each ε > 0 choose
  0 < ρ ≤ 1/2 before all 0 < r ≤ ρ. The real ratio tends to one by continuous conversion there;
  finite intersection/complement decomposition and strictly positive finite ball measure give
  the actual complement threshold. No zero denominator or infinity is canceled. The elementary
  bridge omits its unused Borel section premise, without linter suppression.
- `GARRIGUE2018-UCP-LEM-018`: n > 2, the same explicit first-order complex weak equation, local
  ψ/Gᵢ, fixed a < 1,c > 0 and actual B1 mass yield a positive C = K ν^(2/n) before Z, ε and r,
  where ν is actual positive finite closed-unit-ball volume. Relative complement threshold
  implies M(r) ≤ C ε^(2/n) M(2r). Actual inner integrability and exactly r,2r including 1/2
  are retained. No original global measurability/L²/H¹/H², zero trace, a ≥ 0 or new state choice.
- `GARRIGUE2018-UCP-LEM-019`: at a SUPPLIED FIXED ORIGIN density-one a.e. zero set, every κ > 0
  has a positive radius ρ ≤ 1/2 before every smaller tested r, with actual inner mass and
  M(r) ≤ κ M(2r). Set p = 2/n > 0 and ε = (κ/C)^(1/p), prove C ε^p = κ, then use the proved
  threshold/relative bound. The origin is fixed before κ. This is not a dyadic/infinite-order
  endpoint. Complex V is allowed only in norm-controlled supporting statements, not as a claim
  about the full source theorem.

The [complete five-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex)
proves every selection, finite-conversion, power, threshold and source-assembly step. Only the
preceding companion's scope appendix changes; its mathematical body and all older companions
are preserved. New display bibliography preserves every old entry and remains noncanonical.

Still unproved: actual weak-function/domain/test/form transport to the selected non-origin point
with exact derivative norm transport (no a ≥ 0 shortcut), finite dyadic decay with actual initial
mass and intermediate-radius monotonicity, lower-dimensional source cases, alternate equation
encoding, Lemma 2.2(ii), corrected Carleman/sequel/Hardy obligations, propagation/UCP/nonvanishing
and concrete electronic HK. Existing `HasInfiniteOrderZero`, ordinary-function/global-L²
boundaries, historical strict HK1964 and both reusable HK interfaces remain unchanged. Kernel
proofs and bounded agent self-review are not independent expert/human/scientific acceptance or
publication authority. No Git promotion, dependency/root change, cleanup, worktree creation,
owner contact, external submission, canonical promotion or PF/GptLean reuse is performed.

<a id="aud-src-053"></a>
## `AUD-SRC-053` — Centered norm mass, finite dyadic proof and selected scalar reduction

Record kind: `internal`. This is one coherent end-to-end descendant batch, not a historical
acceptance replay. Formal remains on `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; Lean 4.36.0 / Lake 5.0.0-src+611c117.
Immutable Mathlib is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib and PhyslibAlpha are
both inspected at `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. No dependency/toolchain/root change.
The starting baseline is 766 files from the closed `febc026a…` tree, including unrelated dirty
work. Source, companion and owner preservation are separately validated, not assumed from a build.

### Source identity, order and qualified claim

The selected Garrigue PDF is corrected arXiv:1804.07564v7, 29 January 2019, SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`, a corrected version of
the 2018 work DOI `10.1007/s11040-018-9287-z`, not a new work identity. §2 Step 1,
Proposition 2.1 p. 5 refers to de Figueiredo–Gossez Proposition 3 proof, pp. 344–345:
fix x₀, Sobolev/Hölder and small complement factor (10), then finite iteration (11)–(12).
Garrigue's origin convention follows Proposition 2.1. No sentence in this record attributes a
PDE translation before iteration to the source. Direct energy remains Garrigue's local gradient-
energy estimate (a Caccioppoli estimate), Lemma 2.2(i), proof p. 6. The comparison paper's
infinitesimal form coefficient does not replace fixed a<1; geometric ε is separate.
Existing selected copies/images/extraction are reused; no acquisition/transcription pipeline or
new source/transcript/rights acceptance is created. Original Caccioppoli full text is not adopted.

`GARRIGUE2018-UCP-THM-001` is a **selected scalar real-potential n>2 mass implication**, under
the displayed first-order complex compact-smooth weak equation and actual ordinary first weak
basis derivative representatives. It is not the whole printed proposition in every dimension/
encoding, an assumed endpoint, scalar UCP/nonvanishing, Pauli/SOC continuation or electronic HK.
Complex V is retained only in norm-controlled supporting statements. The principal potential
is real, genuinely locally L¹, and every R-window has its fixed a_R<1,c_R>0.

### Fresh exact native candidates and all-three-library fit

Paths below are relative to the immutable Mathlib or Physlib checkout just identified. These
are bounded ingredient/fit searches and inspections, not an absence theorem for a library.
All imported/used declarations were checked against these pinned bytes and the compiling harness.

| Owner/path | SHA-256 | Actual fit and limitation |
|---|---|---|
| Mathlib `Algebra/Order/Archimedean/Basic.lean` | `459c093d8fa929636050335f92cdb83d9b784992985da5c87215287b0baeb1fe` | `exists_nat_pow_near` / below-one counterpart give finite power-scale selection, not mass integrability or decay |
| Mathlib `Analysis/SpecialFunctions/Pow/Asymptotics.lean` | `f736afe5ee0e392168895c13ce258c142fdc5d3b45ecb5d3dd12af9299a8ee42` | existing power asymptotics subject; no new asymptotic carrier/framework; quantitative finite iteration is proved locally |
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` | positive/nonnegative real-power products, inverse/order and natural exponent conversions; all bases/denominators guarded |
| Mathlib `MeasureTheory/Integral/Bochner/Set.lean` | `72c9da385a7e07c40cdf5fbca08bcee9c3710b726f026ff27a3afa9ee746caa6` | `setIntegral_mono_set` requires actual integrability/nonnegativity; no global totalized monotonicity shortcut |
| Mathlib `MeasureTheory/Function/LocallyIntegrable.lean` | `0c70e77ea47ff505c78510889d4049a49b05658c51275fecd244298773c5a35f` | actual local-integrability restriction and continuous-linear-map composition, including real potential embedding |
| Mathlib `Analysis/Distribution/TestFunction.lean` | `ffc8715a23e6547f3afb044f359e6a9c430f43294f43180ea5c9309496896472` | native `monoCLM` includes smaller-domain compact tests as identical functions; actual derivative evaluation identifies the same first derivative |
| Mathlib `Analysis/Distribution/Distribution.lean` | `26cb4fca0c5b4854719b3197612d8f241cddd37f534c530c754c42e43ebfb1f3` | guarded `ofFun_apply` and `lineDerivOp_apply_apply`; actual local integrability precedes interpretation |
| Mathlib `Analysis/FunctionalSpaces/SobolevInequality.lean` | `1139f3ecd68d3ba519ade51c1f95156270421c2e9e064c6abbd76623eadbcc56` | native smooth GNS, already extended by the proved actual-H¹ closure; reciprocal-gap constructor now discharges q existence |
| Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | adopted global L² Sobolev submodule; does not justify forcing weak-local original functions into global L² |
| Physlib `Mathematics/ForMathlib/Cutoff.lean` | `7a183c48dcd70ab914a0da15ac07b48e2d25b398e318566ac9fdb28b8548e378` | `IsCompact.exists_cutoff` supplies compact/open near-one cutoff context, not radius-uniform derivative energy or finite dyadic decay |
| Physlib `Mathematics/ForMathlib/Distribution.lean` | `a95db8957de087ec865b965b0be6e03fa6c237cee8d87f48a81a7234eb1723cb` | `compContinuousLinearEquiv` is a coordinate-equivalence candidate; not needed for the centered route and not evidence of exact rough derivative/L² norm transport here |
| Alpha `QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | classical smooth/polybounded Green argument, not the rough weak-local prerequisites supplied here |
| Alpha `ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | actual norm-valued classical `EnergyFields`, but a different hyperbolic PDE/regularity interface, not scalar rough stationary reduction |

The previously proved native Haar/density and actual-H¹/Hölder ingredients are reused at their
recorded immutable revisions (`AUD-SRC-050`–`052`), not replaced with assumed embeddings,
approximation or decay endpoints. Existing arbitrary-center scaled cutoffs and arbitrary-open
weak cutoff/Green/compact-test extension are used directly. Generic staging remains only
Mathlib/same-staging imports with real outside consumers; import-layer/upstream acceptance is
not certified by local compilation.

### Exact mathematical and declaration delta

Five new generic supporting lemmas prove: bounded-radius actual norm-mass monotonicity;
finite scalar scale choice/induction and all real-order upper bounds; actual centered norm-mass
all-order decay; positive finite q from n>2; and guarded ordinary first weak derivative
restriction through native compact-test inclusion. The latter has a real Banach codomain.
The mass lemmas allow any normed additive codomain, measure and pseudometric measurable domain,
including atoms and incomplete codomains; no original global regularity or competing carrier.
The signed-profile result is only an upper bound, not absolute-value vanishing for signed f.

Eight new source supporting lemmas (`GARRIGUE2018-UCP-LEM-020`–`027`, Lean `lemma`) prove
R-window form closure, actual cutoff-test admissibility, exact signed energy, centered kinetic,
critical/relative zero-set mass comparison, fixed-point small contraction and finite all-order
mass decay. All old declarations, propositions, proof tokens and outer variables are preserved.
The one new principal result uses `theorem`/`THM-001`; supporting results are not relabelled THMs.
Exact names/IDs/guards are in the [manifest](../theorem-manifest.md) and
[centered crosswalk](../api-maps/garrigue-2018-scalar-ucp.md#24-centered-norm-mass-finite-iteration-and-the-selected-scalar-reduction).

The principal proof constructs q, selects one native density point x₀ before all orders,
chooses R=‖x₀‖+2 and restricts the original weak identities, without moving any original
function or PDE. Actual centered unit mass comes from compact-local L² on the compact closed
unit ball, not compact-local data on the open ball alone. The same actual energy state gives
Sobolev/Hölder control. The signed correction cancels as (1-a)(A-L), so no a≥0/L≥0 is added.
At each real k≥0, κ=2^(-k) determines a uniform radius before r; finite near-power selection
and induction keep every intermediate radius allowed, the last at most one and actually finite.
The positive constant (M(1)+1)ρ^(-k) covers zero mass, order zero, fractional orders, exact dyadic
endpoints and the remaining unit interval. No mass or set measure is silently canceled.

The [complete generic five-proof companion](../../proofs/Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/ANALYSIS-DYADIC-LEM-001-centered-norm-mass.tex)
and [complete source nine-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-THM-001-centered-positive-measure-reduction.tex)
cover every new result. Only the preceding origin-volume companion's scope appendix changes;
its mathematical body and all older companions are preserved. Bibliography adds one noncanonical
native display entry; no References owner bytes are copied or promoted.

### Spin, evidence and remaining boundaries

Native norm-valued mass is reusable for spin-polarized/noncollinear states. Existing spin-density
matrix/frame infrastructure stays separate; no spin conservation or collinearity is introduced.
The scalar energy/PDE theorem does not establish coupled Pauli/SOC operator estimates. AΨ=0 and
Ψ≠0 do not imply a matrix A=0; allowed coupling variations and degeneracy/common-state assumptions
remain model-dependent. No physical potential uniqueness or scientific validation is asserted.

Lower-dimensional source cases, alternate second-order weak encoding, Lemma 2.2(ii), corrected
Carleman/sequel/Hardy obligations, propagation/UCP/nonvanishing and actual electronic HK remain
unproved. No new global-L² adapter or replacement of `HasInfiniteOrderZero` is made. Historical
strict HK1964, independent strict-state equality and both reusable HK interfaces remain unchanged.
Earlier records' translation/dyadic gaps describe their exact trees; the present centered proof
supersedes that implementation detour, without editing those historical receipts. Separate
`AUD-VAL-170`–`172` records targeted/audit/control, preservation and visual evidence, not a full
build or independent/human/scientific/rights/publication acceptance. No Git promotion, dependency
change, cleanup, owner contact/mutation, worktree, external submission or PF/GptLean reuse.

<a id="aud-src-054"></a>

## `AUD-SRC-054` — Actual weak-local H² derivative-mass transfer

Record kind: `internal`. The operator authorized the recommended coherent Lemma 2.2(ii) batch.
Formal remains on `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with unrelated dirty work retained. The starting
baseline contains 769 files and 210 owned Lean files, owned-Lean tree
`803d9ce84c15f387296a72a9b782504227c2b3ec9904ecba494571a6f669c9d6`.
The private workspace is `/private/tmp/projectkoios-h2-laplacian-decay-s88pwkxk/`.
Lean is 4.36.0 / Lake 5.0.0-src+611c117; immutable Mathlib is
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib and PhyslibAlpha are inspected at
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. No dependency, toolchain or namespace-root change.

### Selected source and disclosed adaptations

The selected source is Garrigue, DOI `10.1007/s11040-018-9287-z`, corrected
arXiv:1804.07564v7, 29 January 2019, PDF SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.
The exact locator is §2 Step 2, Lemma 2.2(ii), statement pp. 5–6 and cutoff/absorption proof
p. 6. Existing extraction and page-5/page-6 images are reused; no new transcript pipeline,
source bytes in Git, canonical identity, human transcript or rights acceptance is created.
The record concerns the **selected scalar real-potential ordinary weak-H² interface** and a
fixed center with `closedBall x₀ 1 ⊆ Ω`, not every possible reading of the printed hypotheses.

Two adaptations are explicit, both in the implementation and full exposition:

1. The source's “By i)” is not promoted to a proved unbounded square-root/form-order bridge.
   Bounded `CFC.monotone_sqrt` is not such a bridge. Actual same-state local H² Green and
   Cauchy–Schwarz interpolation instead prove the required gradient mass transfer. This does
   not close the missing bridge for fractional hypotheses or the earlier theorem's source fit.
2. The p. 6 printed cross-error coefficient four is not certified as a general Young bound.
   The exact scalar diagnostic uses a=9/10, α=1/18, x=40, y=z=1: a(1+α)=19/20<1, but the
   displayed-four comparison would give 16641/10 ≤ 1634. A fresh typed check proves its failure.
   This is not a potential/solution pair or counterexample to the PDE or Lemma 2.2(ii).
   The adopted source product/localization/absorption mechanism uses a **proved coefficient
   eight** and a possibly larger positive constant, leaving the qualitative implication intact.

The arbitrary fixed center is kept in the original coordinates, as in the preceding selected
mass batch. The original ψ,V,G,H and ordinary weak equation are not translated. The explicit
compact closed-ball guard proves actual unit terminal masses; compact-local L² merely on the
open unit ball is not a substitute. Source real a remains signed; only a<1,c>0 are imposed at
uniform absorption, deriving A=max(a,0)<1, δ=(1−A)/2>0 and γ=1−A(1+δ)>0 before all radii.

### Fresh three-library candidates, signatures and fit

The workspace records 15 initial and 15 supplemental file receipts, 28 distinct paths, in
`library-hashes.json` / `library-hashes-supplement.json` and their bounded search logs. Each
candidate below is at the immutable checkout just named; exact declarations are tested at their
real production consumers. This is a bounded fit review, never an absence theorem for a library.

| Owner/path | SHA-256 | Actual fit and limit |
|---|---|---|
| Mathlib `Analysis/Distribution/Sobolev.lean` | `8957fd12e31999f259fa9f56509d0e3cb6286fd1a6a69220e61bb334dd920fb0` | `MemSobolev.mono`, `.lineDerivOp`, `.laplacian`: native order/derivative loss, not actual continuous original/Laplacian L² realizations by themselves |
| Mathlib `Analysis/Distribution/TemperedDistribution.lean` | `3f02c639fb6e303f163463130a5d426730708d4a2a601fdcfa58bdde805bb59b` | continuous/injective native L² embedding, exact Schwartz/Laplacian compatibility; no original weak-local global regularity inference |
| Mathlib `Analysis/Distribution/DerivNotation.lean` | `3748e5f5b7c7390647ae5c4f33f0b9f5039d202679571d4c7587e315509e765d` | native directional/trace notation and continuous distribution derivative maps; ordinary Δ is not a rescaled Bessel field |
| Mathlib `Analysis/FunctionalSpaces/BesselPotentialSpace.lean` | `133d48858269ffe86ef5aa43901071e263177a3f04fa46e8e39254fbe90dcb98` | native Banach/isometric carrier, `toLpₗᵢ_apply`, `MemSobolev.toBesselPotentialSpace_toDistr`, addition/scalar projection equations; `toLp` is J^s u, not u |
| Mathlib `Analysis/InnerProductSpace/Basic.lean` | `e775fe26f95425ce3f8a995b2d935ec9e484cccfb76f796522f1d9d8e0e37884` | real-part norm identity, finite inner-product sum and Cauchy–Schwarz; weak H² Green still needs actual derivative states |
| Mathlib `Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Order.lean` | `f456a47b38e11aeb6a782570f404de1d066306aebf515c97b76417e53c0e57ec` | `CFC.monotone_sqrt` is bounded CFC; not adopted as an unbounded form-order theorem |
| Mathlib `MeasureTheory/Function/L2Space.lean` | `6e5fc93c9336e8c6f4f76d5338b972efb34e0f4db71f833adb370ec06b62877c` | actual L² integrability/inner product and square-norm integral; no completeness needed for the new arbitrary-measure mass helpers |
| Mathlib `MeasureTheory/Function/ConvergenceInMeasure.lean` | `9d8db1062b13e3a2c60d2bb06c2d8b37410ff9d5cec7f2dba9cffb09e9a0ebb6` | L² norm convergence gives an a.e.-convergent subsequence, not whole-sequence pointwise convergence |
| Mathlib `MeasureTheory/Integral/Bochner/Set.lean` | `72c9da385a7e07c40cdf5fbca08bcee9c3710b726f026ff27a3afa9ee746caa6` | guarded nonnegative set-integral restriction/monotonicity after actual integrability |
| Mathlib `Analysis/Normed/Operator/Banach.lean` | `0dad8ec2e7d50f0df7bf9efeabbcd5dde02ca7fb55ae36c0eaa0169d9894a7ab` | `ContinuousLinearMap.ofSeqClosedGraph` proves new realization continuity from actual native distribution embeddings |
| Mathlib `Analysis/Normed/Group/Basic.lean` | `9867533a28a07f296811d9a06bc371148a737cad49c5f20387a23dfafcac0e8a` | triangle/norm-square facts on arbitrary normed additive groups; no Hilbert/PDE premise |
| Mathlib `Analysis/Normed/Module/Basic.lean` | `baf2ee5eff94a393c746cd5694ec824bc337aa14c0600a39f98386c31363d0fd` | native real scalar action and norm scaling retain the exact product factor two |
| Mathlib `Algebra/Order/BigOperators/Ring/Finset.lean` | `aa14f233b0b83a55314925b119fd1cd2824a055cf1ebab8ec7f23fab96305f45` | `Finset.sum_mul_sq_le_sq_mul_sq` gives finite norm-sum control, including empty indices |
| Mathlib `MeasureTheory/Function/LpSpace/Basic.lean` | `fa893bbca0d4862acb4ca5ab4cdc20a5cf5cc601b2921c1563aa4c806dd894bf` | actual a.e. sums, scalar multiples and representative transport in the same native quotient |
| Mathlib `MeasureTheory/Function/LpSeminorm/Indicator.lean` | `896f578365f6990562c618725d6a476770e21cd33c0d3d3d9c12578c1514417c` | genuine supported indicator-potential L², without original outside measurability |
| Mathlib `MeasureTheory/Function/LpSeminorm/TriangleInequality.lean` | `7cb4d7d7f9b197526c8f89e1357cb34b0d72b7596b4a94d401689966a287203f` | `memLp_finsetSum` supplies actual finite trace L², not an unguarded totalized sum identity |
| Mathlib `MeasureTheory/Function/LocallyIntegrable.lean` | `0c70e77ea47ff505c78510889d4049a49b05658c51275fecd244298773c5a35f` | local-integrability guards for ordinary `ofFun`, real-Banach extraction and trace consumers |
| Mathlib `Analysis/Distribution/Distribution.lean` | `26cb4fca0c5b4854719b3197612d8f241cddd37f534c530c754c42e43ebfb1f3` | `ofFun_add`, `ofFun_zero`, `ofFun_injective` used only with actual local-integrability guards |
| Mathlib `Analysis/SpecialFunctions/Pow/Real.lean` | `9ee1c69b8e50ac1a1a1e52aa481aa1999debeb338d04857cca7d8c20377d4393` | positive-base products/inverses, `rpow_ofNat` and exponent comparisons; all tested radii are guarded |
| Mathlib `Analysis/SpecialFunctions/Pow/Asymptotics.lean` | `f736afe5ee0e392168895c13ce258c142fdc5d3b45ecb5d3dd12af9299a8ee42` | native subject for fixed constants before all radii; new signed-profile upper bounds do not imply absolute-value decay |
| Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean` | `fc8f23c0aaedff73e03fa33fb3a1ec94d5d2f7c8e3d39db3334dd8ec8e5e9724` | adopted global physical L² submodule is a bounded consumer, not original weak-local regularity or a global-L² assumption |
| Physlib `Mathematics/ForMathlib/Cutoff.lean` | `7a183c48dcd70ab914a0da15ac07b48e2d25b398e318566ac9fdb28b8548e378` | classical compact/open cutoff context; actual radius-uniform cutoff and weak product prerequisites remain proved locally |
| Alpha `QuantumMechanics/Hydrogen/GreenIdentity.lean` | `5fb3638867ed0f5a89ed0c0d4cc7aa8309759ecbd9c037a9268bfb6673ebe5ef` | classical smooth/polybounded Green, not the actual weak-H² Green endpoint |
| Alpha `QuantumMechanics/Hydrogen/BoundStatesAdjoint.lean` | `1de564f63f88fbbd51543f31d7d01dbe915110ac46ee61ea02091a168df96d87` | `norm_mul_le_laplacianBound` is a global hydrogen/classical comparison, not the selected rough local closure |
| Alpha `ClassicalFieldTheory/KleinGordon/FinitePropagation.lean` | `4a581b354d6d93e238de1c458e77315d96115be48d8e91225a2f966370e82270` | classical norm-valued hyperbolic energy is a different equation/regularity interface |
| Physlib `SpaceAndTime/Space/Derivatives/Laplacian.lean` | `f54284fce533723f43d8a014962259cd1ac437e08b18f5af3ac9343a83599593` | adopted classical Laplacian identities are comparison APIs, not actual weak-H² cutoff construction |
| Physlib `SpaceAndTime/Space/Integrals/Basic.lean` | `8c3cdc8da59c873b004e6fc70e21d376783b6569f6b11bf2e3e4b5914f56d3da` | physical/global integral conventions do not replace local guards or native ordinary Δ |
| Alpha `Mathematics/Distribution/OfFun.lean` | `47516f14dd42b903041f22d9615a048fd6d26990d248caf812203ce48d05156b` | reinspected `Distribution.ofFun_finset_sum` assumes continuous whole-domain summands; unsuitable for the rough local trace, so guarded native finite induction is proved |

Native Bessel provenance includes Moritz Doll's adopted implementation, blob
`c4be79a4bcb54a29c7257cde05b02d6438719dac`; no upstream code is relabelled as a new carrier.
No Physlib/Alpha smooth theorem is forwarded as a rough endpoint, no Alpha import is added to
generic staging, and no upstream submission or acceptance is implied.

### Exact production and exposition surface

There are **34 new public declarations: three constructions and 31 supporting lemmas**; none
is promoted to THM merely for being audited or publication-facing. Established IDs, propositions,
proofs and outer variables remain unchanged. The new IDs are:

- `ANALYSIS-DENSITY-DEF-009`–`011`, `LEM-016`–`023`: continuous native order inclusion,
  actual original/Laplacian L² realizations, one compact-smooth H² sequence for both norms,
  exact H² Green and kinetic interpolation; complete complex Hilbert codomain, including spinors.
- `ANALYSIS-LOCAL-LEM-027`–`030`: same actual H¹ cutoff upgraded to H² with its actual a.e.
  Laplacian product; real-Banach extraction/guarded trace; compact whole-ball mass guard with
  no codomain completeness. Extraction alone does not interpret an unguarded original `ofFun`.
- `ANALYSIS-FORM-LEM-007`: actual H² approximation/a.e. subsequence/guarded Fatou proves weighted
  integrability and the unchanged signed a,c bound; not an unbounded operator-order theorem.
- `ANALYSIS-NORM-LEM-001`–`004`, `ANALYSIS-L2-LEM-001`–`003`,
  `ANALYSIS-ASYMPTOTIC-LEM-001/002`: native Young/finite sum/relative remainder, actual arbitrary-
  measure L² norm and supported/restricted mass, and guarded real-profile interpolation/extension.
  The norm core does not need completeness/inner products; L² helpers need no completeness;
  signed profile and remainder boundaries remain explicit.
- `GARRIGUE2018-UCP-LEM-028`–`036`: same-state centered localization, actual unit-mass a priori
  bound, free Young interpolation, gradient flatness, squared-potential closure/control,
  strictly positive absorption, Laplacian flatness and native weak-H² assembly. All orders are
  real k≥0 and all 0<r≤1. No dimensional restriction is imposed on these new supporting results.

The source's ordinary weak trace is identified with Vψ only after both original functions are
actually locally integrable. One collection of first/mixed weak representatives is selected
before all orders/radii. No original global L²/H¹/H², classical rough derivative, zero trace,
outside measurability, pointwise zero, Fourier rescaling or replacement of `HasInfiniteOrderZero`
is inserted. Module-boundary proofs use public native projection equations, not opacity changes,
prototype `rfl` assumptions, heartbeat increases or linter suppression.

Five complete textbook companions supply all 31 proofs and the three constructions:

- [Native H² realizations, simultaneous approximation and Green](../../proofs/Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex).
- [Actual weak-local cutoff, extraction, compact guard and trace](../../proofs/Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex).
- [Genuine squared-Laplacian form extension](../../proofs/Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-FORM-LEM-007-squared-laplacian-form-closure.tex).
- [Nine norm/L²/real-profile supporting proofs](../../proofs/Mathematics/ForMathlib/Analysis/Normed/Group/ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex).
- [All nine centered source assembly proofs](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex).

One noncanonical local display bibliography entry is appended, preserving every old entry.
All old companion mathematical bodies and historical receipt prefixes remain intact.
The [living API map](../api-maps/garrigue-2018-scalar-ucp.md#25-actual-weak-local-h2-derivative-mass-transfer)
and declaration manifest describe the same qualified endpoints.

### Remaining authority and mathematical limits

This closes the selected derivative-mass implication, not full printed dimensions/alternate
weak encodings of Proposition 2.1, the missing unbounded form-order bridge, fractional or
configuration-space physical bindings, corrected Carleman/Hardy/cutoff limits,
propagation/UCP/nonvanishing, physical electronic HK or coupled Pauli/SOC continuation/recovery.
Spinor-ready native norm/Hilbert ingredients do not imply spin conservation or collinearity;
AΨ=0 with Ψ≠0 does not imply matrix A=0. Hamiltonian/domain, allowed coupling variations and
common-state/degeneracy premises remain explicit future obligations. Historical strict HK1964,
its independent state equality and both reusable conditional HK interfaces remain separate.

`AUD-VAL-173`–`175` record current-tree affected compilation, named reports/controls,
preservation and bounded rendering separately from historical full-build evidence. AI-assisted
kernel proofs, source comparison and bounded agent self-review are not independent expert,
human transcript, scientific, canonical-reference, rights, upstream or publication acceptance.
The References/Obsidian/Ingestion baselines, including the previously recorded Ingestion
f12dd15b… advance, are preservation inputs, not newly accepted remediation. No Git staging,
commit/push, dependency/root change, cleanup, new worktree, owner mutation/contact, external
submission, publication, canonical promotion or PF/GptLean reuse is authorized or performed.

<a id="aud-src-055"></a>

## `AUD-SRC-055` — Selected SciLean / LeanBLAS source-only FFI

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-055` |
| Status | `current` |
| Source class | Vendored library source and bounded local adaptation |
| Authority | Selected source identities, licence notices and explicit interface/compilation limits; no native correctness or scientific-validation authority |
| SciLean | `https://github.com/lecopivo/SciLean`, inspected `master` at `95f8119a2884e9c41f82136523bd5568ea7075c5` |
| LeanBLAS | `https://github.com/lecopivo/LeanBLAS`, SciLean's resolved dependency at `926cd897a7d2f403d6a0e2c5600adcf573e22b42` |
| Licences | Both Apache-2.0; original licence files copied unchanged; no upstream NOTICE file in either inspected tree |
| Local selection | [vendor/README.md](../../vendor/README.md), [per-file source inventory](../../vendor/upstream.json), original namespaces/external symbols retained |

Immutable public archives were materialized only in private scratch and every file was checked against the original Git blob: 605 SciLean files and 31 LeanBLAS files. These are source snapshots, not mutated owner checkouts or builds of either whole upstream package. The selected per-file original Git blobs/SHA-256 values and modified local hashes are retained in the source inventory; private archive/source receipts are in `/private/tmp/projectkoios-numerics-candidates.qzzqoYOj/vendoring/`. The selected source files carry no distinct per-file licence; the upstream root licences apply, and the inspected Git tree inventories contain no upstream NOTICE file. This bounded inspection does not warrant legal title or qualify all unrelated upstream/transitive material.

The local slice contains five Lean modules: SciLean `FFI/FloatArray.lean`, LeanBLAS `FFI/FloatArray.lean` reduced to its existing binary64 carrier, and each `CBLASLevel{One,Two,Three}Float64.lean` reduced to its first operation (`ddot`, `dgemv`, `dgemm`). It also retains only their required native source/header subset: five C files and two headers. Modified files carry prominent origin/change notices; original licences are unchanged and downstream NOTICE files distinguish local modifications from upstream notices.

Lean declarations preserve their original signatures, carrier fields and external symbols. Local adaptations select the bounded slice, remove unused scalar formats/operations/instances/options, close namespaces explicitly, document scope and port `module`/public visibility to Lean 4.36. Native helpers replace removed `lean_copy_float_array`/`lean_copy_byte_array` calls with the existing Lean 4.36 `lean_sarray_ensure_exclusive` API; no compatibility facade or alternative numerical kernel is introduced. These adaptations require actual compile checks and do not establish native layout/ownership refinement.

The two narrow source-library profiles in `lakefile.toml` do not add Git dependencies or change resolved revisions, toolchain, default target or the existing ProjectKoios mathematical imports. Their seven opaque data-valued external declarations have logical inhabitants/fallback bodies, not correctness specifications for compiled calls. Logical fallback results must not be identified with C/OpenBLAS results. SciLean's Float-as-real/real-to-float/arbitrary-proof/data assumptions and AD cone, and LeanBLAS's `Spec`, high-level `CBLAS` and `Util.silentSorry` cones are absent.

C syntax is checked separately against available Lean/CBLAS headers; no native shim is linked, loaded or executed. OpenBLAS source/headers and upstream runtime package configurations are not copied or installed. Native execution still requires checked extents/offsets/strides/leading dimensions/enums, CBLAS integer narrowing limits, allocation/layout/alignment, copy-on-write/linear-array/aliasing behavior, compiler/runtime ABI and backend identity. Numerical accuracy and checked input/output/certificate binding remain separate. No ProjectKoios theorem, existing ID, physical endpoint, KSD calculation validator or scientific result is added or changed by this source vendoring.

[`AUD-DEP-007`](dependency-audit.md#aud-dep-007) records the package/trust boundary; [`AUD-VAL-176`](trusted-base-audit.md#aud-val-176) records selected-target, repository-wide and source-integrity evidence separately. No commit, remote, push, external contribution, runtime-owner mutation, scientific calculation, publication or release occurs.

<a id="aud-src-056"></a>

## `AUD-SRC-056` — Checked binary64 word-level dot product

| Field | Value |
|---|---|
| Record ID / status | `AUD-SRC-056` / `current` |
| Source class | Selected numerical-library APIs and local certificate/interface derivation |
| FloatLib | `https://github.com/lean-dojo/FloatLib`, `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c`; `Model.RealSemantics`, `Format.Catalog`; MIT |
| LeanCert | `https://github.com/alerad/leancert`, `9a8e32901dc4606b6cfc5769fc35a6801a5662a6`; `API.Bounds`; Apache-2.0 |
| Mathlib | unchanged `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; exact `dotProduct`, finite-list sums and `List.getD_eq_getElem` |
| Interface reference | LeanBLAS `926cd897a7d2f403d6a0e2c5600adcf573e22b42`, selected `ddot` signature / C wrapper; no execution or native-correctness premise |
| Local code | `ProjectKoios/Numerics/Certificates/DotProduct.lean`, with real non-Audit consumer `Numerics/Blas/DotProduct.lean` |
| Companion | [complete eight-lemma proof](../../proofs/Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex), local immutable-software display bibliography and two source-defined Mermaid schematics |

The original private archives had every Git blob verified before the earlier probes. For this integration, all selected own-package source imports were inventoried and hashed: 39 FloatLib source modules, including the generated-documentation frontend helper, with MIT headers and 31 LeanCert modules with Apache-2.0 headers. Root licences, FloatLib's third-party notice inventory, the selected Flocq-style mathematical-reference header, and relevant compiler-equation declarations were inspected. No distinct selected-file licence or selected external reader/backend material was found. This is bounded source/licence/provenance evidence, not a warranty of legal title, a review of every upstream module or an attribution of FloatLib's code to Flocq. Dependency materialization preserves the original upstream files, licences and notices unchanged.

FloatLib's `Model.Algebraic.toReal_of_toRat?_eq_some` and `isFinite_of_toRat?_eq_some` supply exact rational/real identification and finiteness. The caller also checks the natural word is below `2^64`, so oversized encodings cannot be silently reduced modulo the format width. The total decode helper's zero default cannot launder NaN/Inf because accepted selected operands and output must successfully decode. Signed zero and subnormals retain their actual real-value semantics.

The local glue constructs the actual LeanCert sum-of-products error expression. `API.Bounds.checkBounds` and `verifyBounds` establish its lower and upper bounds over a dummy singleton environment; Mathlib identifies finite expression evaluation with its exact dot product. No claimed sum/error budget, backend schedule, intermediate-finiteness theorem, exact Float algebra, native verification tactic or external result is assumed. The fixed Dyadic exponent `-2200` is a verifier choice with retained subnormal controls, not a completeness or performance theorem.

The strided consumer follows the existing `ddot` element-offset/positive-stride convention and shared count. Its local C-int32/index64 arithmetic profile checks count, offsets, positive strides, packed byte extent and last selected indices. Supporting proofs cover every selected index and actual list extraction, so default zeros cannot hide out-of-bounds views. All buffer words are canonical; nonfinite padding outside the selected view is allowed, while selected operands/output must be finite. These conditions do not assert that a running native ABI, memory allocation, buffer contents or returned word matches the request.

The accepted loaded-profile audit covers exactly the declarations actually imported through the two new mathematical modules and their external APIs: 68 modules / 4,203 declarations, 1,654 axiom-free and 2,549 standard-only; 29 compiler-equality declarations and nine generated constructor-index implementation replacements. The compiler equalities are proved Lean equations with audited axiom closure; the generated tag reads remain compiler trust, not proved native refinement. Imported stripped theorem interfaces are checked via transitive axiom metadata, not misclassified as new axioms. Unused/private/unimported upstream modules are not thereby audited. The admitted logarithmic-integral interface, verification router, unchecked host-FPU path and all SciLean/LeanBLAS execution imports are absent.

The local declaration manifest adds thirteen definitions/constructions and eight supporting lemmas, preserving `LEM` presentation. Seven named lemmas use `propext`, `Classical.choice`, `Quot.sound`; `spanBounds_index` uses only `propext`. Synthetic kernel controls include error signs, malformed/nonfinite/noncanonical data, index/extent limits, strides/padding, empty/signed-zero cases, subnormal errors down to `2^-2148`, cancellation and a derived error guarantee. None is a retained owner calculation, runtime certificate, original-byte/parser binding or physical-model validation.

No existing mathematical proposition/ID, source publication or runtime owner is changed. No native call is linked, loaded or executed; all original-byte/authentication, memory/ABI/conversion, backend/compiled-checker and physical/application error channels remain separately open. The dependency decision and exact validation are [`AUD-DEP-008`](dependency-audit.md#aud-dep-008) and [`AUD-VAL-177`](trusted-base-audit.md#aud-val-177). Private source/profile, baseline, controls, axiom, build and rendering evidence is retained at `/private/tmp/projectkoios-numerics-candidates.qzzqoYOj/checked-dot/`.

<a id="aud-src-058"></a>

## `AUD-SRC-058` — Adopted scalar Bloch and tight-binding-chain curvature

| Field | Value |
|---|---|
| Record / source class | `AUD-SRC-058` / adopted core/Alpha API extension and KSD working-source mathematical crosswalk |
| Physlib / Alpha identity | `leanprover-community/PhysLib`, unchanged immutable `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; tracked/visible-untracked clean; ignored build state excluded |
| KSD inspection identity | `ksdft2effmass`, `work/monograph-current-library-capabilities`, HEAD `4835e7bf9161729cc8f0537bcc13db083896a6ae`; 325 visible dirty entries repository-wide, not a clean-tree or historical execution attestation |
| Mathematical source | `docs/publications/research-monograph/chapters/isolated-band-fourier-reduction.tex:581–599`, labels `eq:training-isolated-reduced-curvature` and `eq:training-isolated-physical-curvature`, SHA-256 `14b65a4f60910db278ec5ac2fb95d4e1033ee3e72bc956fca2615cc578296583` |
| New source | `ProjectKoios/CondensedMatter/Bloch/ScalarDispersion.lean`; actual non-Audit consumer `CondensedMatter/TightBindingChain/Dispersion.lean` |
| Promotion intent | Matching Alpha subject/file homes and semantic `CondensedMatter.Bloch` / `CondensedMatter.TightBindingChain` namespaces; local staging, not upstream port/acceptance |

| Adopted immutable file | SHA-256 | Actual role |
|---|---|---|
| Core `Physlib/CondensedMatter/TightBindingChain/Basic.lean` | `57d7e945d3dd1b8632837cb2fc324b6fc23caa7e72de5462fe3af7178cfed48a` | actual chain parameters/Hilbert space/Hamiltonian, quantized states and proved energies |
| Alpha `Crystal/BrillouinCoordinates.lean` | `762ca6dd9b0e9cb2740faa5856309ff9c5b1147bde546a6821db1a6509b0957f` | existing positive $2\pi$ reciprocal character, not a new phase carrier |
| Alpha `Bloch/PointSymmetry.lean` | `b12320315ac77445c6526b2983dcf2e3c8a363d7b2e1b4b9a77c9fdda2b9e0ca` | existing finite hopping symbol, scalar entry and exact-Hermitian reality theorem |
| Alpha `Bloch/TightBindingChain.lean` | `0021134da7fa5703c129c7173bda770f4dbbbec519fbccdce14090a49863bb4c` | actual finite hopping-to-core Hamiltonian bridge |
| Alpha `Bloch/FiniteBloch.lean` | `754a0bf939bda269feed894be7c53caacd48410b47fcaaf218ec76ea836b68df` | inspected finite periodic convention and inherited chain bridge; negative character distinguished from the positive symbol |
| Alpha `Bloch/Algebraic.lean` | `00175079f77ea5f57c8b66efce3731a03ff20bfd6d826932e8b1a82b884468d1` | inspected general algebraic operator lineage; not imported or claimed as a newly qualified generic analytic realization |

The [model/API map](../api-maps/tight-binding-curvature.md) records the exact reduction. A supplied existing finitely supported Alpha family on `Fin 1 → ℤ`, one orbital and the actual integer displacement coordinate gives a complex scalar symbol. Mathlib's existing real/complex derivative, finite-sum, exponential and chain rules prove its first and second moments and zone-center formula. The real projection is proved separately from genuine reality under supplied exact opposite-displacement adjoint pairing. No finite cyclic label is silently substituted for a chosen off-grid integer representative, and a matrix-entry derivative is not a multiorbital band Hessian.

The chain consumer embeds **existing** core parameters into the adopted lattice/matrix carrier. Its continuous cosine symbol matches core eigenvalues only at the existing quantized wavenumbers; its actual finite hopping action uses Alpha `hopping_hoppingMatrix` and core `hamiltonian_energyEigenstate`, not a supplied spectral structure or duplicate Hamiltonian. The real symmetric nearest-neighbour coefficients make opposite phase conventions agree in this special case, not for general complex coefficients. Nonzero site count and positive spacing are inherited; no extra $N\ge3$ or hopping-positivity hypothesis is introduced. With reciprocal scale $2\pi/a$ the proved physical-coordinate curvature is $2ta^2$. Generic scale identities are total at zero scale as constant-function identities, with physical interpretation explicitly restricted to nonzero scale.

The local additions are five constructions, 23 supporting lemmas and two principal curvature theorems. Stable IDs are `CM-BLOCH-SCALAR-DEF-001`–`004`, `LEM-001`–`017`, `THM-001`, and `CM-TB-DISP-DEF-001`, `LEM-001`–`006`, `THM-001`. Existing IDs/propositions are not relabelled. Every named proved declaration has a standard-only axiom report. The bounded selected loaded profile includes 431 declarations, including 37 new local constants: 30 named declarations and seven generated proof helpers. All imported/local constants in that selected profile are checked through transitive axiom metadata, not mistaken for fresh assumed axioms merely because compiled theorem interfaces are stripped. This is not a whole-Physlib audit.

The two complete [scalar](../../proofs/CondensedMatter/CM-BLOCH-SCALAR-THM-001-scalar-curvature.tex) and [chain](../../proofs/CondensedMatter/CM-TB-DISP-THM-001-chain-curvature.tex) companions give the full claim-specific arguments and pinned-source citations with a local display bibliography. Both source-defined Mermaid schematics are rendered and inspected. The exact-model controls include $2\pi$/sign rejection, both displacement signs, nonreal coefficients, real projection, empty support, oriented/zero reciprocal scale, actual chain eigenstate/hopping action and equal finite-grid values with unequal off-grid curvature.

This analytic tranche does not require or authorize a numerical rerun. The [retained-data gate](../tasks/ksdft2effmass/applications/periodic1d-isolated-band/curvature/capture.md) remains open; KSD's ordered coefficient/lift inventory, rounded complex data, byte/parser/execution binding, weight/representation, omitted-tail and solver/interpolation errors are not discharged. No physical effective mass, calibrated units, continuum reduction, scientific acceptance or canonical publication is asserted. No native library or numerical certificate implementation enters these exact-model modules. Existing tetrahedral tight-binding and Garrigue/DFT work remain unchanged.

Immutable source identities, original baseline, development diagnostics, selected build/tests, named reports/profile and companion/schematic renders are retained at `/private/tmp/projectkoios-bloch-curvature.NT36yt/`. Validation is [`AUD-VAL-178`](trusted-base-audit.md#aud-val-178). No dependency/toolchain change, update, owner-source mutation, new worktree, staging/commit/push, native/scientific execution, install, publication or release is performed.

<a id="aud-src-060"></a>

## `AUD-SRC-060` — Mathlib operator-reduction reuse

| Field | Value |
|---|---|
| Status / source class | `current` / pinned formal-library API qualification and direct proof reuse |
| Formal base | `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with unrelated dirty work preserved |
| Toolchain / dependency | Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`; unchanged Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` |
| Access / dirty-state limit | installed Mathlib checkout inspected read-only; exact commit matches the pin and all eight inspected tracked paths are unmodified in the bounded observation; ignored build state excluded, not a whole-library clean-tree claim |
| Existing local statements | `BG-ALIGNMENT-THM-001`, `ProjectKoios.BandGauge.Alignment.frameProjector_isHermitian`; `BG-ALIGNMENT-THM-006`, `ProjectKoios.BandGauge.Alignment.compressOperator_isHermitian` |
| Exact reuse | `Matrix.isHermitian_mul_conjTranspose_self` and `Matrix.isHermitian_conjTranspose_mul_mul` in `Mathlib/LinearAlgebra/Matrix/Hermitian.lean` |
| Change boundary | two proof bodies plus explanatory attribution; all sixteen existing frame declaration statements, names, kinds, IDs, source path and namespace preserved; no new mathematical declaration |

The [operator-reduction map](../api-maps/operator-reduction.md) records native submodule projections, explicit Frobenius/operator norms, adjoints and basis-coordinate composition, native spectral carriers and Rayleigh variational results. A Mathlib-only harness checks 21 actual declarations and derives the matrix representation of $J^*HJ$ by native `toMatrix_comp`/`toMatrix_adjoint`, without local mathematical imports. Separate controls check the exact existing public frame signatures and their direct native proofs. This verifies reuse surfaces, not every Rayleigh–Ritz residual/approximation theorem, global upstream absence or mathematical novelty.

| Inspected pinned source path | SHA-256 |
|---|---|
| `Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean` | `8acc400ea1b91844f7ab601a0ffa51fac9b53ba32d2109cb98a328d408f6a545` |
| `Mathlib/Analysis/InnerProductSpace/Rayleigh.lean` | `8e35f3072ae2549f7df0baba0c66d05f94f834a0377bc6b85983199b7e96effd` |
| `Mathlib/Analysis/InnerProductSpace/Adjoint.lean` | `dc6ac4e729854435a2698941a2c1caa6961d78a07edbaead36bcb1bd1c612bf4` |
| `Mathlib/Analysis/CStarAlgebra/Matrix.lean` | `d7408b4a35d88aa26e8534648eb275d99b20937da5a625b01613026d89089024` |
| `Mathlib/Analysis/Matrix/Normed.lean` | `1a132ab0924b1d4cc79aaf22895b8f5eab5d3d410774dc239c8b10b0c9e08993` |
| `Mathlib/Analysis/Matrix/Spectrum.lean` | `c7e4c9dbf23bfa0254fd0fb5627a736738844c188ee357f00f72e641cfac7636` |
| `Mathlib/LinearAlgebra/Matrix/ToLin.lean` | `edbd7c092fc2294541b30022ea51cd81702d2ab6109c287149a24fef2681308c` |
| `Mathlib/LinearAlgebra/Matrix/Hermitian.lean` | `9f9783f9a2a6834d6aedd5864354f0c282cd079bde8ca314c58cb364f7998b6d` |

For any rectangular complex frame, $FF^\dagger$ is Hermitian. For any Hermitian $H$ and arbitrary frame, $F^\dagger H F$ is Hermitian. Both already follow directly from the native matrix lemmas with exactly the required hypotheses; the local proof now only unfolds the established notation. No orthonormality assumption is added, no new abstract projection or norm carrier is introduced, and no supporting result is promoted into a new principal theorem. The preserved implementation author is not credited with discovery of these standard identities. Likewise, source-neutral and internal records elsewhere do not establish originality.

Literature work remains distinct: References reports native Saad PDF custody, while Ingestion transcript/proofreading and reading notes in `projectkoios-notes` remain unfinished. Neither this library check nor the supplied source hash completes that process or a canonical literature crosswalk. DFT remains deferred. No physical/runtime realization, eigensolver, numerical frame, scientific adequacy, native execution, publication, migration or canonical reference is established. See [`AUD-VAL-180`](trusted-base-audit.md#aud-val-180) for the exact validation and strict-build warning boundary.

<a id="aud-src-062"></a>

## `AUD-SRC-062` — Native retained bases and intrinsic state matrix elements

| Field | Value |
|---|---|
| Status / source class | `current` / additive native-library adaptation and existing production-interface binding |
| Source/model continuity | retained-state/subspace distinction and exact working-model identity remain `AUD-SRC-061`; no new owner-source bytes, book-reading completion or canonical reference are asserted |
| Pinned mathematics | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Lean 4.36.0 / Lake `5.0.0-src+611c117`; dependencies unchanged |
| Bounded native inspection | five selected tracked Mathlib paths below match the pin and are unmodified in this observation; read-only, ignored state excluded, not whole-library cleanliness |
| Semantic frame | original native isometry plus exact selected-range contract retained; `OrthonormalBasis` conversions, state agreement, both round trips, embedding extensionality and native retained finite-dimensionality evidence added |
| General intrinsic matrix | `operatorMatrixElements` uses the actual state pairings for a supplied total linear map, without ambient basis, finite dimension or completeness; continuity/boundedness and partial-domain correspondence are not inferred |
| Useful finite case retained | existing adjoint `retainedOperatorMatrix`, its entry identity, Gram identity and compatible coordinate-compression theorem keep their exact definitions, names, IDs and propositions |
| Existing production consumer | `BandGauge.Alignment.compressOperator_coordinateMatrix_eq_matrixElements`, `BG-ALIGNMENT-LEM-020`, binds the old coordinate API to actual model frame/basis/operator inputs; no replacement matrix/adjoint framework |
| New declarations | three constructions and eight supporting lemmas: `OPRED-FRAME-DEF-005/006`, `LEM-006`–`011`; `OPRED-REPR-DEF-003`, `LEM-006`; `BG-ALIGNMENT-LEM-020`; no principal-theorem promotion |

| Inspected immutable native source | SHA-256 / use |
|---|---|
| `Mathlib/Analysis/InnerProductSpace/PiL2.lean` | `6a94e8f22b235bd6cd978b9ccbdfa5c232c253cb079955410434a8cf527637b4`; native `OrthonormalBasis.repr`, state/basis extensionality and canonical coordinate basis |
| `Mathlib/Analysis/Normed/Operator/LinearIsometry.lean` | `236f7c0b21b9ff0197d614474891fc6367d0a9e050a31a6d42701b64b327724d`; `LinearIsometry.equivRange` and native isometric subspace inclusion |
| `Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean` | `5b1d66fbaf9c66973fccff8b904d40921da2652981eec5446de36b5b6e21705f`; finite-dimensional range of a map from a finite-dimensional domain |
| `Mathlib/Analysis/InnerProductSpace/Adjoint.lean` | `dc6ac4e729854435a2698941a2c1caa6961d78a07edbaead36bcb1bd1c612bf4`; the preserved finite linear-map adjoint and its pairing/coordinate laws |
| `Mathlib/LinearAlgebra/Matrix/ToLin.lean` | `edbd7c092fc2294541b30022ea51cd81702d2ab6109c287149a24fef2681308c`; existing matrix/synthesis/composition operations used by the retained interface and complex control |

A native orthonormal basis $b$ of $S$ has an inverse coordinate isometry into $S$; composing it with the ambient inclusion yields the original frame contract. Conversely, the frame's native equivalence to its range, transported by the exact range equality, gives a native basis of $S$. The conversions agree on every actual state and are inverse: native basis extensionality and linear-map extensionality on the canonical coordinate basis suffice. The range field contributes only a proof witness. The retained space's native finite-dimensionality follows from the finite-dimensional domain, without a finite ambient-space assumption.

The intrinsic matrix $K_{ij}=\langle\psi_i,T\psi_j\rangle$ exists for the supplied total linear $T$ in any ambient dimension. Its definition is standard state matrix-element notation, not a new projection theorem or claimed source-generalization of a published endpoint. In finite ambient space the preserved adjoint construction has precisely these entries, so matrix extensionality proves agreement. Composing that fact with the already proved compatible coordinate identity supplies the existing BandGauge consumer. A supplied finite ambient basis itself provides its native dimension instance; the old Gram proposition is not silently generalized or duplicated under a new alias.

The controls now include a genuinely proper rank-one subspace of a two-dimensional complex parent: state $i e_0$, non-real rectangular coordinates, parent matrix with diagonal $2,3$ and off-diagonal $i,-i$, and retained entry exactly $2$ through the production binding. Generic clients use intrinsic entries and retained native dimension evidence without an ambient dimension/completeness hypothesis. These are exact-model/kernel controls, not runtime data or scientific certificates.

The operator-authorized preservation policy is additive layering: retain finite-case mathematics and current consumers, retain citations/full derivations, add native adapters rather than replacing the established frame carrier, and keep workflow/upstream-intent commentary in existing task/audit documentation. No attic, `v2` facade, dead-code archive, namespace migration, old proposition change, source-publication mutation or new physical-selection claim is introduced. The original source selection and external-literature reading limits remain separate. Complete human proofs extend the existing frame/representation companion rather than inventing routine novelty dossiers. See [`AUD-VAL-182`](trusted-base-audit.md#aud-val-182).

### Science-first definition exposition

The subsequent dossier-only presentation begins with the physical retained-state sector, its orthonormal state vectors, superposition amplitudes and their normalization. The general scalar/index bookkeeping is preserved in a technical appendix rather than preceding that definition. This is a change of explanation, not of any Lean definition, proposition, ID or assumption. The normalization calculation explicitly unpacks the chosen orthonormal-frame definition; it is not presented as a new named Lean result or as a derivation of quantum postulates.

The additional point-of-use physical convention source is the read-only `ksdft2effmass` working monograph, branch `work/monograph-current-library-capabilities`, HEAD `4835e7bf9161729cc8f0537bcc13db083896a6ae`, path `docs/publications/research-monograph/chapters/quantum-states-and-operators.tex`, SHA-256 `055bcdbd47388b68466a39e6f42d88e3391f67b7c9050e4b9d0c641f2d7e5b22`. The observed path matches HEAD bytes; this is not a whole-repository clean-state claim. The cited scope is lines 27–105 on state spaces, orthonormal amplitudes, domains and expectation conventions; opening/model context was read through line 185, not the whole chapter. The local bibliography label is display metadata, not canonical References identity. This does not resume external-book processing or the stopped synthetic fixture. The complete ten existing textbook proof bodies and all formal status/selection/domain limitations remain intact. Documentation/rendering validation is [`AUD-VAL-183`](trusted-base-audit.md#aud-val-183).

<a id="aud-src-067"></a>

## `AUD-SRC-067` — Physlib units and finite Dirichlet-box binding

Status: `current`. Source class: immutable pinned-library API reuse and a derived finite physical-model binding. Authority boundary: actual dimension algebra and quantity consistency, not physical constant identity, continuum realization, runtime refinement or scientific acceptance.

Physlib is inspected read-only in the existing dependency checkout at `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, detached HEAD, under its Apache-2.0 license. All selected files match that commit's blobs and the source checkout is clean, including visible untracked files. Ignored/generated state is excluded from that clean-source observation. Lean remains 4.36.0 and Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; no dependency update, source port or external repository mutation is performed.

| Inspected owner-relative file | SHA-256 |
|---|---|
| `Physlib/Units/Dimension.lean` | `04e7e23be2bd66204d4c0ae75442c8326c63ab469afc0d4d97475a6ba0446797` |
| `Physlib/Units/Basic.lean` | `b79e7183b56d399734cff723c2516a6d3a144af97d0e34627d46bf8addc3327a` |
| `Physlib/Units/UnitDependent.lean` | `a4fa1c973b1255255be708fc34a858393e444c5cbfc24aa8a87e39092be5c476` |
| `Physlib/Units/WithDim/Basic.lean` | `f4b49bdb94fe04addb956fc6306438dbc3b8a00a63aec7cdecc0c8a9b1e91b37` |
| `Physlib/Units/WithDim/Energy.lean` | `8557edc6c1b6bf69f14b2608563c6d3f67aab7b7d402322b0857353f5b1bc48f` |
| `Physlib/Units/WithDim/Analysis.lean` | `23143625926bc76fd25ed74292ba2ea8787fce49d99c627882d8d1d82c0837be` |
| `Physlib/ClassicalMechanics/HarmonicOscillator/WithDim.lean` | `e79b3a63a5bdbdbfe949a4e010ec72128bf4af682225ec3f806f07c217d75084` |

The adopted APIs are `WithDim` with dimension-combining multiplication/division, equal-dimension `cast`, `DMul.hMul_scaleUnit`, `WithDim.div_scaleUnit`, `WithDim.cast_scaleUnit`, `HasDimension`, `Dimensionful`, `DimEnergy`, and `HasDim.scaleUnit_apply_units`. The dimensional representation is generic in a basis, but the selected quantity/conversion layer here is Physlib's LTMCT system. The analysis and oscillator files were inspected as a fixed-coordinate transport pattern, not imported or described as already proving this box's unit covariance. No new units framework, quantity carrier, coefficient field or natural-unit registry is added.

The model-specific owner is [`QuantumMechanics/Piab1d/Units.lean`](../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean), with four constructions and five supporting lemmas. Its dimension-checked $E_0=a^2/(mL^2)$ scales the existing dimensionless Dirichlet matrix. The exact physical-coordinate identity has spacing $L/(N+1)$ and native kinetic coefficient $-a^2/(2m)$ under positive length and mass. The finite realization in the owner TeX is traced separately by [`AUD-SRC-066`](source-owner-repositories.md#aud-src-066); this factorization and its covariance are derived adaptations, not printed source theorems. The action parameter represents the model's $\hbar$, but no legacy scalar constant or stored word is silently upgraded into a coherent physical quantity.

All three inputs are converted together. The two `Dimensionful` constructions evaluate every input at the same unit choice and construct the actual output consistency proof. The finite coefficient basis stays fixed; unit rescaling is not frame gauge, continuum dilation, sampling normalization or partial-domain transport. The algebraic constructors keep totalized real zero-denominator cases, while positive physical hypotheses are explicit where used. Positive length/mass are needed by the stated signed-stencil lemma; zero action and empty coordinate sets remain allowed by that identity. No normalized sine basis, completeness, error-tolerance conversion, canonical observable, runtime execution or scientific certificate follows. Complete human proofs are in the [finite units companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex); affected validation and retained diagnostics are [`AUD-VAL-194`](trusted-base-audit.md#aud-val-194).

<a id="aud-src-068"></a>

## `AUD-SRC-068` — Explicit finite sine basis and unit-aware levels

Status: `current`. Source class: inspected working-source finite sine family, an explicitly proved complexification, and immutable native-library reuse. Scope: actual finite normalization, nonzero eigenmodes, orthonormality, full complex span and unit-aware finite energy/eigen-equation bindings; not continuum realization, native decreasing-list identity, runtime refinement or scientific acceptance.

At 2026-12-13T08:57:09Z, read-only owner `/Users/eugene/repos/ksdft2effmass`, branch `docs/composite-band-exposition`, HEAD `678aa63193ca3292eeba5a39c10257f1cfa29fbc`, had 31 visible status entries with ignored state excluded. The selected `docs/publications/research-monograph/chapters/quantum-states-and-operators.tex` matches its HEAD blob and the earlier `31b2f6fefff0bdff3fb16fecc181aafdf0918411` chapter bytes from `AUD-SRC-066`: SHA-256 `77c290fafaf9cf4b169197dceb1141cf963542a5d2eaebfe49815ba5da00f3eb`. The observation does not claim that the owner repository is clean or freeze its unrelated dirty work. Lines 738–797 supply the finite sine formula, counting normalization, eigen-equation and real finite-basis assertion. No whole-chapter/external-book acceptance, source-owner mutation or producer execution is inferred.

The formal family explicitly embeds the real-valued source columns in `EuclideanSpace ℂ (Fin N)`. A label `k : Fin N` denotes source mode `k.val+1`; this excludes zero and endpoint aliases of the unchanged natural-index phase API. The old division by $2i$ is proved to give sine coefficients, not unit norm. The exact finite squared-sine sum supplies the additional $\sqrt{2/(N+1)}$ factor. Native Hermitian distinct-eigenvalue orthogonality then gives cross-mode inner products, and native linear independence plus the exact complex finrank gives full span. The complex scalar extension and empty $N=0$ basis are proved, not printed-source or physical-grid assertions. The native `OrthonormalBasis` is built from those actual proved fields; no assumed normalization, isometry or final-basis package is accepted as the result.

Mathlib is read-only at detached clean commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with Lean 4.36.0. Clean source includes visible untracked state and excludes ignored/generated state. All eight selected files below match immutable commit blobs; no dependency update, external port or package-source edit occurs.

| Inspected owner-relative file | SHA-256 |
|---|---|
| `Mathlib/Analysis/SpecialFunctions/Trigonometric/Complex.lean` | `15e116f2ce4c73558699bc96fbad9190bdee60a5a38a75afc88e91625491b788` |
| `Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean` | `85fc5b104bd61801d259dda6cf837892c30bc4b44a1b23688398476941770cf7` |
| `Mathlib/Analysis/Complex/Exponential.lean` | `11f683e2a203871c3780e5fccbf1c9537eedad13dcfa0be248d8a167ea1f933d` |
| `Mathlib/Analysis/Complex/Trigonometric.lean` | `6a6ce532c304e17bd8a717274a73a33e6c3ab2fa3076b6480074de2ae728e1c0` |
| `Mathlib/Analysis/InnerProductSpace/Spectrum.lean` | `5fa298ef8eec3b478ca1ee2b2ca8e821318c3bd51911f4ab4bee5e00deb236d7` |
| `Mathlib/Analysis/InnerProductSpace/PiL2.lean` | `6a94e8f22b235bd6cd978b9ccbdfa5c232c253cb079955410434a8cf527637b4` |
| `Mathlib/Analysis/Matrix/Hermitian.lean` | `6fe06862990b4a3c64722bf1e7f2e36e5f654e7f00b51d052447ace71ada6130` |
| `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean` | `2b8605db6e6ab3af905c1eeef5e66b3cffe59218ec0a0b7d7569e802d2271b54` |

Adopted native APIs include `Real.sin_mul_sum_cos`, integral-pi sine/cosine identities, strict cosine monotonicity, `Complex.exp_nat_mul`, `Complex.exp_mul_I`, real-to-complex trigonometric casts, `Matrix.isSymmetric_toEuclideanLin_iff`, `LinearMap.IsSymmetric.orthogonalFamily_eigenspaces`, native `Module.End.eigenspace` and `Module.End.mem_eigenspace_iff`, `Orthonormal.linearIndependent`, `LinearIndependent.span_eq_top_of_card_eq_finrank'`, `OrthonormalBasis.mk` and `OrthonormalBasis.coe_mk`. The source imports and declaration-level minimal-import evidence use these existing carriers directly, rather than creating alternate basis, eigenspace or frame abstractions.

The generic owner [`Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean`](../../ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean) contains two supporting scalar lemmas and imports Mathlib only, with an actual outside-space consumer in [`QuantumMechanics/Piab1d/SineBasis.lean`](../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean). The model owner contains four constructions, eighteen supporting lemmas and the principal finite orthonormality/full-span theorem. It reuses the unchanged phase/stencil APIs and `AUD-SRC-067` unit scale. Energy levels transform by native energy conversion when length, mass and action convert together; positive physical inputs give increasing energy coordinates. The actual extracted/complexified unit-aware matrix eigen-equation is algebraic even at zero scale.

The prescribed finite basis fixes its mathematical signs, phases and order but does not authenticate runtime columns, identify an action constant or construct the first-three-state retained frame and exact range. No continuum completeness, quadrature/physical-amplitude normalization, Hilbert-space dilation, partial-domain transport, convergence, tolerance conversion or scientific certificate follows. Local bibliography labels `MathlibFiniteSinePinned` and `KoiosFiniteSineChapterWorking` are code/working-source display metadata, not canonical References identity or accepted-reading records. Complete proofs are in the [sine-basis companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex); affected validation and retained diagnostics are [`AUD-VAL-195`](trusted-base-audit.md#aud-val-195).

<a id="aud-src-069"></a>

## `AUD-SRC-069` — Actual first-three-state retention in the eight-coordinate box

Status: `current`. Source class: fixed finite working-source control with native semantic-frame and adjoint representation binding. The target is the actual $D=8,M=3$ family/span/frame, exact projector range and finite operator identities, not an assumed endpoint package, runtime selection or continuum spectral projection.

At 2026-12-13T12:05:34Z, owner `/Users/eugene/repos/ksdft2effmass`, branch `docs/composite-band-exposition`, HEAD `678aa63193ca3292eeba5a39c10257f1cfa29fbc`, has 31 visible status entries; ignored state is excluded. The two selected files match committed blobs and the earlier observations: Appendix D (`docs/publications/research-monograph/appendices/D-particle-in-a-box-residuals.tex`, SHA-256 `9b211ecba8575a4894ff36070c737720ead5d2e4e77ef67d8a6a5ceffe2654f7`) and the quantum chapter (`docs/publications/research-monograph/chapters/quantum-states-and-operators.tex`, SHA-256 `77c290fafaf9cf4b169197dceb1141cf963542a5d2eaebfe49815ba5da00f3eb`). Appendix lines 158–223 give retention and retained/embedded compression; 258–272 give parent commutation. Chapter lines 738–797 supply the actual sine family already formalized in `AUD-SRC-068`. This bounded observation is not a whole-owner clean-state or accepted-reading claim.

[`RetainedControl.lean`](../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean) first selects the prescribed complexified source states and independently defines their actual complex span. Native `Module.Basis.span`, `orthonormal_span` and `Module.Basis.toOrthonormalBasis` produce its basis before `FiniteFrame.ofOrthonormalBasis` constructs the semantic frame. State identity, complex dimension three and properness in eight ambient coordinates are proved. Native frame representation gives the prescribed columns, identity Gram and equality of matrix synthesis with the actual embedding. `LinearMap.range_self_comp_adjoint` then supplies exact projector range. These uses are verified against pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, in `LinearAlgebra/Basis/Basic.lean`, `Analysis/InnerProductSpace/{Subspace,PiL2,Adjoint}.lean` and `Analysis/Normed/Lp/Matrix.lean`, together with the unchanged local `OperatorReduction/{FiniteFrame,FrameRepresentation}.lean` and prior sine/units APIs. No dependency or owner-source edit occurs.

The actual typed-parent readout and first-three energy diagonal use the same physical inputs/unit context. Previously proved column equations yield $HJ=JD$; actual Gram gives $J^\dagger HJ=D$; Hermitian adjoint intertwining yields $PH=HP$; compatible ambient reconstruction gives $PHP=JDJ^\dagger$. Native semantic state/operator pairings give the same retained matrix. `PIAB1D-RETAINED-THM-001` packages the exact-range commuting orthogonal-projector facts, supported by eighteen lemmas and eight constructions. Positive-scale source ordering is distinct from a native decreasing-list identity or runtime ordering. At zero scale, commutation alone is not a native spectral-measure-projector identification and frame rank three does not imply Hamiltonian rank three.

This is the source spectral oracle/control, not a novel subspace-selection method. The existing real residual APIs, physical constant/runtime words, continuum sampling/normalization/domains, numerical acceptance and observable/tolerance tests remain separate. Full proofs are in the [concrete mode-retention companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex). Local `KoiosBoxRetentionWorking` metadata is not canonical References identity or whole-work reading acceptance. Affected validation is [`AUD-VAL-196`](trusted-base-audit.md#aud-val-196); runtime scientific-certificate count remains zero.

<a id="aud-src-070"></a>

## `AUD-SRC-070` — Derived finite rectangular PiabNd on product grids

Status: `current`. Source class: operator-authorized derived finite-axis extension of proved 1D model statements, with bounded native-library and read-only runtime-design inspection. This is not a printed general-dimensional continuum theorem, an upstream contribution or a runtime refinement. The formal parent is the actual sum of coordinate-update applications of the old 1D unit-aware Dirichlet matrices, not a requested diagonalization endpoint.

The observed design owner is `/Users/eugene/repos/physkit`, branch `main`, immutable HEAD `173ba998a0cf9ce2731182893d0e2118da9b35d8`; visible source status is clean, with ignored/generated state excluded. Selected committed paths are `src/python/projectkoios/physkit/qm/piab2d/base.py`, `qm/piab2d/tise/analytical/solution.py`, `qm/piab3d/tise/analytical/solution.py` and `qm/piab2d/tise/finite_difference/model.py` under the same package prefix. The analytical evaluator docstrings at 2D lines 106–135 and 3D lines 85–112 describe additive *continuum* energies and energy-correlated tuple inventories. The finite solver at lines 241–260 uses an inverse-metric stencil sum, including an off-diagonal mixed term for oblique geometry. The diagonal-metric rectangular specialization is a design adaptation; neither this inspection nor metadata proves runtime arithmetic or source scientific validity. Exact selected hashes and committed-byte matches are retained in the private `source-identity.json`; no owner is edited or executed.

The actual formal finite 1D energy/stencil facts remain those of `AUD-SRC-067/068`, not the analytical continuum formulas above. New [`PiabNd/Rectangular.lean`](../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean) uses native dependent-product interior indices, tagged Cartesian position, actual 1D coordinate-update axis lifts and their linear-map sum. All lengths, common mass and action share one numerical unit context. Its energy-tagged level is the sum of exact finite axis levels and obeys actual consistent unit conversion. The common mass/scalar kinetic model and orthogonal Cartesian geometry are explicit model choices; oblique mixed terms are absent by scope, not proved negligible.

The generic owner [`Mathematics/Analysis/InnerProductSpace/PiL2.lean`](../../ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.lean) imports Mathlib only, has a real outside-space PiabNd consumer, and owns coefficient products, actual finite inner-product factorization, derived orthonormality and division-free coordinate-update factorization. Pinned native reuse is Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`: `Analysis/InnerProductSpace/PiL2.lean`, `Algebra/BigOperators/Ring/Finset.lean` (`Fintype.prod_sum`), `Algebra/Star/BigOperators.lean` (`star_prod`), `Logic/Function/Basic.lean` (`update_self`, `update_of_ne`), finite-independent-span/cardinality and linear-map sum APIs. Tagged addition and `LinearUnitDependent.scaleUnitLinear` come from unchanged Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. No alternate tensor/state/basis/scalar carrier is introduced.

Actual orthonormal product columns span because their finite label cardinality equals complex finrank; only then is the native basis constructed. Separating one updated factor reduces the actual axis action to the proved 1D equation, and summing those actions gives additive finite energy. No distinct total energies are assumed. Tuple order is not energy order; exact degeneracies and a lexicographic energy reversal are controlled. Physical boxes need positive lengths/counts/mass/action and nonempty axes; empty inventories and zero scales remain explicit algebraic cases, not physical endorsements. The dimension-tagged Cartesian position map is a fixed-unit readout, not a continuum coordinate or measure transport proof.

`PIABND-RECT-THM-001` states actual full-span orthonormal eigenbasis data for the independently defined finite parent. There is no native sorted spectrum or retained degeneracy-cut rule, runtime flattening/solver/parameter identity, physical action-constant binding, periodic-to-Dirichlet coercion, oblique operator, continuum sampling/domain/convergence claim or scientific certificate. Full proofs are in the [rectangular finite eigenbasis companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex); affected evidence is [`AUD-VAL-197`](trusted-base-audit.md#aud-val-197). The local `PhyskitRectangularDesignPinned` bibliography entry is display metadata, not canonical References identity or accepted whole-work reading.

<a id="aud-src-071"></a>
## AUD-SRC-071 — Same finite-well construction, full decomposition and retained reduction

The [bounded source/path crosswalk](finite-well-consolidation.md) identifies the receiving branch `v2/physlib-units` at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` and the read-only layout worktree `work/finite-matrix-layout` at observed HEAD `546c454c9597b329dc960af8d14e973ca0853d4c`. At 2026-12-13T13:59:35Z the owner had 45 visible status entries, ignored state excluded. Only the explicitly hashed untracked `DirichletProblem.lean` and `TimeEvolution.lean` working candidates are adopted; no commit-content or clean-tree claim, Git merge, other-worktree mutation, broad Mathematics migration or continuum adoption is made.

The construction is not a competing physical model. Explicit SI width/mass/action and translated-position identities connect the previous typed factory to the existing actual adopted Hamiltonian. Actual energy/normalization correspondences, native complete orthonormal-basis matrices and square unitarity prove named full reconstructions of that same 1D and rectangular parent. The original eight-node retained J is proved to contain exactly the first three columns of the same full U, and its compression uses the same adopted parent. Cartesian axis action is proved equal to the sum of existing one-dimensional adopted axis Hamiltonians. Product labels need not be energy ordered and degeneracy does not obstruct full basis orthogonality.

Native reuse is pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, especially `Module.Basis.toMatrix_apply`, `OrthonormalBasis.toMatrix_orthonormalBasis_mem_unitary` and `LinearMap.toMatrix_mulVec_repr`; Physlib remains `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The 28 adopted declarations preserve their source IDs/propositions/bodies; 32 new correspondences/constructions preserve all prior attached propositions. Source relocation follows actual module ownership, with no old-import compatibility façade. Generic product geometry and the legacy orthonormal-extension result are preserved without copying the unrelated colliding generic candidate.

These are derived finite construction/analysis/reduction correspondences, not strengthened publication statements, accepted whole-source reading, a coherent legacy-constant implementation, runtime identity, continuum realization/domain/state/measure transport, numerical/scientific validation or publication acceptance. Fresh integrated validation is `AUD-VAL-198`; older isolated receipts remain distinct. Runtime scientific-certificate count remains zero.

<a id="aud-src-072"></a>
## AUD-SRC-072 — Spectrum-independent construction and prescribed eigenbasis representation

This bounded successor operates only on the current receiving candidate in `/Users/eugene/repos/projectkoios-formal`, branch `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`. The 1,021-file baseline is checked byte/mode-identical to the final `AUD-VAL-198` inventory before edits and snapshotted privately. This is dirty working-tree provenance, not a claim that the candidate is committed. No additional source worktree content, owner mutation, package/namespace root change, dependency update or Git promotion is authorized or performed.

The exact canonical `mode`, `modeEnergy`, `mode_ne_zero` and `hamiltonianMatrix_mulVec_mode` blocks move from `DirichletProblem` to `SpectralDecomposition`, with the same namespace/binders and required open context. The unchanged Hermiticity block moves from `TimeEvolution` into construction, retaining `FM-ISW-EVOLUTION-LEM-001`. Their names, IDs, signatures and proof bodies are preserved. Three additional unchanged comparison blocks (`PIAB1D-FD-THM-002`, `PIAB1D-BOUNDARY-THM-003/004`) move from `FiniteDifference` to `Spectrum`, removing the remaining `TwistedCyclic1D` → `DirichletMatrixMode1D` → `ExponentialMode1D` import chain from construction. The real signed stencil and explicit corner constructors now import only centered-matrix foundations. The construction/parameter/rectangular-construction import closures exclude those legacy mode owners, the local scalar spectrum, normalized bases, both reconstruction owners and the new generic eigenbasis bridge. Dynamics still imports analysis explicitly for mode phases; splitting dynamics itself and generalizing retained selection remain outside this pass.

The Mathlib-only addition `ProjectKoios/Mathematics/Analysis/InnerProductSpace/Spectrum.lean`, namespace `ProjectKoios.OrthonormalBasis`, targets the native Mathlib subject file/namespace without introducing a new carrier. Pinned Mathlib is repository `https://github.com/leanprover-community/mathlib4.git`, immutable `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; the selected source is read-only, with generated ignored state excluded. Actual inspected APIs are `LinearMap.toMatrix_apply` in `LinearAlgebra/Matrix/ToLin.lean`, `linearMap_toMatrix_mul_basis_toMatrix` and `basis_toMatrix_mul_linearMap_toMatrix` in `LinearAlgebra/Matrix/Basis.lean`, and native orthonormal-basis full inversion in `Analysis/InnerProductSpace/PiL2.lean`. `LinearMap.IsSymmetric.toMatrix_eigenvectorBasis` in `Analysis/InnerProductSpace/Spectrum.lean` uses Mathlib's selected basis/inventory and is not substituted for the prescribed sine/product columns. This is bounded declaration/source inspection and compiled reuse, not a proof of global API absence or accepted whole-library reading. All dependency identities, including Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, remain unchanged.

The three new supporting lemmas derive the diagonal matrix in the prescribed native complete orthonormal eigenbasis, native coordinate-change intertwining and full reconstruction in another actual complete orthonormal basis. Two new finite-well lemmas expose actual intrinsic normalized action before matrix coordinates. Both existing same-parent reconstruction owners consume that substantive bridge; four existing intertwining/reconstruction proof bodies intentionally change, while all prior propositions and ID/name/kind/status rows remain attached unchanged. There is no symmetry requirement in the generic bridge, and repeated/complex/empty levels are permitted; this does not infer physical complex energies or supply a proper tall retained inverse. No new TeX/publication source claim, sorted spectrum, runtime certificate, continuum realization, scientific acceptance or upstream transfer is made. Targeted descendant validation is [AUD-VAL-199](trusted-base-audit.md#aud-val-199), separate from reuse of the earlier exact-tree whole-build receipt. The private packet is `/private/tmp/projectkoios-isw-proof-structure.hvooxipl/`.

<a id="aud-src-073"></a>
## AUD-SRC-073 — Algebraic basis factoring, proof reuse and finite-well presentation

The authorized three-improvement pass uses only `/Users/eugene/repos/projectkoios-formal`, branch `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`, preserving the 1,027-file dirty/untracked baseline and empty index. No owner repository, package source, dependency identity or namespace-root file is changed. The exact earlier 245-file Lean source identity remains separately recorded in `AUD-VAL-199`; this successor receives fresh affected validation in `AUD-VAL-200` rather than inheriting a false whole-build claim.

`ProjectKoios/Mathematics/LinearAlgebra/Matrix/Basis.lean`, namespace `ProjectKoios.Module.Basis`, supplies `matrix_diagonal` and `matrix_intertwining` (`MATH-EIGENBASIS-LEM-004/005`) over commutative-semiring modules and finite algebraic bases. Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is inspected read-only at `LinearAlgebra/Matrix/{ToLin,Basis}.lean`: native coordinate evaluation and basis composition support the exact weaker hypotheses. No inner product, norm, topology or field enters these two facts, and no adjoint-inverse claim follows. This is local derived algebra, not a stronger translation of a publication claim. Both actual physical intertwining lemmas consume the algebraic result directly. The three established orthonormal statements retain all names, IDs and propositions, with their first two proofs specializing the algebraic layer; orthonormality is kept for conjugate-transpose reconstruction.

The unchanged `mode_ne_zero` proposition now reuses `dirichletSineMode_ne_zero` and the actual normalization/scaling identity instead of rederiving exponential/sine positivity. No extra hypothesis or nonzero-factor cancellation is introduced. The scoped legacy cleanup covers the seven `FiniteDifference` declarations and 29 scalar `Spectrum` declarations: their docstrings begin with mathematical meaning, then explicit stable-ID metadata and declaration-specific conventions. The historical sine-convention word `normalized` is explicitly distinguished from unit norm, and unrestricted-index matrix action equations are not described as nonzero eigenvectors. All existing propositions and IDs remain attached unchanged. `cyclicCornerCoupling_isSymm` uses `lemma` consistently with its already established `PIAB1D-BOUNDARY-LEM-001` ID and lemma manifest row; no ID or mathematical result is relabeled. Other established theorem presentations are preserved rather than mass-reclassified.

The dossier reading aliases remain human-facing and unchanged. Their crosswalks add the two short algebraic names and distinguish purely algebraic coordinate steps from orthonormal inversion. No new runtime, source-reading, scientific or publication authority is asserted. The private packet `/private/tmp/projectkoios-lean-practices.g2ldvau3/` preserves the exact baseline, source/library identity, controls, statement/presentation comparison, compilation and author rereview.

<a id="aud-src-078"></a>

## `AUD-SRC-078` — Internal finite gauge-locality derivations

This records internal mathematical provenance, not a claim of literature originality or a new external-source inspection. The source is `/Users/eugene/worktrees/projectkoios-formal-parameterized-character-mixer`, branch `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus the exact preserved dirty inventory. Receiver base is `cab1641f4295c5dfad03cbe69fbc662005311946`. Only the existing variable-amplitude additions to `CharacterLocalitySeparation.lean`, `OnsiteLocality.lean` and their two exact control suites are adopted. Source and control bytes are archived with hashes in `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/fourier-locality-integration/`; mathematical/checker code and all prior declaration bodies are preserved. Dossier exposition and summary-first docstrings are documentary additions, not new Lean results.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` supplies the actual `AddChar` and matrix unitary carriers, finite-character norm/conjugation and two-sided inverse identities. Relevant native source includes `Analysis/RCLike/Basic.lean` and `LinearAlgebra/UnitaryGroup.lean`. The established local finite transform has normalized conjugated-character analysis and positive-character reconstruction. Its exact orthogonality and matrix Parseval identities are reused, as is the proved unitary spectrum-invariance wrapper. Bounded library inspection is not a proof of absence of other APIs or an upstream-acceptance claim.

Real amplitudes satisfy $c^2+s^2=1$; a nonzero product and a distinct parent pair give the exact selected coefficient $cs(b-a)$. The spectrum is a complex set, not an ordered eigenvalue list, and the support must retain zero and omit the selected character. The onsite criterion separately proves that the tail is a uniformly averaged squared matrix deviation and is positive precisely when some relative gauge $U(k)U(k_0)^\dagger$ fails to commute with the same constant parent. Gauge variation within a degenerate block may leave that parent constant. Hermiticity and nonzero retained rank are not required for the criterion; the matrix-entry sum is not divided by dimension.

These are local finite coordinate/support statements, not authenticated physical states, continuum Wannier localization, a metric cutoff, solver output or a scientific error certificate. The working-article equation reference in [the isolated history](fourier-locality-isolated-history.md#locality-val-206) remains historical motivation, not a fresh exact publication crosswalk. [AUD-HIST-009](validation-history.md#aud-hist-009) routes that history, and [AUD-VAL-230](trusted-base-audit.md#aud-val-230) owns current integrated checks. Other candidate stacks and all source-owner repositories remain untouched.

<a id="aud-src-079"></a>

## `AUD-SRC-079` — Internal compression/invariance derivations

The bounded source is the same preserved `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory, observed read-only. Receiver base is `72b98419360957af6dd175160b386e9d0c35989d`. Existing `CompressionEigenpairs.lean`, `CompressionFunctionalCalculus.lean`, the rectangular Hermitian functional-calculus helper and two exact control suites are selectively adopted. All eight signatures, presentation kinds, stable IDs and proof bodies are preserved; only the new generic owner's prospective `Mathematics/ForMathlib/Analysis/Matrix/` path and its consumer import align to `Mathematics/Analysis/Matrix/`. No legacy owner moves or forwarding facade is introduced. Incoming bytes/hashes and current documentary changes are recorded in `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/compression-invariance-integration/`.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` supplies native matrix composition, the complex Gram trace zero criterion, Hermitian spectral decomposition and `Matrix.IsHermitian.cfc_eq`; the latter realizes arbitrary real functions on finite spectra without a global continuity premise. Relevant read-only source is `Data/Matrix/Mul.lean`, `LinearAlgebra/Matrix/PosDef.lean`, `Analysis/Matrix/HermitianFunctionalCalculus.lean` and `Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Unital.lean`. The generic helper targets `Matrix.IsHermitian` in the native Hermitian-functional-calculus subject space and has a real consumer outside generic staging. Its rectangular intertwiner need not be invertible or isometric. Bounded API inspection and local reuse do not establish absence of other APIs, port readiness or upstream acceptance.

For $A=F^\dagger HF$ and $R=HF-FA$, the residual identity is algebraic for an arbitrary frame. The lifted eigenvalue-equation equivalence requires exact $F^\dagger F=I$ but neither Hermiticity nor $x\ne0$; nonzero lifts follow separately for nonzero coordinates. Hermiticity is essential to the supplied square-defect identity $F^\dagger H^2F-A^2=R^\dagger R$. For a Hermitian parent and exact orthonormal frame, zero leakage suffices for every real spectral function to commute with compression; the converse quantifies over every function and tests the square, not one occupation filter.

This is internal derived finite algebra, not an external publication transcription or originality claim. Two complete companions explain the eight existing proofs with readable aliases and exact crosswalks. No physical frame selection, chemical-potential solution, density, numerical error estimate, runtime producer identity or unbounded-domain transport is supplied. [AUD-HIST-010](validation-history.md#aud-hist-010) qualifies original candidate records 208/209, and [AUD-VAL-231](trusted-base-audit.md#aud-val-231) separates current affected/named-Audit evidence from the interrupted broader wrapper. Other candidate stacks and all original checkouts remain preserved.

<a id="aud-src-080"></a>

## `AUD-SRC-080` — Internal uniform-mesh aliasing derivation

The bounded formal source is the preserved `work/parameterized-character-mixer` checkout, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory, inspected read-only. Receiver base is `646524b2e99239a5020ef8fade0a0421a8708609`. Only `ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.lean` and its two-example exact suite are adopted. All four public names, kinds, stable IDs, signatures and construction/proof bodies remain unchanged; summary-first documentation and one complete explanatory companion are added. Incoming bytes/hashes and the preservation boundary are archived in `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/uniform-mesh-aliasing-integration/`.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is inspected read-only at `Analysis/SpecialFunctions/Trigonometric/Basic.lean`, specifically `Complex.exp_int_mul_two_pi_mul_I` and `Complex.exp_pi_mul_I`. Native complex exponentials and finite sums support the existing local BandGauge phase adapter. No replacement transform, upstream port or absence of other APIs is claimed. This is internal derived finite algebra, not a new publication transcription, literature-originality claim or accepted whole-source reading.

The convention is positive phase $\exp(2\pi i\sum_a k_aR_a)$ in dimensionless fractional reciprocal coordinates. One common positive count $N$ is used on every axis of an unshifted mesh. Adding $Nq$ changes the paired phase by an integer at $j/N$, preserving each term and hence finite complex-module synthesis without deduplicating coincident representatives. The one-dimensional zero/period pair agrees on the full mesh but has phases $1$ and $-1$ at $1/(2N)$. This is a scalar phase witness, not a Hermitian matrix or material-band example; no converse classification of all aliases, offset/anisotropic mesh, shortest representative, runtime ordering or material error bound is supplied.

[AUD-HIST-011](validation-history.md#aud-hist-011) qualifies original record 214, including its separately historical numerical reconstruction. No owner paths, input bytes, saved outputs or numerical claims are reauthenticated, replayed, extended or repaired here. Weighted lifts and later stacks remain unadopted. [AUD-VAL-232](trusted-base-audit.md#aud-val-232) owns fresh bounded compilation, controls, named reports and document inspection; it does not convert the historical calculation or symbolic controls into a scientific certificate.

<a id="aud-src-081"></a>

## `AUD-SRC-081` — Preserved weighted-lift candidate and current readiness

The bounded source is `/Users/eugene/worktrees/projectkoios-formal-parameterized-character-mixer`, branch `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its preserved dirty inventory. The untracked `WeightedMeshLift.lean` SHA-256 is `dc76c7c206079259ddaa6677ace630e30227300aca22fb0bd451dc59a4d015b3`. It was already preserved in the initial byte archive; the current bounded search of candidate Lean, tests, docs, proofs and scripts located only its two public theorem-ID comments, not a prior manifest, control suite, dossier or validation record. No historical audit ID, completion date or past acceptance is invented. Receiver base is `b16158ac688c0f9656d37b8a429e5147819c84c2`.

The exact unchanged source first typechecks against the integrated aliasing owner and pinned toolchain. Integration preserves both public names, stable IDs, kinds, signatures and proof bodies, plus the private phase-conjugation helper. New work is audit metadata, five exact validation controls and complete exposition, not public mathematics, a lift-selection algorithm or numerical reconstruction. The durable packet is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/weighted-mesh-lift-integration/`.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is inspected read-only at `Analysis/Complex/Exponential.lean` (`Complex.exp_conj`), `Algebra/BigOperators/Group/Finset/Defs.lean` (`Equiv.sum_comp`, generated additively from the displayed product lemma), and `LinearAlgebra/Matrix/ConjTranspose.lean` (sum/scalar adjoint identities). These actual native APIs and the existing positive-phase aliasing lemma support a local BandGauge composition, not a replacement calculus or an upstream port. This is internal derived algebra, not a publication transcription, accepted whole-source reading or originality claim.

The premises are separate: real weights sum to one per active original term for sampled synthesis, while an explicit bijection reverses displacements, preserves real weights and maps blocks to adjoints for Hermiticity. Signed weights are allowed; the second statement assumes neither unit sums nor involutivity. Its matrix-entry index type need not be finite: the conclusion is entrywise adjoint equality, not self-adjoint operator realization. No choice of weights, shortest representatives, flattening or pairing is constructed; no equality to another off-mesh extension or physical/runtime binding follows. [AUD-VAL-233](trusted-base-audit.md#aud-val-233) owns current readiness, kernel, control and document evidence. The original donor and other source checkouts remain untouched.

<a id="aud-src-082"></a>

## `AUD-SRC-082` — Preserved ordered-band gauge-invariance derivation

The bounded source is the preserved `work/parameterized-character-mixer` checkout, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory, observed read-only. Receiver base is `2eb5b3641e47a0d7ed3db3cd1a612c11408bbb06`. Only `ProjectKoios/CondensedMatter/Bloch/BandSpectrum.lean`, its three-example exact suite and literal supplied manifest rows are adopted. All public names, IDs, kinds, signatures and construction/proof bodies are preserved. Source docstrings, architecture and a complete explanatory companion add no new mathematics. The durable packet is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/ordered-band-integration/`.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is inspected read-only at `Analysis/Matrix/Spectrum.lean` (`eigenvalues₀`, its antitone order, sorted characteristic roots and `eigenvalues_eq_eigenvalues_iff`) and `LinearAlgebra/Matrix/Charpoly/Basic.lean` (`charpoly_mul_comm`). These native results turn cyclic characteristic-polynomial invariance under exact square-unitary conjugation into equality of the complete descending arrays, retaining repeated levels. The sample type itself is arbitrary, without finiteness, topology or smoothness premises; the matrix index type is finite. The same cardinality reindexing is used on both sides and does not change physical labels or the native descending order.

The intended semantic target is PhyslibAlpha, proposed `PhyslibAlpha/CondensedMatter/Bloch/BandSpectrum.lean`, namespace `CondensedMatter.Bloch`; local source remains under `ProjectKoios`. This describes prospective subject placement, not an existing upstream file, port, submission or acceptance. It does not adopt another dependency, fabricate a spectral API or imply source-reading acceptance.

The right-coordinate convention is $U(k)^\dagger H(k)U(k)$ on the same supplied samples and represented operator. Constant references cancel only within each field's two-sample difference, even when the two fields use different constants. This neither identifies absolute energy zeros nor permits a fitted shift/gauge to repair aligned operator or observable errors. No changed retained projector, independently constructed interpolation, eigenvector tracking, band differentiability, runtime correspondence or physical parent fidelity is proved. [AUD-HIST-012](validation-history.md#aud-hist-012) qualifies original 213, including its separately historical saved-data check, which is not reread, reauthenticated, replayed, extended or repaired. [AUD-VAL-234](trusted-base-audit.md#aud-val-234) owns current bounded formal evidence; thermal and optimization work remain unadopted.

<a id="aud-src-083"></a>

## `AUD-SRC-083` — Preserved independent-mode occupation derivation

The bounded internal source is the read-only `work/parameterized-character-mixer` checkout, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified preserved dirty inventory. Receiver base is `059942f7db6ef8699dcd2946bbde5b8b04931549`. Only `ProjectKoios/CondensedMatter/QuasiLocal/FermiDirac.lean`, five exact controls and ten supplied manifest rows are adopted; all public/private names, kinds, signatures, proof/construction bodies and ten public IDs are preserved. Original owner/control SHA-256s are `fcad73b254051576759b5ade8c45c9b07c6d316b509416eb3cef84c4046bae2f` and `2823dd2d0b4422a9abf18e33f504536311bcf55647a33df950361dd30c29e464`. Documentation and a full companion explain the existing finite model without new public mathematics or a chemical-potential algorithm.

Pinned Physlib/PhyslibAlpha commit `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` is clean. Bounded inspection covers all of `PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean` and `Physlib/Thermodynamics/Temperature/Basic.lean`, and the structure/coercion/positivity block at lines 45–91 of `Physlib/StatisticalMechanics/BoltzmannConstant.lean`. The local proof reuses `grandCanonicalState`, `gibbsFunctional_apply`, diagonal weights/partition and `Temperature.β_toReal`; it does not duplicate the native state. Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, `Mathlib/Algebra/BigOperators/Ring/Finset.lean` lines 300–317 supplies the exact `Fintype.prod_sum` identity. Exact hashes and inspected limits are in the durable `fermi-dirac-integration/native-source-identity.json`. These are bounded software-source observations, not whole-library or accepted publication reading; a publication cited by native documentation is not independently consulted here.

The model assumes additive diagonal energy/number on all binary configurations. Finite distributivity factors the partition and the numerator with one altered factor; strictly positive real exponentials justify cancellation. The empty inventory has one configuration. Algebraic identities allow arbitrary real inverse temperature, whereas the retained physical-temperature guard is positive absolute temperature; the rewrite does not use that guard, and total division at zero is not a thermal limit. Inputs share energy conventions without a conversion theorem. The prospective semantic target is an independent-mode extension of `PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean`, namespace `CondensedMatter.QuasiLocal`, not an upstream contribution or accepted port.

[AUD-HIST-013](validation-history.md#aud-hist-013) qualifies original 210; [AUD-VAL-235](trusted-base-audit.md#aud-val-235) owns current bounded evidence. Private helpers remain private and receive no public IDs. No interacting/CAR derivation, fixed-number conditioning, spin/momentum/mesh normalization, chemical-potential selection, thermal-density covariance, material binding or runtime/scientific certificate is inferred. Neighboring candidates 211/212 and later optimization work remain separate.

<a id="aud-src-084"></a>

## `AUD-SRC-084` — Preserved finite chemical-potential derivation

The read-only donor is `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact preserved dirty inventory. Receiver base is `190af7c5735c1409bb9ea566e15353d32c0d2f4b`. Only `CondensedMatter/QuasiLocal/ChemicalPotential.lean`, five controls and five supplied manifest rows are adopted, preserving all ten source declarations, five public IDs and private visibility. Original owner/control SHA-256s are `b2a7895da5981452caf6b507ddedb6505912b63c7924bf36262bc5a1a073e5c5` and `0819bc51fef2b0e5d638fb4cd460d3ab31d9733bdaa70f7f094cf29ccbd604ba`. New exposition changes no proposition or proof; a documentary weight-premise edge clarifies strict range bounds.

The current FermiDirac parent is reused unchanged. Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` inspection covers `Topology/Order/IntermediateValue.lean` lines 150–189, `Analysis/SpecialFunctions/Exp.lean` lines 184–241 and `Order/Filter/AtTopBot/Field.lean` lines 118–165. Pinned Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, `Thermodynamics/Temperature/Basic.lean` lines 47–97 supplies `Temperature.beta_pos`, reusing the earlier full-module observation at unchanged bytes. Critical full API types, including `intermediate_value_univ`, finite-sum limits, affine-filter signs and temperature positivity, are compiled. Exact hashes/scope are in `chemical-potential-integration/native-source-identity.json` in the durable consolidation archive. This is bounded software-source inspection, not accepted publication or whole-library reading; no external material owner is accessed.

The same real chemical potential varies across fixed supplied finite energies. Capacity is the sum of nonnegative weights, not a normalization; an interior real target implies positive capacity. Individual zero weights are allowed, while neither finite endpoint is attained. Native positive temperature gives positive inverse temperature; this is not a zero-temperature limit. Only unit weights recover the existing native total-number expectation. Intended semantic placement is a local finite independent-mode application of `PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean`, namespace `CondensedMatter.QuasiLocal`, not an upstream contribution or accepted port. [AUD-HIST-014](validation-history.md#aud-hist-014) qualifies original 211 and [AUD-VAL-236](trusted-base-audit.md#aud-val-236) owns current bounded evidence. Numerical root-finding, effective bracket selection, material/spin/mesh normalization and thermal-density covariance remain separate.

<a id="aud-src-085"></a>

## `AUD-SRC-085` — Preserved joint thermal-trace covariance

Read-only donor: `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus verified preserved dirty inventory. Receiver base: `d26c9442c5d3d9ed9395d3c5f6f1c3b6d4fa13fb`. Only `CondensedMatter/Bloch/ThermalDensity.lean`, three exact controls and seven supplied manifest rows are adopted, preserving all names, IDs, kinds, signatures and bodies. The already-adopted generic HermitianFunctionalCalculus import is mapped from donor ForMathlib placement to its current semantic path; no generic owner is moved or duplicated. Original owner/control SHA-256s are `5669a8ad699d1aeecdfb5dc0ca90ab506e481c5641e261af6103ee62bf03a227` and `4af6b0467f04d61952bd6ac03814e25f15ff55583f9efc0f23afc0c98e7683e3`. New documentation/companion adds no mathematics and explicitly includes nonnegative weights in the final schematic premise.

The adopted rectangular Hermitian intertwining owner is inspected in full and reused unchanged, alongside the existing FermiDirac/ChemicalPotential parent. Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` inspection covers `Analysis/Matrix/HermitianFunctionalCalculus.lean` lines 104–160, `LinearAlgebra/Matrix/Trace.lean` lines 143–165 and `Data/Fintype/BigOperators.lean` lines 267–288. Full critical API types are compiled: spectral CFC representation, cyclic trace, product-index sum, local intertwining and scalar/common unique-root contracts. Exact hashes/scope are in `thermal-density-integration/native-source-identity.json` under the durable consolidation archive. This is bounded software-source inspection, not accepted publication or whole-library reading. No external material owner is accessed.

The right convention is $U_k^\dagger H_kU_k$ and $U_k^\dagger D_kU_k$ on the same represented fiber. Occupation is one-particle spectral occupation, not normalized many-body Gibbs data. The trace identity is complex for arbitrary supplied observables; its mesh wrapper takes the real part. Signed real weights and arbitrary real inverse temperature/chemical potential are allowed in covariance, whereas the common-root theorem needs positive absolute temperature, nonnegative weights and an interior target. Capacity repeats each fiber weight over all its eigenmodes. The unpaired control is a rank-one matrix-trace witness, not finite-temperature Fermi data.

Prospective semantic ownership is a proposed `PhyslibAlpha/CondensedMatter/Bloch/ThermalDensity.lean`, namespace `CondensedMatter.Bloch`, not an existing API, contribution or accepted port. [AUD-HIST-015](validation-history.md#aud-hist-015) preserves original 212 and its nonpassing aggregate Audit; [AUD-VAL-237](trusted-base-audit.md#aud-val-237) owns fresh complete named replay and bounded checks. No real-space observable/embedding, changed retained subspace, independent interpolant fidelity, truncation, material normalization, numerical root, runtime or scientific certification follows.

<a id="aud-src-086"></a>

## `AUD-SRC-086` — Frozen-window selector output and dual certificate

Read-only runtime owner: `/Users/eugene/repos/projectkoios-operator-reduction`, branch `main`, commit `8d0ef5ee92f703685b7093ac5feee654a5be5711`. The selected callable is `FrozenOuterWindowSelector.execute`, `python/src/projectkoios/operators/reduction/outer_window/selection.py`, SHA256 `7d998755340de510c6de2656cb306884de5ff37cc212f99edf4bbd18925aaf7e`. All inspected Python source bytes match that commit. The manuscript has uncommitted edits and `python/test/.gitkeep` is untracked; those facts do not qualify the dirty manuscript as committed source. No runtime-owner file, dependency or production API is changed.

The input is the existing KSD-authored `calculations/finite_complex_rankN/wannier_validation/research_protocol/fixtures/frozen-window-rank-three/fixture.json`, SHA256 `10925dfe6b58e9b1482bfc8463dffee5c46080fab89575a952aae86c12dd8852`. KSD remains on `docs/composite-band-exposition`, HEAD `678aa63193ca3292eeba5a39c10257f1cfa29fbc`, with extensive unrelated dirty/untracked state; that HEAD alone does not authenticate the fixture. Only its exact observed bytes and the declared synthetic basis/order are used. No KSD owner file is written, no staged numerical-selector result is inferred from the earlier exact fixture replay, and the prior pointwise initialization evidence is a separate case.

The authorized private plan freezes two local calls before capture: ambient/window/retained dimensions $5/4/3$, gapped weights $3/4,1/4$, tied weights $1/2,1/2$, squared raw-Gram budget $2^{-72}$ and combined score budget $2^{-36}$. The existing selector is called through its supplied-backend interface with one direct `numpy.linalg.eigh` call per case, Python 3.14.6 and NumPy 2.5.1. There is no output repair, eigenvector replacement, retry or tolerance retuning. The actually executed adapter is preserved privately at `/private/tmp/koios-frozen-selection.6Mk3G3/capture.py`, SHA256 `9238cd1c8e69f8170f8bc71f994744b171150a93d9f979b908d1b04f663e375b`; its capture receipt SHA256 is `a9885e2c70a837231c39267452c01379d95c7c0e5ca1ca31c0b0cb1740e82065`. The later shipped opt-in adapter adds explicit CLI/read-only guards; it is not falsely identified as the byte-identical executed adapter.

Both actual coefficient returns are 192-byte row-major little-endian binary64 complex snapshots. Gapped SHA256: `cfed9554e7270770aa7a2bef15105895fd9920ab5e127cc3329bfd8e61faf599`; tied SHA256: `0ebe8961d8bb27823166f9c59189600b60728172784c064786d292d0f804ea9d`. Exact rational replay identifies the gapped selected projector score and dual upper bound as $21/8$, and the tied values as $9/4$. The gapped raw Gram is not exactly identity; its nonzero defect is charged, not silently promoted to an exact frame. The auxiliary projector represents the exact decoded-column range and never replaces the output payload. Eigenvalue estimates and reported gaps are diagnostics, not certificate premises. These are private local engineering captures, not retained publication/material evidence or a new runtime scientific certificate.

Pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` supplies `CStarAlgebra.nonneg_iff_eq_star_mul_self` in `Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean:380`, semidefinite congruence/trace in `LinearAlgebra/Matrix/PosDef.lean`, cyclic trace in `LinearAlgebra/Matrix/Trace.lean`, and product/rank bounds in `LinearAlgebra/Matrix/Rank.lean`. Their actual types are consumed by the compiling proofs. The existing generic matrix Ky Fan module adds three supporting dual-trace lemmas; all seven earlier public types, universe parameters and axiom lists match the compiled baseline, and all earlier declaration bodies are source-literal preserved. No new staging module, forwarding facade, physics carrier or upstream port is introduced. The real new consumer is the Koios `Numerics/Certificates/FrozenSelection.lean` checker, reusing unchanged complex-word/FloatLib semantics.

The certificate recomputes $Z=B^\dagger(\sum_jw_jN_j)B$ and independently checks all finite words, outer Gram, neighbor projector equations, nonnegative exact rational weights, range witnesses and budgets. $WC=I$ and $CW=P=P^\dagger$ prove exact rank/range/projector feasibility. A checked decomposition $Z=tI+R^\dagger R-S^\dagger S$ bounds every rank-$r$ projector score by $U=rt+\operatorname{Re}\operatorname{tr}(R^\dagger R)$. Acceptance charges $|v-L|+(U-L)$, not merely a numerical gap. The shipped proposal tool is intentionally restricted to diagonal positive column Grams for these controls; the independent checker is not. [AUD-VAL-239](trusted-base-audit.md#aud-val-239) owns current proof/control evidence. Producer authentication, arbitrary SVD/eigensolver refinement, general cutoff-gap uniqueness, physical basis/window identity, coupled convergence and scientific/publication acceptance remain outside this claim.
