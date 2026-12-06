# Garrigue2018 scalar UCP: assumptions and pinned-library map

**Status:** statement/assumption map with later audited global Sobolev/localization support
(section 8), ordinary weak-local Sobolev/guarded-equation support (section 9), and a source-facing
weighted-finiteness analytic slice (section 10), now completed to the opening equivalence
(section 11). Later sections prove the selected real-V n>2 positive-measure mass implication
(section 24) and selected ordinary weak-H² Lemma 2.2(ii) derivative-mass transfer (section 25).
No Garrigue UCP theorem is implemented. The initial map's scratch evidence
is historical and distinct from the later public lemmas. Dependencies are unchanged.
Csirik2026b remains an inspection reference, not a code dependency or source for translated proofs.
Source identity and ownership limits are recorded in
[`AUD-SRC-036`](../audit/source-literature.md#aud-src-036).

**Role and documentation ownership:** Garrigue work targets analytic foundations for UCP and
nonvanishing, not a replacement HK1964 argument or another conditional HK wrapper. This is a
supplementary source/assumption index, not a substitute for an owning Lean module docstring.
`Analysis/UniqueContinuation/Garrigue.lean` now owns the proved opening equivalence of §2 Step 2
(sections 10–11). It is not an empty roadmap/re-export module and does not claim the unfinished
Carleman or UCP endpoints.
The historical HK and reusable/concrete dependency boundaries are fixed in the
[conventions](../conventions.md#historical-hk-and-reusable-analytic-foundations).

## 1. Authority, identities, and inspection scope

The mathematical authority is Louis Garrigue, *Unique continuation for many-body Schrödinger
operators and the Hohenberg-Kohn theorem*, Mathematical Physics, Analysis and Geometry 21,
article 27 (2018), DOI [`10.1007/s11040-018-9287-z`](https://doi.org/10.1007/s11040-018-9287-z),
**corrected arXiv:1804.07564v7**, submitted 29 January 2019:

- Theorem 1.1 and equations (1)–(2), §§1.1–1.2, pp. 2–3: fractional potential bound and UCP.
- Corollary 1.2 and equations (3)–(5), §1.2, p. 3: many-body potential lifting.
- Theorem 1.3 and its proof, §1.3, p. 4: non-strict comparisons, common ground state, and HK.
- Proposition 2.1 and Lemma 2.2, §2, Steps 1–2, pp. 5–6: density-point reduction and weighted
  derivative control. Proposition 2.1 adapts de Figueiredo–Gossez [3, Proposition 3].
- Equations (7)–(8), §2, Step 3, pp. 6–7, and correction footnote 1, p. 7: the corrected weight
  and Carleman estimate imported from Garrigue's sequel [8, Corollary 1.2].
- §2, Step 4, pp. 7–8: absorption and propagation; propagation is attributed to Reed–Simon [26].
- §3, equation (9), pp. 8–9: coordinate/Fourier lifting and the Sobolev/truncation argument,
  with Kato [14] and Lieb–Loss [23] cited at its use.

The selected ten-page PDF is 179967 bytes, SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.
The version choice does not rename the work Garrigue2019. The existing source account and
agent-proofread draft transcript were used as reading aids; human acceptance and References-owned
canonical identity remain unresolved. No full transcript, source image, or PDF is copied here.
The sequel now has a **bounded statement/proof spot-check**, not a complete proof audit or Lean
implementation; [section 17](#17-cited-proof-sources-and-version-sensitive-intake) records the
preprint/published numbering, version differences, reading coverage and remaining source-access gates.

Inspected local foundation:

| Component | Identity |
|---|---|
| Formal base | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with the pre-existing dirty source tree retained |
| Lean / Lake | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117` |
| Mathlib | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` |
| Physlib, including Alpha and QuantumInfo | `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` |
| `lean-toolchain` SHA-256 | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` SHA-256 | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |
| Inspection-only PF source | `xyzw/pf_ucp`, commit `410eddcde2c9d2ca326649be46898f53dd4ebba1`; not added to Lake or compiled |

The following tables distinguish an API's **availability** from its **fit**. Names were checked
against the pinned source and in a scratch Lean importer. A matching name does not supply an
unstated regularity, finite-integral, coordinate, operator-domain, or physical-model hypothesis.
Negative findings are bounded searches of the pinned Mathlib, Physlib, and PhyslibAlpha source;
they are not claims that no indirect proof is possible.

## 2. First mathematical target and source-to-target delta

The first target is **scalar, three-dimensional, photon-free Coulomb UCP**, not the full
arbitrary-dimension/general-interaction Garrigue theorem. Freeze the following mathematical scope
before creating the corresponding public Lean declaration:

- Positive integer particle count `N`; configurations `X = (x₁, …, x_N)` in `(ℝ³)ᴺ`.
- Fixed repulsive coupling `κ ≥ 0` and real external potential `v = v₀ + v∞` a.e., with
  `v₀ ∈ L^(5/2)(ℝ³)` and `v∞ ∈ L∞(ℝ³)`. The fixed exponent `5/2` is an explicit specialization,
  not a replacement for all `p > 2` or for the source's local form-smallness class.
- The source kinetic convention `−∑ᵢ Δᵢ`. There is no photon field or external vector potential.
- A scalar complex `L²` wavefunction `Ψ`, nonzero as an `L²` class, with `H²loc` regularity,
  solving `−ΔΨ + (V − E)Ψ = 0` distributionally, for a real energy `E`, where

  \[
  V(X)=\sum_{i=1}^{N}v(x_i)+\kappa\sum_{1\le i<j\le N}\|x_i-x_j\|^{-1}.
  \]

- Desired conclusion: `Ψ(X) ≠ 0` for Lebesgue-a.e. configuration `X`.

The stronger positive-measure/infinite-order alternatives of Corollary 1.2 are the intended proof
route, not extra inputs assuming this conclusion. This analytic target needs no normalization,
minimizer existence, nondegeneracy, antisymmetry, spin, ray quotient, or density. Their concrete
bindings belong to the subsequent HK application. Arbitrary scalar eigenfunctions in the stated
class are the intended scope, not only ground states. The source's zero-energy formulation can
be reached by replacing `v` by `v − E/N`; prove this bounded-shift identity using `N > 0`, rather
than silently omitting the eigenvalue.

The use of a global `L^(5/2) + L∞` potential and an `L²` solution deliberately narrows the paper's
local analytic theorem. The implemented weak `H²loc` predicate (section 9) uses actual local L²
representatives of ordinary-distribution first and mixed second derivatives, not a competing
wavefunction quotient. Global Bessel H² implies that weak-local predicate. The converse
compact-cutoff Bessel characterization and any physical-domain realization remain proof
obligations; this map does not silently equate global `H²` with local `H²`.

The Coulomb representative can be assigned an arbitrary value on collision configurations;
Lean's totalized inverse gives zero there. Prove collision sets null and prove a.e. invariance
before using that convention. This is not a physical regularization. The scalar Garrigue route
works on the full Euclidean space with its locally integrable potential; it need not inherit the
PF proof's collision-free-domain architecture.

The printed discrepancy `p > max(2d/3)` versus `p > max(2d/3, 2)` remains a source issue. At
`d = 3`, both thresholds equal `2`, so `p = 5/2` avoids this ambiguity without correcting the
printed general-d theorem. No existing HK1964 declaration or ID is relabelled as Garrigue.

## 3. Dependency map

Two precise analytic statements drive the gaps below. With `n = 3N` and `W = V − E`, source
Theorem 1.1, equation (1), requires some `δ > 0` and a sufficiently small positive
`ε_(δ,n)` such that, for every `R > 0`, a finite `c_R ≥ 0` satisfies

\[
 \int_{B_R}|W|^2|u|^2
 \le \epsilon_{\delta,n}\|(-\Delta)^{3/4-\delta}u\|_{L^2(\mathbb R^n)}^2
       +c_R\|u\|_{L^2(\mathbb R^n)}^2
 \qquad (u\in H^2(\mathbb R^n)).
\]

The multiplier-lifting work must **derive** this bound from the selected potentials. It is not
to be inserted as an unresolved extra hypothesis in a claimed Coulomb UCP endpoint.

The corrected weight and imported Carleman inequality are source equations (7)–(8), §2,
Step 3, pp. 6–7, attributed there to the sequel [8, Corollary 1.2]:

\[
 \phi(x)=-\ln|x|+(-\ln|x|)^{-1/2},
 \qquad
 \tau^{3/2-2s}
 \big\|(-\Delta)^{(1-\xi)s}(e^{\tau\phi}u)\big\|_{L^2(\mathbb R^n)}
 \le \kappa_{\xi,n}\big\|e^{\tau\phi}\Delta u\big\|_{L^2(B_1)}.
\]

For each `ξ > 0`, the estimate supplies constants `κ_(ξ,n)` and `τ₀ ≥ 1`, with `0 ≤ s ≤ 1`,
`τ ≥ τ₀` and `u ∈ C∞c(B₁ ∖ {0}, ℂ)`. The subscripted Carleman constant is distinct from the
fixed Coulomb coupling `κ`. The uses `s = 3/4`, `ξ = 4δ/3`, and `s = 0` have different roles
in source Step 4: potential absorption and forcing local vanishing. No checked declaration for
this inequality is available from this pass.

Solid arrows show **mathematical obligations**, not already implemented import edges. The two HK
inputs below remain outside the selected analytic target.

```mermaid
flowchart TD
    potential["One-body potential class and Coulomb local integrability"]
    fractional["Fractional scalar Sobolev estimate and small-tail truncation"]
    lifting["Coordinate/Fourier lifting to dimension 3N"]
    form["Squared-potential bound of source equation 1"]
    local["Local Sobolev calculus, cutoffs, weak PDE and local energy"]
    density["Density-point reduction to an infinite-order zero"]
    weighted["Weighted gradient/Laplacian control and puncture removal"]
    carleman["Corrected fractional Carleman inequality, source equation 8"]
    ucp["Absorption, local vanishing and propagation"]
    nonzero["Nonzero scalar eigenfunction is nonzero a.e."]
    common["Concrete non-strict variational common-ground-state binding"]
    domains["Concrete operator domains, density pairing and coordinates"]
    hk["Existing shared-eigenstate cancellation and separated-coordinate rigidity"]
    potential --> fractional
    fractional --> lifting
    lifting --> form
    form --> density
    local --> density
    density --> weighted
    local --> weighted
    form --> ucp
    weighted --> ucp
    carleman --> ucp
    ucp --> nonzero
    nonzero --> hk
    common --> hk
    domains --> hk
```

### A. Carriers, weak equations, and localization

| Obligation | Exact pinned APIs | Fit and residual work |
|---|---|---|
| Adopted scalar state and global Sobolev regularity | Physlib `QuantumMechanics.SpaceDHilbertSpace`, `SpaceDHilbertSpace.SobolevSubmodule`, `mem_sobolevSubmodule_iff`, `SobolevSubmodule.antitone`, `SobolevSubmodule.dense`, `schwartzSubmodule_le_sobolevSubmodule` | Available. Use the existing `L²` quotient on `Space (3*N)`. Sobolev density in `L²` is **not** graph-norm density of smooth functions in `H²`. |
| Distributional derivative representatives | Mathlib `TemperedDistribution.MemSobolev.lineDerivOp`, `.laplacian`, `memSobolev_zero_iff`; `MeasureTheory.Lp.ker_toTemperedDistributionCLM_eq_bot` | Available. Scratch contracts checked `H² → H¹` for each distributional directional derivative and `H² → L²` representation of the distributional Laplacian. These are global statements, not local product/weak-equation estimates. |
| Rough local potential and distributional PDE | Mathlib `Distribution.ofFun`, `Distribution.ofFun_apply`, `Distribution.ofFun_injective`, `Distribution.lineDerivOp_apply_apply` | Available on open sets and locally integrable functions, including complex-valued functions with real test functions. Section 9 proves the local L²-by-L² product guard, ordinary weak trace/cutoff rules and transport of complex L² tempered derivatives through real compact tests. The converse weak-local/compact-cutoff Bessel characterization and physical-domain regularity remain open. Do not assume rough `V` is a smooth tempered multiplier. |
| Smooth cutoffs | Mathlib `ContDiffBump.contDiff`, `.one_of_mem_closedBall`, `.hasCompactSupport` | Available. The later foundation milestone proves weak product rules on arbitrary tempered distributions and global H² preservation for Schwartz multipliers (section 8). Section 9 also proves ordinary weak H²-local cutoff stability. Scaled derivative bounds, the converse local weak/Bessel equivalence and annular approximation remain to be assembled/proved. Cutoff existence alone proves none of those estimates. |
| Integration by parts | Mathlib root declaration `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` | Available for actual classical derivatives with all three product integrability premises. It is **not** already a weak-`H¹loc` testing theorem for `η² conjugate Ψ`; the approximation/weak calculus bridge is missing. |

Source files: Physlib
`Physlib/QuantumMechanics/HilbertSpaces/SpaceD/{Basic,SobolevSubmodule}.lean`;
Mathlib `Mathlib/Analysis/Distribution/{Sobolev,Distribution,TemperedDistribution}.lean`,
`Mathlib/Analysis/Calculus/BumpFunction/{Basic,InnerProduct}.lean`, and
`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`.

### B. Potential bounds and scalar Sobolev estimates

| Obligation | Exact pinned APIs | Fit and residual work |
|---|---|---|
| Coulomb local `L^p` input | Mathlib `MeasureTheory.integrableOn_ball_of_norm_le_rpow`, `locallyIntegrable_of_norm_le_rpow`, `integrable_norm_rpow_iff` | A scratch contract proves `MemLp (fun x : Space 3 => ‖x‖⁻¹) (ENNReal.ofReal (5/2)) (volume.restrict (ball 0 R))` for every real `R`. Another checks local integrability of `‖x‖^(-5/2)`. Translation, coupling, pair-coordinate composition, and the full global `L^(5/2)+L∞` decomposition are not supplied by these checks. |
| Classical Sobolev inequality | Mathlib `MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq_inner`, `eLpNorm_le_eLpNorm_fderiv_of_le` | Available for `C¹` functions with compact/bounded support. A scratch contract specializes the former to `Space 3 → ℂ`, derivative exponent `2`, output exponent `6`. It is neither a weak Sobolev completion theorem nor the required fractional embedding. |
| Fractional derivative representation | Mathlib `TemperedDistribution.memSobolev_iff_exists_smulLeftCLM_fourier`, `MemSobolev.mono`, `MemSobolev.fourierMultiplierCLM_of_bounded`, `laplacian_eq_fourierMultiplierCLM` | Available Fourier/Bessel infrastructure. A homogeneous fractional-Laplacian domain/multiplier and the required fractional Sobolev **norm estimate** were not located. A formal Fourier multiplier expression is not a domain or norm bound. |
| Hölder and small tails | Mathlib `MeasureTheory.MemLp.mul`, `MemLp.eLpNorm_indicator_le`, `tendsto_integral_of_dominated_convergence` | Available ingredients. Prove indicator measurability, finite local `Lp` norms, tail convergence, correct exponent arithmetic and support transfer. The source's strict `< M`/`> M` split omits the level set; an independent proof must use a complete partition, such as `≤ M`/`> M`, and disclose this local correction rather than changing the source account. |
| From `Lp` data to arbitrary small relative multiplier bound | Source §3, p. 9; no ready matching pinned declaration located | Missing composed result. Neither totalized integrals nor integer-order Sobolev inequalities discharge the fractional bound required by Theorem 1.1. |

Source files: Mathlib `Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean`,
`Mathlib/MeasureTheory/Function/L1Space/Integrable.lean`,
`Mathlib/Analysis/FunctionalSpaces/{SobolevInequality,BesselPotentialSpace}.lean`,
`Mathlib/MeasureTheory/Function/{LpSeminorm/CompareExp,UniformIntegrable}.lean`, and
`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`.

One concrete fractional subgoal can be selected with `δ = 1/8`. Then the fractional-Laplacian
exponent is `3/4 − δ = 5/8`, corresponding to Sobolev regularity order `5/4`. The squared norm's
quadratic-form operator is `(-Δ)^(3/2 − 2δ) = (-Δ)^(5/4)`, not a differential operator of order
`5/4`. The three-dimensional critical Sobolev estimate would be

\[
 \|u\|_{12}^{2}\le C\|(-\Delta)^{5/8}u\|_{2}^{2}.
\]

With Hölder exponents `6/5` and `6`, this controls `|v|² |u|²` when the local potential tail is
in `L^(12/5)`. Our fixed `L^(5/2)` input can be lowered to that exponent on a finite-measure ball.
This is an explicit **unproved subgoal**, not a library theorem discovered in the search.
The available classical `H¹ → L⁶` estimate cannot simply be renamed as this fractional estimate.
The final configuration-space Carleman constant and the admissible smallness still depend on `N`.

### C. Configuration lifting and positive-measure UCP

| Obligation | Exact pinned APIs / source locator | Fit and residual work |
|---|---|---|
| Product coordinates, volume and a.e. transfer | Physlib `Space.basis`, `Space.finrank_eq_dim`; Mathlib `LinearIsometryEquiv.measurePreserving`, `MeasureTheory.measurePreserving_piFinSuccAbove`, `integral_prod` | Available ingredients. Construct and prove the actual flattening/product-volume identification; transport weak derivatives, coordinate Sobolev norms and collision-null sets. A homeomorphism or raw function-space equivalence is not a measure/derivative bridge. Ordinary finite-function sup norms must not replace Euclidean configuration norms. |
| Many-body multiplier lifting | Garrigue §3, p. 8, equation (9) and the following inequalities | Missing composed result. External and pair terms require one-coordinate slicing, translated relative coordinates, justified Fubini/Tonelli and partial/full Fourier comparison. No assertion that an `N`-body potential is in a globally integrable `Lp` class merely because its one-body summands are. |
| Density points | Mathlib `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div` | Available. It gives density ratios, **not** infinite-order vanishing of a PDE solution. Establish the appropriate set measurability, nonzero restricted measure, ball conventions and representative independence. |
| Small relative `|V|` bound and local energy | Garrigue §2, Proposition 2.1 and Lemma 2.2 | Missing scalar PDE estimates/bridges. The square-root operator-monotonicity step in the paper is not supplied by the generic Fourier/Bessel names above. A direct scalar derivation must be proved if used instead. |
| Positive-measure zero → infinite-order zero | Garrigue §2, Step 1; de Figueiredo–Gossez [3, Proposition 3] with Garrigue's stated assumption adaptation | No matching pinned PDE theorem located. Needs the density-point argument and the proved local energy/Sobolev estimates; analyticity of the solution must not be invented. |
| Weighted derivatives and puncture removal | Garrigue Lemma 2.2 and §2, Steps 2–4 | Missing. Establish the weighted integral finiteness, derivative decay, cutoff errors, and the order of limits. Smooth compact support away from zero is the initial Carleman domain; `ηΨ` does not automatically belong to it. |
| Corrected fractional Carleman estimate | Garrigue equation (8), imported from sequel [8, Corollary 1.2] | No matching pinned result located. Inspect the sequel's exact statement/proof before implementing; do not import it as an unproved scientific axiom or replace it by the PF theorem's background package. |
| Absorption and propagation | Garrigue §2, Step 4; Reed–Simon [26] at the propagation step | Missing composed result. Constants must be positive/finite and independent of the large weight parameter where used. Prove passage from local vanishing to the whole connected Euclidean space and then a.e. nonvanishing for a nonzero `L²` class. |

Source files for the located measure APIs: Mathlib
`Mathlib/MeasureTheory/{Constructions/Pi,Measure/Prod,Covering/DensityTheorem}.lean`;
Physlib `Physlib/SpaceAndTime/Space/Module.lean`.

### D. Downstream electronic HK — separate from the first target

The following **existing** supporting results remain useful, with their premises intact:

- `ProjectKoios.QuantumMechanics.SpaceDHilbertSpace.sharedEigenstate_potential_sub_eq_ae`
  (`QM-SHARED-EIGENSTATE-LEM-003`): cancels an actual common partial-map eigenstate under supplied
  domain memberships and a.e. nonvanishing.
- `ProjectKoios.DensityFunctionalTheory.Foundations.exists_ae_potentialShift_of_sharedEigenstate`
  (`DFT-HK-SHARED-LEM-002`): combines that result with the supplied product-coordinate/separated
  potential binding to obtain `v₁ = v₂ + c` a.e. and `E₁ − E₂ = N c`.

See the [shared-eigenstate map](hohenberg-kohn-shared-eigenstate.md) and the
[continuum operator map](continuum-schrodinger.md). None of these lemmas selects a concrete
many-electron Coulomb Hamiltonian or converts a form-domain ground state into an `H²loc` solution.
Physlib's momentum-square operator in this adopted surface is a Schwartz-core partial operator;
it must not be silently identified with the maximal/closed physical Laplacian. Preserve the
source kinetic convention; an identification with Physlib's `(2m)⁻¹p²` needs its `ℏ`, mass and
energy scaling explicitly checked.

Garrigue Theorem 1.3 also needs the **non-strict** common-ground-state step. The existing
`VariationalDensityModel.IsGroundState` is the appropriate non-strict predicate, but the current
strict HK1964 theorem is not already the required degeneracy-permitting result. The missing
application consists of the following obligations in a **separate concrete electronic binding**.
They describe the eventual application, not the next Garrigue foundation implementation:

1. normalized physical states in a common sector with phase invariance/any chosen quotient proved;
2. actual forms/domains, finite cross energies, configuration density and external-energy pairing;
3. equal densities yielding equality in the two variational comparisons and hence a common
   minimizing state;
4. a proved equality-case/weak-eigen-equation bridge, local regularity, and UCP for that state;
5. compatible shared operator actions (or a separately proved weak-PDE cancellation), followed by
   the existing product rigidity and the energy/count identity.

Ground-state existence for every admissible potential is not required for this conditional HK
application, but existence of the two supplied ground states is not inferred from UCP.

Keep the generic HK core independent of this particular analytic route. The existing
`Foundations/HohenbergKohn.lean` uses a pointwise, model-wide shared-state premise; Garrigue's
a.e. result cannot be inserted there automatically. Use the a.e. shared-eigenstate helpers after
proving the model/domain/coordinate bindings, or prove any stronger representative bridge
separately. The strict original HK1964 statements and IDs remain unchanged.

## 4. Three API hazards checked rather than inferred from names

1. **Bessel `toLp` is not the original wavefunction.**
   `BesselPotentialSpace.bessel_toDistr_eq_toLp` says that `toLp` represents the Bessel transform
   `J^s u`, not `u`. Its norm/isometry lemmas do not prove a physical-space Sobolev embedding for
   `u`. The scalar `fourier_memL1` theorem requires Sobolev order greater than half the ambient
   dimension; it does not supply the subcritical `H^(5/4)(ℝ³) → L¹²` estimate.
2. **`Distribution.ofFun` is totalized.**
   `Distribution.ofFun_eq_zero` explicitly gives zero when local integrability fails.
   Require proved local integrability of the wavefunction and potential product before interpreting
   a distributional equality as the desired weak equation. `ofFun_injective` retains both local
   integrability premises. Local `L²` of each factor gives a local `L¹` product through Hölder;
   it does not give an `L²` product without additional analysis or use of the equation.
3. **Fourier normalization and origin regularity matter.**
   `TemperedDistribution.laplacian_eq_fourierMultiplierCLM` has the factor `−(2π)²`.
   `besselPotential` uses `(1 + ‖ξ‖²)^(s/2)`; it is not the unscaled source operator
   `(1−Δ)^(s/2)`. Moreover `MemSobolev.fourierMultiplierCLM_of_bounded` requires a smooth
   temperate multiplier and a uniform bound. A homogeneous noninteger power of `‖ξ‖` is not
   automatically a permitted multiplier on all tempered distributions. Construct the correct
   `L²` Fourier-domain partial operator and its domain or prove another adequate realization;
   do not use totalization to conceal a singular-symbol problem.

## 5. What the PF inspection does and does not remove

The pinned PF code has a genuine source proof chain to a.e. nonvanishing and a scalar-to-vacuum
reference-graph embedding. It is not merely a named UCP assumption. Nevertheless its endpoint
retains explicit analytic background structures, and no checked bridge to our carriers was found.
For the **direct scalar PDE route**, the disposition of those inputs is:

| PF input family observed read-only | Direct scalar route |
|---|---|
| CCR, photon cutoff/ultraviolet moment, Weyl laws, photon graph differentiation, radiation comparison, normal-trace realizations | Do not introduce them. This is a different photon-free proof target, **not** a proved zero-coupling specialization of all PF declarations. |
| Scalar coordinate fractional Sobolev, Fourier comparison, smooth/core approximation | Analytic obligations remain; use the pinned APIs above and prove the missing estimates. Removing the photon fiber does not prove these facts. |
| Polar, sphere-gradient and logarithmic polar calculus | Needed if used in the independently sourced Carleman proof; no automatic discharge follows from setting coupling to zero. The sequel must first determine the actual proof requirements. |
| Free self-adjointness, Kato–Rellich/domain/graph-norm inputs, closed-form realization | Not needed merely to prove UCP for an already supplied `H²loc` distributional solution. Revisit for the mandatory physical ground-state/domain realization in the HK application. |

No `PfHk` or GptLean source was imported, adapted, or compiled for this map. No license or written
reuse permission has been established. Public visibility and the successful compilation of our
own scratch probes do not establish either permission or upstream proof certification. The full
PF HK endpoint requires nonzero coupling and density–combined-current data; it cannot be used as
a zero-coupling density-only HK shortcut.

## 6. Implementation order and bounded definition of done

The initial implementation priority was **reusable scalar localization/weak-derivative calculus
on the existing carriers**, beginning with supporting lemmas whose premises can actually be
discharged. Keep general mathematics out of a paper-specific module. The initial map claimed no
module or declaration ID. Later implemented support and explicit promotion destinations are
listed in sections 8–11; none of these milestones is a UCP completion.

Order the remaining work as follows:

1. Complete the remaining converse weak-local / compact-cutoff Bessel-H² compatibility and
   the physical weak-equation/domain bridge. Section 9 proves the local product guard, ordinary
   cutoff calculus and global-to-weak-local direction, not these remaining converses/realizations.
   The original five scratch contracts below remain historical building blocks.
2. Develop the fractional scalar estimate and the one-body small-relative multiplier bound;
   complete Coulomb translations/tails and configuration lifting with explicit Fourier constants.
3. Prove local energy, density-point/infinite-order and weighted derivative results, while
   inspecting the exact corrected Carleman dependency and proving its analytic prerequisites.
4. Prove the corrected Carleman inequality, cutoff extension, absorption and propagation. Only
   after these obligations are discharged derive the selected scalar Coulomb UCP endpoint.
5. Independently complete the concrete non-strict HK realization and then the wider source class.

This order is proof-driven, not a requirement to implement every possible operator abstraction.
Use the distributional formulation directly wherever adequate. Construct a global H²-domain
Laplacian partial operator only when a specific proof or concrete eigenstate/domain bridge needs
it; its absence alone does not block distributional analytic work. A generic theorem's owning
module follows its mathematical/operator concept and intended promotion space, rather than being
placed in DFT solely because Garrigue's application is HK.

Conditional intermediate lemmas are legitimate when their remaining premises are explicit and
truthfully named. A wrapper accepting the desired UCP/nonvanishing conclusion, or an uninstantiated
package containing its analytic substance, is **not** completion of this target.

The definition of done **for this pass** is the source-located statement/assumption delta, actual
pinned-API map, compiler checks of the located names and representative contracts, documented gaps,
and preservation of prior work. It does not include a completed UCP proof or a dependency port.

## 7. Validation and review boundaries

The **initial documentation milestone** used one scratch importer against the unchanged pins:

- 42 named API checks, all accepted.
- Five supporting contracts: `H² → L²` distributional Laplacian, `H² → H¹` directional derivative,
  compact `C¹` three-dimensional `L⁶` Sobolev bound, local integrability of the Coulomb power, and
  the actual Coulomb `L^(5/2)` ball membership described above.
- Each contract reports exactly `propext`, `Classical.choice`, `Quot.sound`; the final scratch
  compilation has no diagnostics. These are test/probe results, not five new public declarations.
- The scratch file imports only adopted Mathlib/Physlib and the existing Koios shared-eigenstate
  neighborhood. It imports no PF/GptLean code. No repository-wide build was run or required.
- During probe development, explicit parameter selection, one missing notation scope, one root
  namespace correction and an `IntegrableOn` unfolding fixed failed candidates. The final file
  requires no enlarged heartbeat allowance and contains no unresolved placeholder proof.
- Final probe SHA-256: `63f68a6f0c42ab8f8a04a51778f92bc1f83d3a1c965efb00403f00159cbe4d19`;
  output SHA-256: `4f9bfab2f636b59d1b1281c896b62ab890074c465dc304bf248d651a2b42fde5`.
  Pin inspection and declaration/audit-report coverage checks passed without changing their
  inputs. The Mermaid obligation graph was rendered; rendering is not mathematical validation.

For that **initial map pass**, all pre-existing 728 nonignored Formal files were baselined. Only
the three existing documentation paths listed below were intentionally changed, plus this map:
`docs/README.md`, `docs/audit/source-audit.md`, `docs/audit/source-literature.md`.
The Lean tree, manifests, package pins, earlier proof dossiers and owner repository states are
preserved. Detailed private probe/validation evidence is not a tracked source asset.

For that bounded initial map review: `ReviewOutcome = NO_BLOCKING_FINDINGS`; `OperatorRequest = NONE`.
The incomplete fractional/PDE/domain results have disposition `SAFE_TO_DEFER` **for this map**:
they prevent a UCP/HK completion claim and must be revisited before each corresponding milestone.
They are not declarations admitted into the build. Full Garrigue equivalence and PF compatibility
remain unestablished; this review does not promote either to a proved or scientifically validated
status. No commit, push, publication or canonical reference acceptance was authorized by that pass.

## 8. Implemented foundation and intended promotion spaces

The later milestone implements eleven supporting lemmas, without changing the selected UCP target:

| Local module | Implemented supporting IDs | Intended upstream destination |
|---|---|---|
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/TemperedLocalization.lean` | `ANALYSIS-TEMPERED-LEM-001`–`003`: first/second weak product rules and finite-basis Laplacian product rule for arbitrary tempered inputs | Mathlib `Analysis/Distribution/TemperedDistribution.lean`, namespace `TemperedDistribution`; local ForMathlib staging follows Physlib's generic-mathematics boundary |
| `ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/SobolevLaplacian.lean` | `ANALYSIS-SOBOLEV-LEM-001`–`006`: Fourier-normalized Bessel identity, missing H² converse, global L²-Laplacian characterization and nonsmooth Schwartz localization | Mathlib `Analysis/Distribution/Sobolev.lean`, namespace `TemperedDistribution` |
| `ProjectKoios/QuantumMechanics/HilbertSpaces/SpaceD/SobolevLaplacian.lean` | `QM-SOBOLEV-LEM-001/002`: actual adopted-carrier characterization and L∞-by-L² localization | Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`, namespace `QuantumMechanics.SpaceDHilbertSpace`; review whether each thin binding merits upstream inclusion |

The forward regularity implication still reuses Mathlib. Alpha's
`Distribution.lineDerivCLM_ofFun` was inspected as an existing smooth-function result and is not
reimplemented; the new product rules instead allow an arbitrary nonsmooth tempered distribution.
No new distribution/state/Sobolev carrier is defined. A future actual weak-Laplacian `LinearPMap`
would belong in the upstream-shaped `QuantumMechanics/Operators/` semantic space, with its H²
domain, sign convention and construction separately proved. There is no such operator yet, and
it is not imposed as the next prerequisite merely by this roadmap.

This organization intentionally targets promotion; it does not claim a submitted/accepted upstream
port, or require a new `Physlib`/`PhyslibAlpha` namespace prefix. The generic staging modules have
no local physics/paper dependencies and have the carrier module as a real outside consumer.
Established modules and IDs elsewhere are preserved. Scope/provenance:
[`AUD-SRC-037`](../audit/source-library-provenance.md#aud-src-037); affected-target, axiom and
companion evidence: [`AUD-VAL-125`–`127`](../audit/trusted-base-audit.md#aud-val-125).

The remaining gaps are still the source-defined local Sobolev/weak-equation compatibility, scaled
cutoff and energy estimates, fractional Sobolev/multiplier/lifting estimates, corrected Carleman
proof, propagation, and physical non-strict HK binding. The global lemmas do not discharge these
by naming an operator or supplying an uninstantiated analytic background package.

## 9. Implemented ordinary weak-local bridge

The owning [LocalSobolev module](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean)
now supplies three predicates and nineteen supporting lemmas (`ANALYSIS-LOCAL-DEF-001`–`003`,
`ANALYSIS-LOCAL-LEM-001`–`019`). Its docstring owns the exact weak-derivative conventions and scope;
the [complete proof companion](../../proofs/Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-LOCAL-LEM-017-local-weak-localization.tex)
provides the derivations. This map remains supplementary.

Implemented support is compact-subset local L² with a proved local-L¹ rough-product guard;
ordinary-distribution first/mixed-second and orthonormal-trace cutoff rules; weak H²-local cutoff
stability; local L² of the potential product derived from a supplied weak H²-local equation; and
compact-test transport of actual complex L² derivatives from the global tempered Sobolev API.
The existing adopted-carrier consumer adds `QM-SOBOLEV-LEM-003/004` for the global H²-to-weak-local
interpretation and guarded potential products. No normalization-to-regularity inference is made.

The generic module targets proposed Mathlib `Analysis/Distribution/LocalSobolev.lean`, namespaces
`MeasureTheory`/`Distribution`, and imports Mathlib only. The two carrier bindings target Physlib's
existing `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`. No new distribution or
wavefunction carrier, public multiplication operator, actual partial Laplacian or dependency is added.

At that milestone the remaining work included equivalence of this weak-local predicate with
compact-cutoff Bessel-H², physical-domain local regularity, scaled cutoffs and energy/fractional/
lifting/Carleman estimates, UCP/nonvanishing and concrete electronic HK. Section 12 now supplies
quantitative cutoffs and first-order approximation/form preparation; the other named endpoints,
including actual local-energy and UCP estimates, remain open. The pure localization
identity itself does not require H²; interpreting all derivative terms as local L² requires the
separate weak H²-local predicate. No old pointwise or a.e. HK proposition/ID is changed.

Provenance: [`AUD-SRC-038`](../audit/source-library-provenance.md#aud-src-038).
Bounded validation: [`AUD-VAL-129`–`131`](../audit/trusted-base-audit.md#aud-val-129).

## 10. First substantive Garrigue analytic slice

The first source-facing milestone in the owning [Garrigue module](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean)
implemented the **weighted integrability → infinite-order zero** direction of the corrected
source's §2 Step 2 opening remark before Lemma 2.2, pp. 5–6. It introduced the explicit unit-scale
integral-mass predicate and two supporting lemmas (`GARRIGUE2018-UCP-DEF-001`, `LEM-001/002`);
section 11 records the later reverse implication and equivalence.
The source-specific leaf is Project Koios-owned, not a generic upstream promotion candidate.

Its source-neutral [weighted ball-mass bound](../../ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/Bochner/Set.lean)
(`ANALYSIS-WEIGHTED-LEM-001`) targets Mathlib's `MeasureTheory/Integral/Bochner/Set.lean`.
The source-facing module is its genuine outside consumer. Both integrals have actual integrability
guards, and a null center is essential; the Garrigue specialization uses a nontrivial finite-dimensional
real domain with Lebesgue volume. All nonnegative real exponents are retained. No pointwise
representative value, neighborhood vanishing or Schrödinger equation is inferred.

The [original implication companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-002-weighted-finiteness-infinite-order.tex)
owns the full comparison and source adaptation. The opposite implication was still open at that
milestone and is now proved separately in section 11. Lemma 2.2 derivative propagation, corrected
Carleman equation (8) and its extension, absorption, propagation, UCP and nonvanishing remain unproved. In particular the Carleman estimate remains a source dependency
imported from sequel [8, Corollary 1.2], not an assumed package or a result of this slice.

Provenance: [`AUD-SRC-039`](../audit/source-library-provenance.md#aud-src-039).
Validation: [`AUD-VAL-132`–`134`](../audit/trusted-base-audit.md#aud-val-132).

## 11. Completed opening weighted-finiteness equivalence

The owning [Garrigue module](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean) adds
`GARRIGUE2018-UCP-LEM-003/004`: the reverse weighted-integrability implication and the full opening
equivalence of corrected §2 Step 2 before Lemma 2.2, pp. 5–6. The original predicate, statements,
IDs and proofs remain unchanged.

The Mathlib-only [inverse-moment module](../../ProjectKoios/Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Integral.lean)
(`ANALYSIS-WEIGHTED-LEM-002/003`) supplies finite-measure inverse moments and actual weighted-density
integrability. It targets Mathlib `Analysis/SpecialFunctions/Pow/Integral.lean`, namespace
`MeasureTheory`, with the source-facing Garrigue leaf as a genuine outside consumer.

The source's integration-over-radius argument is represented by the pinned Tonelli-based
layer-cake theorem in reciprocal radius t = 1/r. For a positive order k, mass decay of order k+1
bounds the large-t kernel by C t⁻²; the near-zero kernel t^(k-1) is integrable. The finite density
measure, a.e. measurability and integral transport are proved, not assumed. Order zero comes from
the actual complex L² class. No totalized real integral is used to infer its own finiteness.

The [complete equivalence companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-004-weighted-finiteness-equivalence.tex)
contains the full measure/density/source argument and explains that the source's intermediate
radius identity is not separately claimed as a formalized change-of-variables equality. The
reverse alone needs no null-singleton or positive-dimension premise; the full equivalence retains
the existing nontrivial-domain requirement for the other implication.

Lemma 2.2 derivative flatness, local weak/Bessel converse, physical domain regularity,
local-energy/fractional/lifting estimates, corrected Carleman and its cutoff extension,
absorption/propagation, UCP/nonvanishing and electronic HK remain unproved.
Provenance: [`AUD-SRC-040`](../audit/source-library-provenance.md#aud-src-040).
Validation: [`AUD-VAL-135`–`137`](../audit/trusted-base-audit.md#aud-val-135).

## 12. Implemented first-order approximation and form preparation

The next authorized development has completed a bounded prerequisite slice, **not the full weak-test
or local-energy milestone**. The owning Lean modules and complete companions remain authoritative.

| Owning module | Implemented mathematics | Promotion destination / actual outside consumer |
|---|---|---|
| [SobolevFirstOrder](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/SobolevFirstOrder.lean) | global H¹ iff the input and first orthonormal-basis weak derivatives are L²; nonsmooth Schwartz localization | Mathlib `Analysis/Distribution/Sobolev.lean`, `TemperedDistribution`; adopted SpaceD approximation through same-staging Bessel support |
| [BesselPotentialSpace](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean) | actual Bessel-norm compact smooth density; continuous original-function and first-derivative L² maps; H¹ multiplication; fixed-cutoff support approximation | Mathlib's existing Bessel file, `BesselPotentialSpace`/`SchwartzMap`; `QM-SOBOLEV-LEM-005` |
| [ScaledCutoff](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/SchwartzSpace/ScaledCutoff.lean) | fixed bump radii 1 and 3/2, strict support in B(a,2r), values in [0,1], equals one on the inner closed ball, derivative bounds C r^(-j) through j=2 | Mathlib `SchwartzSpace/CompactSupport.lean`, `SchwartzMap`; `GARRIGUE2018-UCP-LEM-005` |
| [SobolevForm](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/SobolevForm.lean) | guarded Fatou closure of an actually integrable nonnegative compact-test form bound to H¹; weighted squared-difference convergence | proposed Mathlib `Analysis/FunctionalSpaces/SobolevForm.lean`, `MeasureTheory`/`BesselPotentialSpace`; Garrigue form preparation |

`GARRIGUE2018-UCP-LEM-005`–`007` construct the demanded cutoffs and extend the unit-ball potential
form bound from compact smooth tests to actual global Bessel H¹ inputs, then prove convergence of
potential-weighted squared differences. Local L¹ of V proves every test's integrability before its
real integral bound is used. Complex V is explicit in this preparation and enters only through its
norm; this is not a claim that the entire source theorem's scalar scope has been generalized.
The smallness a < 1 and c > 0 are reserved for future absorption, not assumed as extra conditions
needed by the closure proof. Source locators are corrected v7, Lemma 2.2(i) and proof, pp. 5–6.

The density proof transports Schwartz L² density through J^s/J^(-s), not through an identification
of the Bessel `toLp` field with the original function. Continuous actual function/derivative maps
are proved by closed graphs. Fixed-cutoff approximants have all topological supports inside that
cutoff, so a cutoff supported in an open region gives support-admissible smooth tests there.
This still does not identify a supplied ordinary weak-H¹-local solution with the global Bessel
cutoff input, nor pass the complex weak equation.

Complete companions: [H¹ approximation](../../proofs/Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex),
[nonnegative form closure](../../proofs/Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-FORM-LEM-003-sobolev-form-closure.tex),
and [source cutoff/form preparation](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-007-first-order-cutoff-form-preparation.tex).

**At that precursor milestone, remaining within the authorized weak-testing target:** compact-local
ordinary weak-H¹ to cutoff Bessel-H¹ transport (the needed direction is now proved in section 13);
complex potential pairing identification and convergence; admissibility of
η² conjugate ψ and weak product/Green identities; conversion of cutoff second-derivative bounds
to the Laplacian trace; absorption and the radius-uniform local-energy estimate; finally the mass
order k+2 argument for gradient flatness. None is supplied as an assumed endpoint package.
Lemma 2.2(ii), corrected Carleman, UCP and concrete electronic HK remain further work. Historical
HK1964, the generic pointwise/a.e. HK APIs, source-reading notes, pins and external owners are unchanged.

Provenance: [`AUD-SRC-041`](../audit/source-library-provenance.md#aud-src-041).
Bounded validation: [`AUD-VAL-138`–`140`](../audit/trusted-base-audit.md#aud-val-138).

## 13. Implemented weak-local first-derivative cutoff bridge

The existing [LocalSobolev module](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean)
adds `ANALYSIS-LOCAL-LEM-020`–`023`, targeting Mathlib's proposed local-Sobolev subject file in the
same semantic namespaces. No new module, carrier or local Sobolev notation is needed. The input
is an actual compact-locally L² function on an open set, with actual compact-locally L² witnesses
for its first ordinary weak directional derivatives. Its real Schwartz cutoff has compact
topological support inside that set. The output is an actual global L² class equal a.e. to the
cutoff product, whose tempered image is proved to lie in native Bessel H¹.

The proof first globalizes each actual L² product using compact support and an indicator. Each
global real compact test is multiplied by the cutoff to become a valid local test. Guarded
integral splitting proves the exact global weak derivative identity. Ordinary derivative equality
of the resulting actual L² classes reflects into tempered equality by real compact tests, explicit
real/imaginary decomposition of compact complex tests, and native compact-support Schwartz density.
The previously proved first-derivative characterization supplies H¹, not H².

The generic bridge requires **neither global L² of the original function nor H² regularity**.
No physical domain, potential, Schrödinger equation or unproved analytic estimate is supplied.
It proves the demanded direction only, not a full local Sobolev equivalence. Seven controls include
arbitrary outside-open-set values with no global measurability/integrability assumption there,
real/complex reflection compatibility, the strict radius endpoint, zero cutoffs, zero dimension,
and compatibility with the older global-H² interpretation.

The real outside consumer, `GARRIGUE2018-UCP-LEM-008` in the owning
[Garrigue module](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean), combines this bridge
with the already constructed uniform cutoffs. With local first weak derivatives on B1, the
existing adopted L² state yields actual global Bessel-H¹ cutoff states for every 0 < r ≤ 1/2,
with the same cutoff constant and strict support. That binding keeps its existing global L²
carrier explicit; the generic result does not impose it on the original local function.

The [complete proof companion](../../proofs/Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex)
contains all four generic derivations and the source assembly, with pinned API and corrected-source
point-of-use citations. It distinguishes this supporting formalization from Garrigue's own proof
and from the preceding Figueiredo–Gossez attribution.

**At that bridge checkpoint, remaining boundaries:** complex potential pairing
identification/integrability/convergence (the global-H¹ pairing is now proved in section 14);
η² conjugate ψ admissible testing and weak product/Green identities; Laplacian-trace cutoff
bounds; source absorption, Caccioppoli and gradient infinite-order vanishing. The new bridge is
not an assumption that discharges any of these automatically. Carleman, UCP and electronic HK
remain further work; historical HK1964 and both reusable HK interfaces remain unchanged.

Provenance: [`AUD-SRC-042`](../audit/source-library-provenance.md#aud-src-042).
Bounded validation: [`AUD-VAL-141`–`143`](../audit/trusted-base-audit.md#aud-val-141).

## 14. Implemented complex potential pairing

The new [WeightedPairing module](../../ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/WeightedPairing.lean)
adds two supporting measure lemmas. For complex a.e. measurable V,u,v on any measure space, actual
integrability of |V||u|² and |V||v|² gives actual integrability of V u conjugate(v), with norm
bounded by the product of the square roots of those masses. The proof constructs real L² factors
sqrt(|V|)|u| and sqrt(|V|)|v|, uses native Hölder and integrable domination, then bounds the actual
complex integral. No finite-measure, positive-dimension, non-atomicity, PDE or unweighted-L²
premise is required.

The second lemma fixes u. Actual integrable weighted differences v_n-v with mass tending to zero
give pairing convergence. Integrability of each sequence pairing is derived from target plus
difference. The exact conjugation/subtraction identity is proved, and Bochner integral subtraction
is used only after its actual integrability guards. No a.e. convergence of the sequence is assumed.
The conjugation is in the second slot; the potential is not replaced by its norm in the pairing.

These are `ANALYSIS-PAIRING-LEM-001/002`, targeting the proposed **Mathlib** subject file
`MeasureTheory/Integral/WeightedPairing.lean`, namespace `MeasureTheory`. Local
`ProjectKoios.MeasureTheory` is a semantic mirror, not Physlib/PhyslibAlpha ownership or an
upstream acceptance claim. Mathlib-only imports are retained, with the source-facing Garrigue
assembly as a real outside consumer.

`GARRIGUE2018-UCP-LEM-009/010` apply this analysis to the actual original-function realizations
of global H¹ elements on B1. The same local-L¹ potential and compact-test form bound supply
weighted integrability and squared-difference convergence. Native Bessel toLp stores J¹u, not u.
Linearity and native L² a.e. subtraction explicitly identify the class realization of v_n-v with
the difference of chosen function representatives under restricted volume. Complex V is permitted
for this norm-controlled supporting step; the whole corrected source theorem is not generalized.
Neither a < 1 nor c > 0 is used before later energy absorption.

The [complete pairing companion](../../proofs/Mathematics/ForMathlib/MeasureTheory/Integral/ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex)
gives all four derivations and exact pinned API citations. Nonzero atomic complex controls check
conjugation, retention of the imaginary coefficient and convergence; other controls cover a.e.
representative transport, zero coefficient on infinite volume and zero-dimensional source binding.

**At that pairing checkpoint, remaining:** identification with the uncut local weak solution on
common test supports and admissible testing (now proved in section 16 for the explicit first-order
complex weak formulation); compatibility with an alternate second-order real-test equation; weak
Green/energy identities; Laplacian-trace cutoff conversion; absorption, Caccioppoli and gradient
flatness. Carleman, UCP and electronic HK remain further work. No endpoint is assumed, no H²-local
strengthening is made, and the historical HK leaves and both reusable interfaces remain untouched.

Provenance: [`AUD-SRC-043`](../audit/source-library-provenance.md#aud-src-043).
Bounded validation: [`AUD-VAL-144`–`146`](../audit/trusted-base-audit.md#aud-val-144).

## 15. Mathlib-shaped path alignment

The generic ball comparison now lives in
[`MeasureTheory/Integral/Bochner/Set.lean`](../../ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/Bochner/Set.lean),
and the inverse-moment converse in
[`Analysis/SpecialFunctions/Pow/Integral.lean`](../../ProjectKoios/Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Integral.lean),
both below the local `Mathematics/ForMathlib` staging prefix and matching their already declared
Mathlib destinations. `WeightedPairing.lean` already matched its proposed destination and is unchanged.
After bounded placement review, the older separated-coordinate helper likewise lives in
[`MeasureTheory/Constructions/Pi.lean`](../../ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Constructions/Pi.lean).

All declarations remain in `ProjectKoios.MeasureTheory`. Subject directories follow intended
Mathlib file ownership, not namespace names alone. These are local additions, not copies of native
Mathlib files or upstream contributions. No kinds, IDs, propositions, mathematical proof tokens,
axiom reports, source claims or remaining obligations change. There are no old-path forwarding
modules. Historical receipts retain old paths and hashes at their recorded trees; active imports
and current path references use the new homes. The two original weighted proof companions change
only their ownership path text, not their mathematical exposition.

Placement/migration record: [`AUD-SRC-044`](../audit/source-library-provenance.md#aud-src-044).
Bounded validation: [`AUD-VAL-147`–`149`](../audit/trusted-base-audit.md#aud-val-147).

## 16. Admissible cutoff testing in the first-order weak formulation

The next eight supporting lemmas establish continuity plus density as the analytic foundation of
Garrigue's cutoff argument, not a competing continuation method or a replacement for HK1964.

| Owning subject | Added IDs | Actual mathematical content |
|---|---|---|
| [Bessel realization](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean) | `ANALYSIS-DENSITY-LEM-013/014` | actual a.e. original-function and first weak L² derivative product identities for Schwartz multipliers; no classical differentiability of rough inputs |
| [Sobolev forms](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/SobolevForm.lean) | `ANALYSIS-FORM-LEM-004`–`006` | actual potential/kinetic integrability, continuous complex residual, and extension of a compact-smooth weak equation to fixed-cutoff H¹ tests by proved Bessel-norm density and native dense-set extension |
| [Auxiliary cutoff](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/SchwartzSpace/ScaledCutoff.lean) | `ANALYSIS-CUTOFF-LEM-002` | real compact Schwartz cutoff equals one near a supplied compact subset of an open ball and is supported strictly inside that ball; qualitative, not a new uniform derivative estimate |
| [Local realization](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean) | `ANALYSIS-LOCAL-LEM-024` | first weak basis representatives give an actual cutoff H¹ carrier and exact a.e. function/derivative identities; no original global L²/H¹ or H² premise |
| [Garrigue assembly](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean) | `GARRIGUE2018-UCP-LEM-011` | actual η²ψ H¹ test, its weak gradient formula, genuine integrability of each original-coefficient term and the zero first-order residual |

The source binding starts with compact-local L² of ψ and representatives G_i of its first ordinary
weak basis derivatives on B1. Its **equation convention is explicit**: the supplied first-order
identity is on complex compact smooth tests supported in B1, with source kinetic -Δ. The desired
H¹-testing endpoint is not a premise. This milestone does not assert an already proved equivalence
with an alternate second-order ordinary real-test PDE encoding.

For K = tsupport η compact inside B1, an auxiliary χ is one near K and remains compactly supported
inside B1. The actual cutoff χψ lies in H¹, while χG_i are actual global L² coefficients. They are
not asserted to be the full gradient of χψ globally, nor is χψ asserted to satisfy a homogeneous
equation globally. Local L¹ of V guards the compact-test form for W = indicator(B1) V. The new
residual continuity follows from actual L² inner products and weighted potential-pairing convergence.
The conjugated test slot is conjugate-linear over ℂ, not complex-linear. Existing Bessel-norm
density and fixed-cutoff multiplication extend the supplied smooth equation.

The basis-only local bridge realizes ηψ in actual H¹. Multiplying once more by η gives t, with
P t = η²ψ and D_i t = η²G_i + 2η(D_iη)ψ a.e. These formulas imply a.e. vanishing of the test and
its derivatives outside K, permitting exact transport back from the localized coefficients to the
uncut original function. Actual integrability transports along these identities. Native Bessel
toLp is never treated as the original function, and no pointwise sequence convergence is assumed.
The existing quantitative cutoffs, including r = 1/2, satisfy the strict support premise unchanged.

The [complete admissible-test companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex)
contains all eight derivations and pinned API citations. Eight checked controls include a nonzero
constant imaginary weak-local solution at the source radius endpoint (with no global-L² premise),
arbitrary outside-B1 values with no measurability assumption there, zero dimension, actual complex
weak products, auxiliary near-one support and conjugate-scalar behavior in the kinetic test slot.

**Still unproved:** alternate second-order equation encoding compatibility, real-energy expansion,
cutoff Laplacian conversion if needed by the selected source calculation, absorption, Caccioppoli
and gradient flatness. Lemma 2.2(ii), corrected Carleman, UCP/nonvanishing and the concrete electronic
HK application remain further work. No new mathematical/scientific claim, carrier, assumed analytic
endpoint, dependency change, source-owner mutation or historical HK/core rewrite is implied.

Provenance: [`AUD-SRC-045`](../audit/source-library-provenance.md#aud-src-045).
Bounded validation: [`AUD-VAL-150`–`152`](../audit/trusted-base-audit.md#aud-val-150).

## 17. Cited proof sources and version-sensitive intake

The operator selected **Garrigue's cited proof chain**, not a substitute UCP argument. New
mathematical code is paused for this source pass. These are mathematical sources to formalize,
not assumed endpoints or existing Mathlib/Physlib/PhyslibAlpha theorems. No UCP or Carleman
result has become proved merely by locating a paper. The initial web-intake access limits below
are historical; the operator subsequently supplied both missing local copies. Their inspected
proofs and assumption differences are recorded in [section 18](#18-operator-supplied-copies-and-inspected-proof-mechanisms).

| Source as cited by corrected Garrigue2018 | Actual role and current source status |
|---|---|
| [9] V. Georgescu, *On the unique continuation property for Schrödinger Hamiltonians* | methodological foundation; original archive scans located at [ETH E-Periodica](https://www.e-periodica.ch/view/hpa-001/1979/52/661), archive DOI `10.5169/seals-115047`; selected pages inspected, not a full paper proofread |
| [3] de Figueiredo–Gossez, *Strict monotonicity of eigenvalues and unique continuation*, Proposition 3 | positive-measure → infinite-order reduction; original DOI [10.1080/03605309208820844](https://doi.org/10.1080/03605309208820844), CPDE 17 (1992), 339–346; original Proposition 3 and its full proof now inspected, pp. 343–345; see section 18 |
| [8] Garrigue, *Unique continuation … II. The Pauli Hamiltonian*, arXiv:1901.03207, Corollary 1.2 | corrected fractional Carleman ingredient; historical [v1](https://arxiv.org/abs/1901.03207v1), later [v3](https://arxiv.org/abs/1901.03207v3), and [published article](https://ems.press/journals/dm/articles/8965696) privately acquired and selected statements/proof pages inspected |
| [26] Reed–Simon, *Methods of Modern Mathematical Physics IV: Analysis of Operators* (1978) | propagation of local vanishing; XIII.57 p. 226 and Appendix to XIII.13, XIII.63 pp. 240–243 now inspected; these are reader-supplied locators, not a theorem number specified by Garrigue |

### Exact sequel crosswalk, not an unversioned citation

The sequel is a distinct work, not another version of `Garrigue2018`. The main paper's corrected
v7 is dated 29 January 2019; sequel v1 was available then, whereas v3 (5 July 2024) was not.
Later source improvements must be labelled rather than attributed retroactively to the 2019 text.
No canonical citekey/year decision is made here.

| Version | Carleman statement | Fractional corollary | Proof locators and observed differences |
|---|---|---|---|
| arXiv:1901.03207v1, 10 January 2019 | Theorem 1.1, PDF p. 3 | Corollary 1.2, PDF p. 4; δ > 0 and unspecified κ_(δ,n) | §§2.1–2.2, PDF pp. 10–13; the corollary proof says α = 1 even though the theorem permits only 0 < α ≤ 1/2 |
| Published, Documenta Mathematica 25 (2020), 869–898, DOI `10.4171/DM/765` | **Theorem 2.1**, p. 872 | **Corollary 2.2**, p. 873; 0 < δ ≤ 1 and squared-norm constant κ_n δ^(-5/2) | **§§3.1–3.2**, pp. 880–884; the corollary proof fixes α = 1/2 |
| arXiv:1901.03207v3, 5 July 2024 | Theorem 1.1, PDF p. 3 | Corollary 1.2, PDF p. 5; 0 < δ ≤ 1 and squared-norm constant κ_n δ^(-5/2) | §§2.1–2.2, PDF pp. 10–14; the corollary proof fixes α = 1/2 |

A future scalar specialization must explicitly drop the nonnegative gradient summand, take the
square root and track the τ power and constant. It must distinguish the corollary's small-loss
δ from the main paper's potential exponent parameter, map the needed ξ = 4δ/3 precisely, and
justify the actual fractional-Laplacian realization under Mathlib's Fourier 2π convention.
The later 0 < δ ≤ 1 range does not by itself verify the main paper's unrestricted printed ξ > 0.
No displayed operator or fractional norm is imported as a scientific axiom.

### Proof dependencies to discharge, not a new analytic framework

The inspected sequel proof uses log-spherical coordinates; the radial/angular Laplacian and
measure transformation; a conjugated symmetric/skew operator calculation with integration by
parts; absorption of lower-order terms for sufficiently large τ; weighted logarithmic estimates;
and fractional Hardy plus Fourier/Hölder interpolation. Its exact Hardy citations are Herbst,
Beckner and Yafaev (v3 references [19], [3], [65]). These supporting sources are identified but
not inspected here. Only the scalar Carleman ingredient needed by the selected Garrigue2018
route is intended; no Pauli, photon, Maxwell-DFT or alternate UCP development is authorized by
this source selection.

Several source-to-Lean checks remain explicit:

- The theorem defines its weight and initial test domain on B_(1/2), while the fractional
  corollary prints B1 and reuses that weight. Radius/domain conversion must be justified, not
  silently normalized.
- Conjugated-operator coefficients, formal adjoints/commutators, cylinder versus Euclidean
  integration measures, and the return to Cartesian variables require literal proved
  calculations. Printed intermediate identities are not accepted on trust.
- Fractional Hardy's displayed power conventions, parameter range and constant bound require
  checking against its cited sources. Neither the printed sharp expression nor its “≤ 1”
  qualifier is treated as a checked fact by this source pass.
- Compact smooth punctured-domain estimates still need the actual weak-solution approximation,
  weighted integrability and ordered cutoff limits. Existing H¹ testing is not H²/Carleman closure.
- The first-order local-energy calculation remains sourced to the main paper's Lemma 2.2(i).
  Inspecting UCP sources does not require switching that calculation to another method or
  strengthening its H¹-local regularity.

### Georgescu and initial access limits

Georgescu's scans print volume 52 **(1979)** and a first-page date 19 December 1979, whereas
Garrigue cites **1980**. Both observations are retained. The archive DOI is a digital archive
identifier, not asserted to be an original publisher-assigned DOI. The archive's PDF endpoint
returned a two-page crawler stub, which was rejected as a source; the sixteen explicitly linked
public IIIF page scans, pp. 655–670, supply the reading asset instead. All OCR is machine aid.

Selected verified locators are §1 pp. 655–656 (including its terminology), Lemma 1 p. 657
(the weighted-estimate local vanishing mechanism, with attribution to Hörmander Theorem 8.9.1),
and §3 Theorem 2 and its proof pp. 662–663 (multiplier smallness, absorption and ball-boundary
propagation). Georgescu distinguishes “unique continuation” from his still weaker
compact-support “weak unique continuation”; use the actual proposition, not a label alone.
This is the methodological source, not a replacement for Garrigue's strong/positive-measure result.

Figueiredo–Gossez's original publisher endpoint denied access. A [subscription reprint](https://link.springer.com/chapter/10.1007/978-3-319-02856-9_24)
in *Selected Papers*, pp. 361–368, was located, but only its preview/references were accessible.
Those pages must not be confused with original pp. 339–346; the page's “Gossezt” display and
original-1992/reprint-online-2014 dates are not silently promoted to canonical metadata. These
were the initial intake's access limits. The operator-supplied original article now permits the
Proposition 3 dependency check in section 18; a formal derivation under Garrigue's weaker bound
is still an obligation, not a result of reading the paper.

Reed–Simon XIII.57 was only a search lead during the initial intake. The supplied book now
provides inspected statements and proofs, including the propagation mechanism in XIII.63.
Its bounded-potential hypotheses are **not** silently applied to Garrigue's rough potentials.
Garrigue's bibliography still provides no theorem/page number. No subscription, authentication,
purchase, author contact or redistribution was attempted.

Private reading assets and acquisition observations stay outside Formal. References owns identity,
assets and rights; Ingestion owns processing. There is no accepted CleanTranscript, canonical
reference promotion, independent expert certification or completed source-chain audit here.
All existing Lean statements/proofs, native carriers, historical HK1964 and both HK interfaces
are unchanged. Provenance: [`AUD-SRC-046`](../audit/source-literature.md#aud-src-046);
source-only preservation evidence: [`AUD-VAL-153`](../audit/trusted-base-audit.md#aud-val-153).

## 18. Operator-supplied copies and inspected proof mechanisms

The two previously missing sources are now available through explicitly authorized local copies.
No source PDF, source page or transcript is copied into Formal. The originals are unchanged;
References-owned acquisition verification and Ingestion-owned extraction/rendering/OCR run only
in a private workspace. Native text, machine OCR, visual reading, source adaptation and formal
proof remain different evidence classes. Neither reference nor transcript is canonically accepted.

### Original de Figueiredo–Gossez Proposition 3

The supplied original article has a provider cover followed by printed pp. 339–346 (PDF pp. 2–9).
All article pages were visually inspected. The relevant locations are:

- §3 begins on p. 342; the original setting and Proposition 3 are on **p. 343** (PDF p. 6).
- Lemma 1, the radius-independent Caccioppoli estimate and its proof, is on **pp. 343–344**.
- Proposition 3's density-point/Sobolev/dyadic proof is on **pp. 344–345** (PDF pp. 7–8).

The printed result uses real H¹-local divergence-form solutions, symmetric bounded uniformly
elliptic coefficients, **N ≥ 3**, and V locally in L^(N/2). Garrigue's scalar specialization has
A = I. Proposition 3 is a positive-measure-to-infinite-order reduction, not the full UCP endpoint.
In Lemma 1 the potential is controlled by an infinitesimal form estimate cited to Brézis–Kato.
After that lemma, the proof uses its energy bound, a single fixed density point, Hölder/Sobolev,
and a dyadic mass iteration; no further potential hypothesis appears in that portion.

This identifies the adaptation slot, but does not prove it automatically: the original
arbitrarily-small-ε estimate cannot simply be replaced by one fixed a < 1 in every absorption
line. First derive the scalar energy estimate from **Garrigue Lemma 2.2(i)** using the actual
admissible test already proved, then apply the inspected density-point and iteration mechanism.
There is no switch to a competing proof, imported Brézis–Kato endpoint, or new H¹/H² carrier.

At a fixed density point, write f(r) for the actual local squared mass. Small density deficit
and the energy/Sobolev bounds give f(r) ≤ 2^(-m) f(2r) for each natural order m on a sufficiently
small radius interval. Finite iteration and monotonicity then compare f(r) to a finite f(2r₀).
The point is fixed for all m; its radius may depend on m. Explicit remaining bindings include
complex norms, real-order/unit-radius decay, a.e. zero sets, and any dimensions 1–2 beyond the
printed proof. The selected electronic configuration dimension 3N with N > 0 is at least three.

All local masses need actual finiteness. Choose double-radius balls inside the regularity domain.
In particular, local L² only on open B1 does not imply finite mass on all B1 at r = 1/2; totalized
Bochner integration is no substitute. The paper's H¹-local assumption on the entire ambient
space supplies bounded-ball finiteness without global L². Existing strict cutoff support at
r = 1/2 is valid and unchanged; cutoff admissibility alone does not close this mass-integrability
boundary or prove Caccioppoli.

### Reed–Simon: verified locators and limited applicability

The supplied scan identifies Volume IV, *Analysis of Operators*, copyright 1978, ISBN
0-12-585004-2. Its exact printing is not certified from the copyright year alone. Selected
mathematical pages, not the entire book, were visually inspected. Printed/PDF locators here are
verified individually; no book-wide constant page offset is assumed.

| Inspected location | Actual content |
|---|---|
| Theorem **XIII.57**, p. **226**, PDF p. **236** | operator-relative −Δ bound below one; V locally bounded off a closed null set with connected complement; an L² eigenfunction vanishing on a nonempty open set is zero |
| Appendix to **XIII.13**, p. **239**, PDF p. **249** | introduction of the UCP proof |
| Theorem **XIII.63**, p. **240**, PDF p. **250** | H²-local u and a.e. inequality \|Δu\| ≤ M\|u\| on an open connected domain imply open-set continuation |
| Lemmas 1–3, pp. **240–242**, PDF pp. **250–252** | partial-wave weighted estimate and compact-support approximation; the supplied analytic proof is for dimension three, with general dimensions directed to Problems 111–112 |
| XIII.63 proof, pp. **242–243**, PDF pp. **252–253** | local enlargement, followed by a compact path and finite chain of overlapping balls |
| XIII.57 proof, p. **244**, PDF p. **254** | bounded tube around a path off the singular set, reducing to XIII.63 |

These are reader-supplied locators for a relevant mechanism, not a theorem number recovered from
Garrigue's nonspecific book citation. The former XIII.57 search lead is now an inspected theorem,
but neither XIII.57 nor XIII.63 directly establishes Garrigue's rough-potential conclusion.
An operator-relative bound is not the same as the form bound used in the local-energy step;
Lᵖ control does not silently supply the book's bounded coefficient M or its singular-set geometry.
The general-dimension exercise solutions and the book's other cross-referenced proofs are not
accepted as inspected or formalized.

The usable propagation structure is: **proved local enlargement → compact path → finite ball
chain**. For the selected route its analytic input must be derived from Garrigue's corrected
estimate, with translated weak equations, fractional norms and the necessary radius control.
Do not import the book's bounded-potential endpoint or start a second book-Carleman development.
Vanishing remains a.e.; no H²-local-to-continuous representative upgrade is inferred in high
dimension. Passing from local a.e. statements to global a.e. vanishing needs a countable cover
or an equivalent checked localization argument, not an uncountable union of exceptional sets.

The missing-copy access request is resolved; no operator mathematical certification is requested.
The whole UCP source-chain readiness remains inconclusive because the sequel version/domain,
Hardy and operator-calculation obligations in section 17 are still open. No new Lean declaration,
energy estimate, Carleman/UCP theorem or theorem-status change follows from this reading pass.
Provenance: [`AUD-SRC-047`](../audit/source-literature.md#aud-src-047); source-only preservation
and acquisition/processing evidence: [`AUD-VAL-154`](../audit/trusted-base-audit.md#aud-val-154).

## 19. Exact real energy and radius-uniform local gradient bound

The current analytic frontier now includes **Garrigue's local gradient-energy estimate (a
Caccioppoli estimate)**. The direct proof source is corrected v7, §2 Step 2, Lemma 2.2(i), proof
p. 6. De Figueiredo–Gossez Lemma 1, equation (8), pp. 343–344 is an inspected earlier comparison;
its arbitrary-small-ε potential bound is not substituted for Garrigue's fixed a < 1 hypothesis.
The historical Caccioppoli original is not an imported proof dependency.

| Owning subject | New supporting IDs | Exact scope |
|---|---|---|
| [Schwartz derivative staging](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean) | `ANALYSIS-SCHWARTZ-LEM-001/002` | ordinary Δ(η²) = 2Σ((Dᵢη)² + ηDᵢ²η), then genuinely integrable weighted correction and exact integral formula |
| [Bessel staging](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean) | `ANALYSIS-DENSITY-LEM-015` | actual H¹ real Green from native Schwartz IBP and function/derivative L² approximation; no classical derivative or H² premise |
| [Ordinary weak-local staging](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean) | `ANALYSIS-LOCAL-LEM-025` | actual cutoff H¹ carrier, every local energy term integrable, exact Green and squared-norm corrections |
| [Garrigue assembly](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean) | `GARRIGUE2018-UCP-LEM-012/013` | exact real weak energy and norm identity, fixed-form absorption, then one positive constant for every 0 < r ≤ 1/2 |

Write A = Σ∫‖ηGᵢ‖², J = Σ∫‖(Dᵢη)ψ‖², L = Σ∫ηDᵢ²η‖ψ‖² and
Q = ∫V(ηψ)conjugate(ηψ). The established admissible test η²ψ and actual cutoff Green give

- A + Re Q = J + L = ∫½Δ(η²)‖ψ‖²;
- Σ‖Dᵢv‖² = A − L for the actual H¹ cutoff realization;
- (1−a)A ≤ J + (1−a)L + c‖Pv‖², without signs on a,c.

All individual terms and the literal half square-Laplacian correction are genuinely integrable.
The function ψ is only compact-locally L² on B1 with ordinary first weak basis representatives;
there is no global-L²/H¹/H² or classical differentiability premise on the uncut function. Its
outside values may even be nonmeasurable. The test convention remains first-order, complex and
conjugated in the test slot, not a presumed equivalence to an alternate second-order encoding.

For the uniform estimate only, assume a < 1,c > 0 and actual squared-mass integrability on B1.
Let α = 1−a, n = card I and K > 0 be the proved radius-uniform cutoff derivative constant. The
proof selects C = (nK² + αnK + c + 1)/α before r and obtains

`Σᵢ ∫Bᵣ ‖Gᵢ‖² ≤ C (r⁻¹)² ∫B₂ᵣ ‖ψ‖²`.

The explicit B1 mass guard matters at r = 1/2: compact-local L² on an open ball alone does not
supply it. The source's ambient H¹-local regularity can. The 3/2 outer bump scale retains strict
support inside B₂ᵣ and B1. No extra a ≥ 0 assumption is introduced, and empty basis/zero dimension
is included. This supporting complex-potential estimate does not generalize the whole source
UCP theorem to complex coefficients.

All three pinned libraries were checked before the ingredients. Mathlib native Schwartz IBP,
ordinary product derivatives, basis trace, actual L² inner products and norm-square algebra are
reused. Physlib's adopted Sobolev carrier remains compatible. Alpha's Hydrogen Green identity
has stronger classical C²/polynomial assumptions; its Klein–Gordon EnergyFields has a different
hyperbolic PDE and classical derivative data. Neither is assumed as a rough-state endpoint.
Exact candidate declarations, file hashes and fit limits are in
[`AUD-SRC-048`](../audit/source-library-provenance.md#aud-src-048).

The [new complete companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex)
gives all six supporting derivations. Earlier companion mathematics and historical audit receipts
are preserved; their current-scope appendices are updated separately. Bounded validation is
[`AUD-VAL-155`–`157`](../audit/trusted-base-audit.md#aud-val-155), not a repository-wide build.

First-derivative infinite-order mass decay is now supplied by section 20. Proposition 2.1's
density-point/Sobolev/dyadic assembly, Lemma 2.2(ii), alternate weak-equation encoding compatibility,
corrected Carleman and its source-version/Hardy obligations, propagation/UCP/nonvanishing and
concrete electronic HK remain separate. The abstract strict-state equality result and both reusable
HK interfaces remain independent of these analytic obligations.

## 20. First-derivative infinite-order mass decay

`GARRIGUE2018-UCP-LEM-014`, `exists_gradient_mass_decay_of_weak_eq`, proves the final implication
in corrected v7, §2 Step 2, Lemma 2.2(i), proof p. 6, for the stated first-order weak equation
and ordinary local function/derivative representatives. No new weak or Sobolev carrier is introduced.

Write M(r) = ∫Bᵣ‖ψ‖² and A(r) = Σᵢ∫Bᵣ‖Gᵢ‖². Assume every real nonnegative original mass-decay
order: M(t) ≤ Bₛ tˢ for 0 < t ≤ 1, with Bₛ > 0 chosen before t. The proved uniform estimate
provides K > 0 before the order and radius. For any desired real q ≥ 0 choose input order q+2,
then Cq = K B(q+2) 2^(q+2) > 0. For every 0 < r ≤ 1/2,

`A(r) ≤ K r⁻² M(2r) ≤ K r⁻² B(q+2) (2r)^(q+2) = Cq r^q`.

Actual inner gradient integrability is retained from the proved estimate; no finiteness follows
merely from a totalized integral inequality. The half-unit neighborhood suffices for the local
infinite-order conclusion, without claiming gradient integrability on the full open B1. The input
mass hypothesis is written directly for the ordinary local ψ, so no original global-L² premise
is added to fit `HasInfiniteOrderZero`; that established predicate is unchanged. The explicit B1
mass guard, a < 1,c > 0, complex test-slot convention, zero dimension and arbitrary outside values
are retained. No extra a ≥ 0, H² or classical derivative assumption is introduced.

Native `Real.mul_rpow`, `Real.rpow_add`, `Real.rpow_two` and positivity supply all additional
algebra, for real as well as integer orders. Fresh all-three-library candidates/hashes and fit
limits are in [`AUD-SRC-049`](../audit/source-library-provenance.md#aud-src-049). The
[complete companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-014-gradient-infinite-order-decay.tex)
gives the full proof and local/carrier interpretation; affected validation and bounded renders
are [`AUD-VAL-158`–`160`](../audit/trusted-base-audit.md#aud-val-158).

This closes the first-derivative mass-decay implication for this explicitly selected weak
formulation, not alternate second-order equation compatibility or Lemma 2.2(ii). Proposition
2.1, corrected Carleman and its unresolved source-version/Hardy inputs, propagation/UCP,
nonvanishing and concrete electronic HK remain unproved. Source/human acceptance, scientific
validation and publication authority are not conferred by the kernel or bounded self-review.

## 21. Critical Sobolev on actual local cutoffs

A dimension-restricted Sobolev prerequisite for Proposition 2.1 is now proved. Let n > 2,
q > 0 and 1/q = 1/2 − 1/n. The generic additions live in the Mathlib-shaped
[`Analysis/FunctionalSpaces/SobolevInequality.lean`](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/SobolevInequality.lean),
not a new wavefunction or Sobolev framework.

| Supporting ID | Proved content |
|---|---|
| `ANALYSIS-GNS-LEM-001` | native basis reconstruction, Parseval and finite Cauchy–Schwarz control smooth fderiv L² by sqrt(Σ basis derivative L² energies); actual integrability first, empty basis included |
| `ANALYSIS-GNS-LEM-002` | native smooth compact GNS and finite-seminorm conversion give genuine q-power integrability and its bound; no rough-input embedding is assumed |
| `ANALYSIS-GNS-LEM-003` | simultaneous function/derivative L² approximation, a.e. subsequence and guarded Fatou prove actual original-function H¹ Lq membership and power bound, with one positive constant before the input |
| `GARRIGUE2018-UCP-LEM-015` | construct the actual local cutoff state and transport critical Lq/power integrability; its exact kinetic correction A−L ≥ 0 gives the bound for ηψ |

For an actual global H¹ input u, write P for the proved original-function realization and Dᵢ
for the proved first weak derivative realization. One C > 0 gives

`∫ ‖Pu‖^q ≤ (C sqrt(Σᵢ ‖Dᵢu‖₂²))^q`.

Actual power integrability is obtained before deriving Lq membership. Native Bessel toLp stores
J¹u, not Pu. No classical derivative, H², compact support of u or supplied H¹ embedding is used.
For the scalar local source function ψ and its ordinary weak basis representatives Gᵢ, the
constructed cutoff v satisfies Pv = ηψ a.e. and

`Σᵢ ‖Dᵢv‖₂² = A−L ≥ 0`, and `∫ |ηψ|^q ≤ (C sqrt(A−L))^q`,

where A = Σᵢ∫‖ηGᵢ‖² and L = Σᵢ∫ηDᵢ²η‖ψ‖². Individual A/L integrability is returned. The
constant precedes every allowed cutoff, whose topological support is compact inside B1. No
potential/PDE, original global-L²/H¹/H² or original zero-boundary-trace premise is required by
this Sobolev prerequisite. Values of the original function outside B1 may remain arbitrary.

This is the critical p = 2 route for n > 2, not all dimensions of the printed Proposition 2.1.
It follows the Sobolev mechanism in de Figueiredo–Gossez's Proposition 3 proof, pp. 344–345,
which Garrigue adapts in corrected v7 §2 Step 1 p. 5. Native smooth GNS is reused and its rough
closure is proved; it is not substituted for the rest of the author's UCP proof. Physlib's
adopted carrier is compatible, while the inspected Alpha classical Green and Klein–Gordon
energy candidates do not discharge the rough prerequisite. Exact native candidates, file hashes
and source assumptions are in [`AUD-SRC-050`](../audit/source-library-provenance.md#aud-src-050).
The [complete four-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex)
and [`AUD-VAL-161`–`163`](../audit/trusted-base-audit.md#aud-val-161) record exposition and
bounded affected validation, not a repository-wide build.

**Still open:** quantitative cutoff kinetic control by doubled-ball mass, zero-set Hölder,
fixed density-point selection, translated weak-domain/form transport and dyadic assembly;
lower-dimensional cases; alternate equation encoding; Lemma 2.2(ii); corrected Carleman and its
source-version/Hardy obligations; propagation/UCP/nonvanishing and concrete electronic HK.
No historical HK statement, proof, stable ID or reusable interface is changed.

## 22. Cutoff kinetic control and a.e. zero-set Holder

This section closes the quantitative kinetic and zero-set Hölder prerequisites left open in
section 21; its then-current remaining-work list is historical. **Proposition 2.1 remains
unproved.** No density-point, normalized-volume contraction or dyadic endpoint is assumed.

Corrected v7 §2 Step 1, Proposition 2.1 p. 5, refers to the de Figueiredo–Gossez positive-measure
mechanism, whose Proposition 3 proof p. 344 uses Hölder/Sobolev, local gradient energy and the
relative complement volume. The direct energy input here is Garrigue's Lemma 2.2(i), proof p. 6;
its fixed a < 1 is not replaced by an arbitrarily small form coefficient. The original
Caccioppoli proof remains uninspected; no historical acquisition is needed for this step.

### 22.1. Exact kinetic cancellation and quantifiers

`GARRIGUE2018-UCP-LEM-016`,
`exists_cutoff_kinetic_bound_of_weak_eq`, retains the explicit first-order complex weak equation,
ordinary local ψ/Gᵢ, the norm-potential compact-smooth form, a < 1,c > 0 and actual B1 mass.
For the energy-produced actual v, with α = 1−a > 0,

\[
 T(v)=\sum_i\|D_iv\|_2^2=A-L,\qquad
 \alpha A\le J+\alpha L+c\|Pv\|_2^2
 \quad\Longrightarrow\quad\alpha T(v)\le J+c\|Pv\|_2^2.
\]

There is no L ≥ 0, a ≥ 0 or absolute-correction premise. With uniform cutoff derivative bound
B and m = card I, choose C_K = (mB²+c+1)/(1−a) > 0 **before** 0 < r ≤ 1/2. Actual integrable
majorants and strict cutoff support give

\[
 \|Pv\|_2^2\le M(2r),\quad J\le mB^2r^{-2}M(2r),\quad
 T(v)\le C_Kr^{-2}M(2r),\qquad M(t)=\int_{B_t}|\psi|^2.
\]

The cutoff is real, compact, valued in [0,1], equal to one on the inner closed ball, and supported
strictly inside B₂ᵣ and B1, including r = 1/2. Zero dimension is allowed. Original global
measurability/L²/H¹/H², classical derivatives and original zero boundary trace are not added.

### 22.2. Native finite-set Hölder and actual a.e. zero transport

The new Mathlib-shaped subject
`ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean`
contains `ANALYSIS-HOLDER-LEM-001/002` in semantic `ProjectKoios.MeasureTheory`.
For arbitrary μ and normed additive codomain, actual global MemLp f q μ with finite q ≥ 2 and
μ(s) finite gives actual square integrability and

\[
 \int_s\|f\|^2\,d\mu\le\mu(s)^{1-2/q}\operatorname{lpNorm}_q(f)^2.
\]

Native exponent comparison is applied on μ restricted to s; actual L² membership precedes
integral algebra. Extended seminorm and measure-power factors are finite before real conversion.
Neither ambient finite measure nor nonzero set measure is required. The q = 2/null-set case
retains the native convention 0^0 = 1. If Z is measurable and f = 0 a.e. on Z, integrable-set
decomposition removes s∩Z and replaces the measure factor by μ(s minus Z). No pointwise-zero
representative or finite μ(Z) is assumed. This module imports only Mathlib and has the actual
Garrigue consumer below, not a forwarding facade or second Lp framework.

### 22.3. Critical doubled-radius mass comparison, not yet density decay

`GARRIGUE2018-UCP-LEM-017`, `exists_zero_set_mass_bound_of_weak_eq`, assumes n > 2 and a positive
finite critical q with 1/q = 1/2−1/n. It derives q > 2 and 1−2/q = 2/n. Apply the proved generic
actual-H¹ Sobolev bound **to the same state v from the kinetic construction**, not an independently
chosen cutoff state. With Sobolev constant S > 0, genuine q-power integrability gives
lpNorm_q(Pv)² ≤ S²T(v). A.e. realization and vanishing transport to Pv on Z; η = 1 on Bᵣ
identifies the actual inner mass. The ball/complement volumes are finite. Thus one C = S²C_K > 0
precedes **every Z and every radius** and gives

\[
 M(r)\le C\operatorname{vol}(B_r\setminus Z)^{2/n}r^{-2}M(2r),
 \qquad0<r\le\tfrac12.
\]

The source radii are exactly r and 2r. Actual B1 mass remains explicit, and actual inner mass
integrability is returned. Original ψ remains weak-local and may have arbitrary outside values.
Complex potentials are allowed only in this norm-controlled supporting statement, not promoted
as a generalization of all source UCP claims.

Fresh exact native candidates and the bounded Mathlib/Physlib/PhyslibAlpha fit are
[`AUD-SRC-051`](../audit/source-library-provenance.md#aud-src-051). The
[complete four-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex)
and [`AUD-VAL-164`–`166`](../audit/trusted-base-audit.md#aud-val-164) separate exposition, affected
compilation, axiom coverage, controls, pins, preservation and bounded renders. They do not imply
a repository-wide build, independent acceptance or publication authority.

**Still open:** ball-volume scaling and a fixed density-point choice; translated ordinary weak
domains/forms; order-dependent thresholds/radii and finite dyadic iteration; lower-dimensional
cases; alternate equation encoding; Lemma 2.2(ii); corrected Carleman/source/Hardy obligations;
propagation/UCP/nonvanishing and concrete electronic HK. The historical strict HK1964 declarations
and both reusable HK interfaces remain independent and unchanged.

## 23. Volume normalization, fixed density point and origin contraction

This closes the native volume and fixed-point prerequisites left open at the preceding checkpoint,
not the actual translation/dyadic assembly. **Proposition 2.1 remains unproved.** The source route
is corrected v7 Proposition 2.1 p. 5, adapting de Figueiredo–Gossez Proposition 3 proof p. 344,
especially (10). Its fixed density point precedes every small threshold and scale. Direct energy
still comes from Garrigue Lemma 2.2(i), proof p. 6, with fixed a < 1; a density threshold is not
an arbitrarily-small replacement potential-form coefficient.

`ANALYSIS-VOLUME-LEM-001` in the matching native-shaped
`MeasureTheory/Measure/Lebesgue/EqHaar.lean` proves, for positive finite n and r > 0, ε ≥ 0,

\[
 \mu(\overline B_r(x)\setminus Z)\le\varepsilon\mu(\overline B_r(x))
 \quad\Longrightarrow\quad
 \mu(B_r(x)\setminus Z)^{2/n}r^{-2}
 \le\mu(\overline B_1(0))^{2/n}\varepsilon^{2/n}.
\]

Closed-ball/complement measures are finite before real monotonicity; only open-complement
inclusion in the closed complement is used, not boundary equality. Exact native Haar scaling
and positive-radius real-power cancellation prove the result, including ε = 0, with no π/Γ
evaluation needed. The lemma is not a Sobolev/PDE statement and does not include n = 0.

`ANALYSIS-DENSITYPOINT-LEM-001/002`, in the matching native-shaped
`MeasureTheory/Covering/DensityTheorem.lean`, instantiate native Haar doubling and closed-ball
density. A measurable positive-measure Z, possibly infinite in measure, contains **one fixed x**
with the native density-one limit as r → 0+. Restricted measure nonzero makes its a.e. filter
nontrivial before extracting x ∈ Z. The point precedes every threshold; no pointwise ψ(x) = 0
is inferred from a separate a.e. zero-set premise. Generic density includes zero dimension.
At a supplied density point, each ε > 0 has 0 < ρ ≤ 1/2 before all 0 < r ≤ ρ, giving the actual
closed-complement bound above. Continuous real conversion at one, positive finite ball measure,
finite intersection/complement decomposition and a right-neighborhood interval are all proved.
The scalar bridge needs no extra Borel premise once its measurable/Haar/limit data are given.
Both generic modules import only Mathlib and have actual Garrigue consumers; no new predicate,
carrier, facade or accepted-upstream-port claim is introduced.

`GARRIGUE2018-UCP-LEM-018`, `exists_relative_zero_set_mass_bound_of_weak_eq`, retains every
weak-local/PDE/form hypothesis of the preceding mass comparison, fixed a < 1,c > 0 and actual
B1 mass. For n > 2 and positive finite critical q, take the old positive K and the actual positive
finite unit-ball volume ν. The new C = K ν^(2/n) > 0 precedes Z, ε and r. Then

\[
 M(r)\le C\varepsilon^{2/n}M(2r),\qquad0<r\le\tfrac12.
\]

Actual inner mass integrability, strict cutoff guards and unchanged radii r,2r are retained.
No a ≥ 0, signed-correction bound, original global L²/H¹/H²/measurability or zero trace is added.
The old estimate already applies energy/Sobolev to the same state; no new independent witness
is identified. Complex V is allowed only for these norm-controlled supporting steps, not as a
generalization of the full source UCP theorem.

`GARRIGUE2018-UCP-LEM-019`, `exists_arbitrarily_small_mass_doubling_of_density`, **assumes the
fixed origin** has the native density-one limit for a measurable a.e. zero set. For each κ > 0,
choose p = 2/n > 0 and ε = (κ/C)^(1/p) > 0, so C ε^p = κ. The proved threshold bridge gives
0 < ρ ≤ 1/2 before every 0 < r ≤ ρ and hence actual inner integrability and

\[
 M(r)\le\kappa M(2r).
\]

The origin is fixed before κ. This is not an assumed infinite-order or dyadic endpoint. Native
positive-set selection of x does not itself transport the weak PDE/form hypotheses to that x.
This gap is explicitly retained, as is finite dyadic iteration with actual initial mass and
intermediate-radius monotonicity; no competing pointwise UCP route is introduced.

Exact pinned Mathlib/Physlib/PhyslibAlpha candidates/hashes and source delta are
[`AUD-SRC-052`](../audit/source-library-provenance.md#aud-src-052). The
[complete five-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex)
and [`AUD-VAL-167`–`169`](../audit/trusted-base-audit.md#aud-val-167) separate affected compilation,
axiom/admission coverage, pins, controls, preservation, ownership and bounded renders.
This is not a repository-wide build, independent review, canonical source acceptance or publication.

Still open: actual translated weak-function/domain/test/form transport, with exact derivative
norm preservation so no a ≥ 0 shortcut is introduced; finite dyadic decay and arbitrary-radius
mass monotonicity; lower-dimensional cases; alternate equation encoding; Lemma 2.2(ii);
corrected Carleman/sequel/Hardy obligations; propagation/UCP/nonvanishing and physical electronic
HK. Existing `HasInfiniteOrderZero`, ordinary-function/global-L² distinctions, historical HK1964
and both reusable HK interfaces are unchanged.

## 24. Centered norm mass, finite iteration and the selected scalar reduction

This is one coherent descendant batch, not a replay of section 23's historical acceptance.
The selected **real-potential scalar n>2 implication** is now proved under the explicit
first-order complex compact-smooth weak equation and actual ordinary weak derivative
representatives. Full printed dimensions/weak encodings, Carleman/UCP/nonvanishing and physical
HK are not claimed. In particular, the former translation-first obligation was induced by the
origin wrapper, not an asserted step of the cited proof; this route keeps all original functions
and coordinates and does not need it.

The source theorem is
[`exists_infinite_order_mass_point_of_positive_measure_zero_set`](../../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean),
`GARRIGUE2018-UCP-THM-001`. With actual compact-local L² ψ and Gᵢ on all E, guarded ordinary
first weak derivative equalities, real locally L¹ V, and each R-window's fixed a_R<1,c_R>0 form
bound, the explicit first-order weak equation and a measurable nonzero-volume a.e. zero set give

\[
 \exists x_0\in Z,\quad\forall k\in\mathbb R,\ k\ge0\ \Longrightarrow\
 \exists C_k>0,\quad\forall\,0<r\le1,\quad
 \int_{B(x_0,r)}|\psi|^2\le C_k r^k,
\]

with actual square integrability at every tested radius. The point precedes all orders,
thresholds and radii; the conclusion does not assert ψ(x₀)=0 for a chosen representative.
Critical q>0 is constructed from n>2, not supplied as an unproved existence premise.

### Original coordinates and actual terminal mass

1. Native density selects one fixed x₀ in Z, including when vol(Z) is infinite.
2. Set R=‖x₀‖+2. B(x₀,1) lies in the original-coordinate B(0,R) form window.
3. Native compact-test inclusion proves ordinary first weak derivative restriction to that
   window. This is neither translation of ψ/G/V nor an assumed distribution-restriction package.
4. Whole-space compact-local L² supplies actual square integrability on the compact closed
   centered unit ball, hence on its open ball. Compact-local data on an open unit ball alone
   would not justify terminal mass at r=1/2.
5. Variable-window admissibility and exact energy, the existing arbitrary-center scaled cutoff,
   same-state actual H¹ Sobolev, a.e. zero-set Hölder and guarded Haar scaling give every positive
   uniform centered contraction at this point. The signed correction cancels without a≥0/L≥0.
6. Actual bounded-radius mass monotonicity and finite dyadic induction give every real order.
   For k≥0 use κ=2^(-k), choose ρ before r, then a finite j with ρ≤2^j r≤2ρ≤1. Every input
   intermediate scale is at most ρ, and the final mass is actually finite. The positive bound
   (M(1)+1)ρ^(-k) covers k=0, zero mass, noninteger orders, exact dyadic endpoints and ρ≤r≤1.

### Exact declaration presentation and ownership

All old IDs/propositions/proofs remain unchanged. New kinds reflect their presentation: thirteen
supporting lemmas and one principal theorem, not fourteen principal theorem promotions.

| New ID | Exact declaration suffix | Scope |
|---|---|---|
| `ANALYSIS-DYADIC-LEM-001` | `Asymptotics.exists_rpow_bound_of_arbitrarily_small_doubling` | finite scalar upper-bound principle; for signed profiles not absolute-value vanishing |
| `ANALYSIS-MASS-LEM-001` | `MeasureTheory.monotoneOn_integral_ball_sq_norm` | actual bounded-radius centered norm mass |
| `ANALYSIS-MASS-LEM-002` | `MeasureTheory.exists_ball_sq_norm_rpow_bound_of_doubling` | actual norm mass, all real orders |
| `ANALYSIS-GNS-LEM-004` | `MeasureTheory.exists_positive_critical_exponent` | positive finite q constructed from natural n>2 |
| `ANALYSIS-LOCAL-LEM-026` | `Distribution.lineDerivOp_ofFun_eq_on_open_of_eq_on_top` | genuinely locally integrable real Banach-valued functions, native test inclusion |
| `GARRIGUE2018-UCP-LEM-020` | `potential_form_bound_on_sobolev_one_on_ball` | signed a,c form closure in an R-window |
| `GARRIGUE2018-UCP-LEM-021` | `exists_admissible_cutoff_test_on_ball_of_weak_eq` | actual η²ψ test, not global cutoff PDE |
| `GARRIGUE2018-UCP-LEM-022` | `exists_cutoff_energy_identity_on_ball_of_weak_eq` | exact energy and signed Green correction |
| `GARRIGUE2018-UCP-LEM-023` | `exists_centered_cutoff_kinetic_bound_of_weak_eq` | actual same cutoff kinetic state; mass guard explicit |
| `GARRIGUE2018-UCP-LEM-024` | `exists_centered_zero_set_mass_bound_of_weak_eq` | centered critical Sobolev/Hölder control |
| `GARRIGUE2018-UCP-LEM-025` | `exists_centered_relative_zero_set_mass_bound_of_weak_eq` | finite Haar normalization; no ball-boundary identity |
| `GARRIGUE2018-UCP-LEM-026` | `exists_centered_arbitrarily_small_mass_doubling_of_density` | point fixed before every positive contraction |
| `GARRIGUE2018-UCP-LEM-027` | `exists_centered_mass_decay_of_density` | proved finite norm-mass iteration applied to scalar weak data |
| `GARRIGUE2018-UCP-THM-001` | `exists_infinite_order_mass_point_of_positive_measure_zero_set` | one point before all real orders; real V, n>2, explicit weak interface |

Generic results live in
[`Pow/Asymptotics.lean`](../../ProjectKoios/Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean),
[`Bochner/Set.lean`](../../ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Integral/Bochner/Set.lean),
[`SobolevInequality.lean`](../../ProjectKoios/Mathematics/ForMathlib/Analysis/FunctionalSpaces/SobolevInequality.lean)
and [`LocalSobolev.lean`](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Distribution/LocalSobolev.lean),
using native carriers and only Mathlib/same-staging imports, with real consumers. These are not
upstream-accepted placements. Source assembly remains in Garrigue, not the DFT core.

### Spin-polarized and SOC boundary

The shared mass theorem uses Ψ:X→F with any native normed additive F and any measure; atoms and
incomplete codomains are allowed. It can therefore be instantiated on native spin Hilbert spaces
without componentwise scalar bookkeeping. The complete-real-Banach weak-restriction lemma and
existing generic complex-Hilbert Sobolev are likewise reusable. Existing
[`SpinDensity/Continuum.lean`](../../ProjectKoios/QuantumMechanics/SpinDensity/Continuum.lean)
retains matrix-density, frame and collinearity interfaces.

This does not extend scalar energy/UCP to a coupled Pauli or SOC Hamiltonian. Such models still
need their own specified operator/domain/energy and applicable continuation proofs. SOC need not
conserve separate up/down channels; no collinearity is assumed. Nonzero Ψ and AΨ=0 do not force
a matrix A=0, so potential recovery depends on the allowed scalar/magnetic/SOC variations and
common-ground-state/degeneracy hypotheses. No scientific-validation or uniqueness claim is added.

### Complete proofs and separate evidence

The [complete generic five-proof companion](../../proofs/Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/ANALYSIS-DYADIC-LEM-001-centered-norm-mass.tex)
and [complete source nine-proof companion](../../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-THM-001-centered-positive-measure-reduction.tex)
explain every ingredient. Only the prior volume/density companion's scope appendix changes.
Exact native candidates, immutable hashes and source locators are
[`AUD-SRC-053`](../audit/source-library-provenance.md#aud-src-053); targeted/audit/control/render/
preservation evidence is [`AUD-VAL-170`–`172`](../audit/trusted-base-audit.md#aud-val-170), not a
repository-wide build, independent review, accepted transcript/reference or publication.

```mermaid
flowchart TD
  data["Actual ordinary local psi and first weak derivatives<br/>real locally L1 V and fixed form data on every origin window"]
  q["Construct positive finite critical q from n above 2"]
  point["Select one native density point x0 in the a.e. zero set<br/>before every order and radius"]
  window["R equals norm x0 plus 2<br/>native test inclusion, not PDE translation<br/>actual centered unit mass from compact closed ball"]
  energy["Same actual centered cutoff state<br/>admissible test, exact energy and signed correction cancellation<br/>actual Sobolev and zero-set Holder"]
  relative["Guarded finite Haar cancellation<br/>every positive uniform contraction at x0"]
  finite["Native norm-valued bounded mass monotonicity<br/>proved finite dyadic induction, all real nonnegative orders"]
  result["Selected scalar real-V n above 2 theorem<br/>one fixed point and positive constants before radii"]
  limits["Not all printed dimensions or weak encodings<br/>not Carleman, UCP, spin/SOC operators or physical HK"]
  data --> window
  point --> window
  q --> energy
  window --> energy
  energy --> relative
  point --> relative
  relative --> finite
  finite --> result
  result --> limits
```

## 25. Actual weak-local H2 derivative-mass transfer

The authorized next coherent batch now proves the selected **corrected-v7 Lemma 2.2(ii)**
implication (statement pp. 5–6; product/absorption proof p. 6). It starts with supplied original
mass flatness at an arbitrary fixed center and transfers it to actual first weak derivative
and Laplacian masses. Earlier prospective “Lemma 2.2(ii) remains” statements describe their
historical tranches, not this new selected endpoint. The earlier n>2 positive-measure theorem
and its weak interface are not broadened.

### Inputs and exact conclusion

Fix a finite real orthonormal basis, center x₀ and open Ω with `closedBall x₀ 1 ⊆ Ω`.
The original ψ is complex, genuinely compact-local L² on Ω, and its guarded ordinary
`Distribution.ofFun` satisfies the native local-H² predicate. V is real and genuinely
compact-local L² on the same Ω. The ordinary equation is
`∑ i, ∂_(b i) (∂_(b i) (ofFun Ω ψ)) = ofFun Ω (fun x ↦ V x • ψ x)`.
For all compact-smooth f the supplied fixed form bound is

\[
 \int_{B(x_0,1)} |V|^2|f|^2
 \le a\|\Delta f\|_2^2+c\|f\|_2^2,\qquad a<1,\ c>0.
\]

Assume original mass decay at every real k≥0 with a positive constant before all 0<r≤1.
The final supporting lemma selects **one** actual family G of ordinary first weak derivatives
before all orders/radii, proves actual local L² of Vψ, and returns actual tested-ball square
integrability and positive Cg,CΔ before every radius with

\[
 \sum_i\int_{B(x_0,r)}|G_i|^2\le C_g r^k,\qquad
 \int_{B(x_0,r)}|V\psi|^2\le C_\Delta r^k\quad(0<r\le1).
\]

No original global L²/H¹/H², classical rough derivative, zero trace, outside measurability or
pointwise vanishing is inferred. The compact closed-ball guard supplies actual terminal masses;
local data solely on the open unit ball would not. The functions ψ,V,G,H, coordinates and weak
equation remain unchanged. These new supporting results impose no dimensional threshold;
this does not extend the earlier positive-measure theorem to lower dimensions/other encodings.

### Actual prerequisites, not endpoint packages

- Native Bessel `orderInclusionCLM`, `toL2OfNonnegCLM`, `laplacianToL2CLM`
  (`ANALYSIS-DENSITY-DEF-009`–`011`) preserve the same distribution and give continuous actual
  original/Laplacian L² realizations. The stored native `toLp` is J^s u, not u. Public projection
  equations, not opaque-definition unfolding, prove module-boundary compatibility.
- `ANALYSIS-DENSITY-LEM-016`–`023` identify those maps, prove one compact-smooth H² sequence
  controlling both norms and exact weak Green/interpolation. Native Δ and Fourier 2π stay exact.
  Complete complex Hilbert codomains include spin Hilbert spaces; no coupled PDE is inferred.
- `ANALYSIS-LOCAL-LEM-027` upgrades the same actual H¹ cutoff from actual weak G,H data to H²
  and its a.e. Laplacian product. `028/030` extract/trace in any complete real Banach codomain;
  genuine local-integrability guards precede finite `ofFun` additivity and injectivity.
  `029` proves the compact terminal-mass guard without completeness.
- `ANALYSIS-FORM-LEM-007` uses actual H² approximation, an a.e. subsequence and guarded Fatou
  to prove weighted integrability and signed-a,c form extension. It does not establish an
  unbounded square-root/form-order theorem or a new physical operator domain.
- `ANALYSIS-NORM-LEM-001`–`004` prove Young, finite sums and relative error (signed remainder);
  `ANALYSIS-L2-LEM-001`–`003` prove actual norm/mass and supported/restricted representative
  estimates for arbitrary measure, without codomain completeness. Two
  `ANALYSIS-ASYMPTOTIC-LEM-001/002` prove half-to-unit extension and free-parameter real-order
  upper interpolation. Signed upper profiles are not absolute-value flatness statements.

### Source API and proved mechanism

All nine names below are in `ProjectKoios.Analysis.UniqueContinuation.Garrigue`, with kind
`lemma`, not new principal `theorem` declarations.

| ID suffix | Exact source declaration | Proved role |
|---|---|---|
| `LEM-028` | `exists_centered_cutoff_two_localization_data` | same actual state, strict support, p=ηΣHii, q=ΣηiGi, t=(Δη)ψ, actual Δ cutoff=p+t+2q and quantitative norms |
| `LEM-029` | `exists_centered_cutoff_two_apriori_bound` | genuine fixed unit masses give a positive radius-uniform H² Laplacian bound |
| `LEM-030` | `exists_centered_gradient_interpolation_bound` | actual H² Green/Cauchy–Schwarz and every positive Young parameter |
| `LEM-031` | `exists_centered_gradient_mass_decay_of_weak_hessian` | original order 2k+4, α=r^(-(k+4)), guarded powers and actual unit mass give gradient order k through r=1; no V/PDE needed |
| `LEM-032` | `squared_potential_form_bound_on_sobolev_two` | actual indicator-potential L² and H² weighted closure, signed a,c unchanged |
| `LEM-033` | `squared_potential_controls_centered_cutoff_trace` | guarded ordinary trace=Vψ a.e.; squared form applied to that same actual cutoff |
| `LEM-034` | `exists_centered_laplacian_caccioppoli_of_squared_form` | derive max(a,0), positive Young parameter and absorption denominator, coefficient eight and actual doubled-radius mass control |
| `LEM-035` | `exists_centered_laplacian_mass_decay_of_squared_form` | original/gradient order k+4 and actual unit trace mass give Laplacian order k through r=1 |
| `LEM-036` | `exists_centered_derivative_mass_decay_of_squared_form` | native weak-H² extraction once, genuine local L² of Vψ and both actual all-real-order mass estimates |

Writing N for basis cardinality, the actual cutoff estimates give

\[
 \|q\|_2^2\le NK^2r^{-2}M_G(2r),\quad
 \|t\|_2^2\le N^2K^2r^{-4}M_\psi(2r),\quad
 M_G(r)\le2T(u)+2NK^2r^{-2}M_\psi(2r).
\]

The genuine H² Green inequality `T(u) ≤ ‖P₂u‖₂ ‖L₂u‖₂` and compact unit masses prove

\[
 M_G(r)\le\alpha M_\psi(2r)+A\alpha^{-1}r^{-4}+Br^{-2}M_\psi(2r).
\]

This proves the gradient endpoint without treating “By i)” as an already implemented unbounded
operator-order bridge. For the Laplacian, the proved norm inequality has cross coefficient eight:

\[
 \|x+y+2z\|^2\le(1+\alpha)\|x\|^2
 +2(1+\alpha^{-1})\|y\|^2+8(1+\alpha^{-1})\|z\|^2.
\]

From source a<1 derive A=max(a,0)<1, δ=(1−A)/2>0 and γ=1−A(1+δ)>0, before all radii.
Relative control of p by the squared form then yields
`γ ‖p‖₂² ≤ 2(1+δ⁻¹)‖t‖₂² + 8(1+δ⁻¹)‖q‖₂² + c‖P₂u‖₂²` and hence
`M_L(r) ≤ C r⁻⁴ (Mψ(2r)+MG(2r))`. No a≥0 is added and no mass is cancelled.
The p. 6 printed-four scalar comparison fails for a=9/10, α=1/18, x=40, y=z=1
(16641/10>1634 although a(1+α)<1); this typed arithmetic diagnostic is **not** a PDE/source-
lemma counterexample. The qualitative source mechanism is retained with a valid looser constant.

### Proofs, evidence and remaining work

All three constructions and 31 new supporting lemmas have full proofs across the five
[companions indexed in `AUD-SRC-054`](../audit/source-library-provenance.md#aud-src-054), not
only outlines or tactic transcripts. Exact immutable 28-path candidate receipts include Mathlib,
Physlib **and Alpha**, with their actual hypotheses and limits; bounded searches are not absence
claims. Earlier companions, mathematical declarations and receipt prefixes are preserved.
`AUD-VAL-173`–`175` separate current affected-target/Audit/pin/control, preservation and 22-page
bounded rendering evidence from historical full builds and independent/human/scientific/rights/
publication acceptance. Fourteen new typed controls plus three named helpers cover spinor H²,
atomic measure, empty real-Banach window, signed/fractional/unit profiles, zero dimension and
negative a, a nonzero centered cutoff with arbitrary outside values, and the native final
assembly on an a.e.-zero spike with ψ(x₀)=I and real potential inside the window.

Remaining work includes alternate weak-encoding equivalence, the unbounded form-order bridge,
fractional/configuration and physical-domain bindings, corrected sequel/Carleman/Hardy parameter
and normalization reconciliation, cutoff limits and applicable UCP/nonvanishing, then actual
physical HK. No scalar lemma establishes coupled Pauli/SOC continuation or matrix-potential
recovery; AΨ=0 with Ψ≠0 does not imply A=0. Historical strict HK1964 and both conditional HK
interfaces remain separate. No protected Git, owner, rights or publication action is included.

```mermaid
flowchart TD
  data["Actual local psi and native ordinary weak H2<br/>one center; compact closed unit ball inside open window"]
  representatives["Extract one actual G,H family<br/>guarded finite trace and terminal masses"]
  flatness["Supplied original mass flatness<br/>every nonnegative real order"]
  state["Same actual cutoff upgraded to H2<br/>original and Laplacian L2 realizations<br/>exact product p+t+2q"]
  green["Proved H2 Green and Young interpolation<br/>original order 2k+4 gives gradient order k"]
  form["Real local L2 V and squared smooth form<br/>one H2 approximation and guarded Fatou<br/>actual same-state trace control"]
  absorption["Signed a below 1<br/>derive max(a,0), positive delta and gamma<br/>valid error coefficient eight"]
  result["Original and gradient order k+4 give Laplacian order k<br/>actual terminal masses extend both to unit radius"]
  limits["Selected derivative-mass implication only<br/>not Carleman, UCP, physical HK or coupled SOC"]
  data --> representatives --> state
  state --> green
  state --> form --> absorption
  green --> result
  absorption --> result --> limits
  flatness --> green
```
