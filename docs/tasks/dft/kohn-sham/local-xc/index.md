# Kohn–Sham local-XC pilot: declaration and import map

**Status: DEFERRED — DFT is future work; no code migration performed.** Operator reduction is the current work and architecture pilot. The mapping below is retained as a non-active DFT draft, not an approved placement or implementation tranche. In particular, the earlier whole-file Physics candidate below does not establish the required declaration-level separation of reusable local-functional concepts, the local-density approximation and the Kohn–Sham 1965 argument. This draft is supplementary to the [scientific layer cake](../../../../architecture/scientific-layers.md). It selects the local exchange-correlation contribution associated with source (2.3) and (2.7), not the full Kohn–Sham variational derivation. Names, stable IDs, exact propositions, proof status, imports and working Ragasa modules are unchanged. The [source/API map](../../../../api-maps/kohn-sham-1965.md) and [manifest](../../../../theorem-manifest.md) remain the existing scope/status authorities.

## 1. Source and actual argument

W. Kohn and L. J. Sham, *Self-Consistent Equations Including Exchange and Correlation Effects*, Physical Review 140, A1133–A1138 (1965), DOI `10.1103/PhysRev.140.A1133`. The six-page scan is the existing source of [`AUD-SRC-030`](../../../../audit/source-literature.md#aud-src-030) / [`AUD-SRC-032`](../../../../audit/source-literature.md#aud-src-032--kohnsham-local-equations-and-actual-operator-binding), SHA-256 `71df6859ee7cb1619b34d6ab87d82516735ae48a6213cc1a6f608eb81810b779`. PDF pages 1–2, printed A1133–A1134, were visually rechecked for this bounded map; no acquisition, transcript acceptance or canonical References resolution occurred.

The source chooses the local approximation in (2.3), p. A1133, and defines the ordinary chemical-potential derivative in (2.7), p. A1134:

$$
E_{\mathrm{xc}}^{\mathrm{LDA}}[n]=\int n(\mathbf r)\epsilon_{\mathrm{xc}}(n(\mathbf r))\,\mathrm d\mathbf r,
\qquad
\mu_{\mathrm{xc}}(u)=\frac{\mathrm d}{\mathrm du}\bigl[u\epsilon_{\mathrm{xc}}(u)\bigr].
$$

The source's intervening argument uses stationarity of the total energy, a zero-particle-number variation (2.4), and the kinetic contribution to obtain the constrained expression (2.5). It then identifies the local effective potential and passes to the noninteracting one-particle equations. Equations (2.3)/(2.7) alone are not a printed proof of a dominated-integral theorem, a full Euler equation or SCF convergence. The product expansion $\mu_{\mathrm{xc}}(u)=\epsilon_{\mathrm{xc}}(u)+u\epsilon'_{\mathrm{xc}}(u)$ is a local calculus consequence of the displayed derivative definition, not an additional numbered source theorem.

The existing Lean proof isolates a rigorous **local contribution** to that argument: ordinary product differentiation followed by the scalar chain rule and differentiation under the integral along $n_t=n+t\eta$. Explicit integrability, measurability and domination are supplied in Lean. This is a conditional analytic realization of the local term, not a completed faithful implementation of the whole source stationarity argument. The physical adequacy of the local approximation and a uniform-gas parameterization are not proved by choosing an arbitrary real function $\epsilon_{\mathrm{xc}}$.

The auxiliary source transcription was used only as navigation and was checked against those page images. It remains an agent-proofread draft with human acceptance pending and redistribution uncleared. Its current local projection has no available Git metadata at the inspected location; no current Notes branch/commit/clean-tree identity is asserted. The PDF digest matches the existing Formal source record. Private custody paths, renders and hashes stay in development receipts, not a new public asset or literature registry.

## 2. Six selected declarations

All six currently live in [`ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean`](../../../../../ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean), documented at its exact [mirrored source path](../../../../architecture/lean/ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md), namespace **`ProjectKoios.DensityFunctionalTheory.KohnSham`**. The proposed common code destination is **`ProjectKoios/Physics/DensityFunctionalTheory/KohnSham/LocalDensity.lean`**, while preserving that established declaration namespace and all IDs. This target path is not created here. A filesystem/module prefix is distinct from the mathematical declaration namespace.

| Stable ID | Exact local name in the namespace above | Current location | Prospective owner / reason |
|---|---|---|---|
| `DFT-KS-LDA-DEF-001` | `ldaEnergyDensity` | lines 80–81 | Physics: chosen local energy density $g(u)=u\epsilon_{\mathrm{xc}}(u)$; its physical meaning is not supplied by generic multiplication |
| `DFT-KS-LDA-DEF-002` | `ldaChemicalPotential` | lines 83–85 | Physics: ordinary scalar derivative of the chosen LDA energy density, source (2.7) |
| `DFT-KS-LDA-DEF-005` | `ldaExchangeCorrelationEnergy` | lines 114–117 | Physics: volume integral of the chosen local model on adopted `Space 3`, source (2.3) |
| `DFT-KS-LDA-LEM-001` | `hasDerivAt_ldaEnergyDensity` | lines 87–96 | Physics model lemma using the existing Mathlib product rule; its proposition mentions `ldaEnergyDensity` |
| `DFT-KS-LDA-LEM-002` | `ldaChemicalPotential_eq` | lines 98–102 | Physics model lemma identifying the chosen chemical potential under the same differentiability premise |
| `DFT-KS-LDA-LEM-007` | `hasDerivAt_ldaExchangeCorrelationEnergy` | lines 168–205 | Physics application of generic chain/dominated-integral calculus to the actual LDA model |

This classification does **not** move LDA-specific named propositions into `Math/` merely because their proofs use calculus. Doing so would make generic mathematics import physical definitions. Their generic mathematical ingredients already exist in Mathlib, so this pilot needs no new Math wrapper, generalized lemma, carrier or mirrored copy.

## 3. Mathematical layer: reuse, do not duplicate

Pinned Mathlib is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The actual native declarations and relevant source types were inspected, not inferred from documentation names:

| Native API | Pinned source / role |
|---|---|
| `HasDerivAt.mul` | `Mathlib/Analysis/Calculus/Deriv/Mul.lean:254–257`; apply to the identity function and the supplied differentiable $\epsilon_{\mathrm{xc}}$ |
| `HasDerivAt.comp` and derivative of an affine scalar path | ordinary derivative/chain calculus used directly by the existing Lean body |
| `hasDerivAt_integral_of_dominated_loc_of_deriv_le` | `Mathlib/Analysis/Calculus/ParametricIntegral.lean:569–589`; derivative under an integral with explicit neighborhood, measurability, integrability, derivative-bound and derivative hypotheses |

No local `ProjectKoios/Math/...` file is proposed just to re-export these declarations. The target Mathlib-shaped subject homes are derivative multiplication and parametric integrals; any genuinely missing future mathematical result requires its own actual consumer and statement review. The numerical/arithmetic layer has no new task in this exact analytic pilot: a totalized real integral and an exact derivative theorem are neither quadrature nor floating-point execution.

Physlib/PhyslibAlpha remain pinned at `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The physical model reuses the existing `Space 3`, measure and operator ecosystem rather than creating a parallel state or unit framework. A bounded filename search of both pinned source roots found no `DensityFunctionalTheory` subject path. Thus `PhyslibAlpha/DensityFunctionalTheory/KohnSham/LocalDensity.lean` is at most a **proposed future subject home**, not an existing upstream API, qualified contribution or permission to modify the checkout. The first implementation must resolve that placement/layout amendment explicitly rather than claim an already-existing mirror.

## 4. Exact assumptions and conclusion to preserve

`LEM-001` and `LEM-002` require `DifferentiableAt ℝ εxc n`. They do not infer differentiability from a physical uniform-gas interpretation, establish regularity at vacuum, or select a numerical XC functional. `deriv` is totalized; defining the chemical potential does not discharge the differentiability hypothesis.

For `LEM-007`, keep the actual parameterization and all seven analytic hypotheses:

| Lean binder | Exact obligation |
|---|---|
| `εxc : ℝ → ℝ` | supplied local energy-per-electron function; no empirical validity supplied |
| `density direction bound : Space 3 → ℝ`, `s : Set ℝ` | supplied real profile, affine path direction, derivative envelope and parameter neighborhood |
| `hs` | `s ∈ nhds (0 : ℝ)` |
| `hmeas` | eventually near $t=0$, $r\mapsto g(n(r)+t\eta(r))$ is a.e. strongly measurable for `volume` |
| `hint` | integrability of $r\mapsto g(n(r))$ |
| `hμmeas` | a.e. strong measurability of $r\mapsto\mu_{\mathrm{xc}}(n(r))\eta(r)$ |
| `hbound` | for a.e. $r$ and every $t\in s$, $\|\mu_{\mathrm{xc}}(n(r)+t\eta(r))\eta(r)\|\le\mathrm{bound}(r)$ |
| `hb` | integrability of `bound` |
| `hε` | for a.e. $r$ and every $t\in s$, ordinary differentiability of $\epsilon_{\mathrm{xc}}$ at $n(r)+t\eta(r)$ |

Its exact conclusion is **both** integrability of the derivative density and a scalar `HasDerivAt` statement at zero:

$$
\mu_{\mathrm{xc}}(n)\eta\in L^1,
\qquad
\left.\frac{\mathrm d}{\mathrm dt}E_{\mathrm{xc}}^{\mathrm{LDA}}[n+t\eta]\right|_{t=0}
=\int\mu_{\mathrm{xc}}(n(r))\eta(r)\,\mathrm dr.
$$

The current `hε` is a sufficient, potentially stronger regularity requirement than differentiability of the product $g(u)=u\epsilon_{\mathrm{xc}}(u)$ alone, especially at vacuum density. Do not silently remove it during a path move or infer it from the source's uniform-gas interpretation. A future formulation stated directly in terms of $g'$ requires its own statement/ID review rather than changing the attached proposition of `LEM-007`.

This is not a Fréchet derivative on a density Banach space. The lemma does not impose zero mass on $\eta$, nonnegative density along the path, orbital representability or a Coulomb/kinetic variation. Do not add these as hidden premises or claim them as conclusions. The separate `DFT-KS-LDA-LEM-008` establishes an integral particle-number identity under its own integrability/zero-mass hypotheses, not physical path admissibility or the full constrained Euler equation.

## 5. Source-argument boundary and the Papers layer

The source correspondence is (a) the chosen local approximation, (b) the ordinary chemical-potential definition, and (c) an explicitly hypothesized analytic justification for the local contribution along a path. The source's use of the **total** stationary energy to derive (2.5) additionally requires the actual kinetic/Hartree variations, admissible density/orbital domains and constrained stationarity. Those are not established by the selected six declarations and remain open in the existing source/API map.

A prospective `ProjectKoios/Papers/KohnSham1965/` leaf should consume reusable physical/model results only when it owns genuine source-specific argument correspondence or instantiation. This pilot does **not** justify duplicating these six declarations under paper names, moving reusable physical definitions into a paper namespace, adding an import-only attribution facade, or assuming the missing Euler endpoint. Keep existing source attribution in the physics module and crosswalk. A future faithful full-stationarity argument needs actual proof of the missing steps, its own precise scope and appropriate complete exposition; a same-conclusion theorem or a folder label is insufficient.

Consequently the minimum code placement map has **one prospective Physics file move, zero new Math wrappers, zero forced Papers alias modules and zero numerical implementation**. The current mapping documentation—not invented Lean code—records the bounded source correspondence. Canonical References identity and human/scientific acceptance remain independent and unresolved where already recorded as such.

## 6. Earlier whole-file candidate and observed import cone — not an approved migration

The following records the earlier **path-only** candidate, not an accepted semantic split. A whole-file move would retain the existing mixed roles and must be reconsidered at declaration level if this future work resumes. It is not the current operator-reduction task. A six-declaration split is not the minimum path-only migration. The current file owns **18 declarations: ten definitions and eight lemmas**, with Hartree/effective-potential/energy consumers in the same file. Moving its reusable physics together avoids needless API splits or circular imports. The move-only candidate preserves the other twelve declarations as collateral scope, without changing their statements:

- `DFT-KS-LDA-DEF-003/004/006/007/008/009/010`: `coulombKernel`, `hartreePotential`, `hartreeEnergy`, `electrostaticPotential`, `ldaEffectivePotential`, `ldaTotalEnergy`, `ldaDoubleCountingCorrection`.
- `DFT-KS-LDA-LEM-003/004/005/006/008`: `hartreePotential_congr_ae`, `ldaEffectivePotential_congr_ae`, `ldaEffectivePotential_eq`, `ldaTotalEnergy_eq_eigenvalueSum`, `integral_densityVariation_eq`.

| Mapping element | Freeze for an eventual move-only tranche |
|---|---|
| Old file / module | `ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean` / `ProjectKoios.DensityFunctionalTheory.KohnSham.LocalDensity` |
| Candidate new file / module | `ProjectKoios/Physics/DensityFunctionalTheory/KohnSham/LocalDensity.lean` / `ProjectKoios.Physics.DensityFunctionalTheory.KohnSham.LocalDensity` |
| Declaration namespace | preserve `ProjectKoios.DensityFunctionalTheory.KohnSham`; do not add `Physics` to established constant names merely because the module path changes |
| Constants / IDs | all 18 exact declarations and their existing `DEF`/`LEM` IDs; no reclassification, new aliases or hypothesis changes |
| Current imports of moved file | retain `ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumDensity`, `Mathlib.Analysis.Calculus.Deriv.Mul`, `Mathlib.Analysis.Calculus.ParametricIntegral` for a pure path move |
| Current mirrored source documentation | `docs/architecture/lean/ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md` |
| Candidate moved mirror | `docs/architecture/lean/ProjectKoios/Physics/DensityFunctionalTheory/KohnSham/LocalDensity.md`; follows the actual source path, not the unchanged declaration namespace |
| Old path | remove only in the actual authorized migration; no forwarding compatibility module |

The existing `ContinuumDensity` import also brings higher KS density/functional dependencies into the file. Whether a later decomposition can depend on a smaller adopted space/measure surface is a separate proof/import review; do not silently combine that cleanup with the first path-only move.

Source-level import inspection over the current 217 owned Lean files finds exactly **three direct consumers** that would need their import of the old module changed:

1. [`AtomicOperator.lean`](../../../../../ProjectKoios/DensityFunctionalTheory/KohnSham/AtomicOperator.lean).
2. [`ProjectKoios/DensityFunctionalTheory.lean`](../../../../../ProjectKoios/DensityFunctionalTheory.lean).
3. [`ProjectKoios/Audit.lean`](../../../../../ProjectKoios/Audit.lean).

The bounded reverse-import closure is **five modules**: the moved `LocalDensity` module, `AtomicOperator`, [`FiniteOperator`](../../../../../ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteOperator.lean), `ProjectKoios.DensityFunctionalTheory`, and `ProjectKoios.Audit`. `FiniteOperator` imports `AtomicOperator` rather than directly importing `LocalDensity`. The package root `ProjectKoios.lean` is narrow and does not import the DFT root; do not add a new root import merely to make the new directory visible. This is a source import map, not a newly compiled-environment or unused-import proof.

```mermaid
flowchart TD
    audit["Audit<br/>direct consumer"] --> local["Current LocalDensity<br/>18 declarations; six in this pilot"]
    dft["DensityFunctionalTheory root<br/>direct consumer"] --> local
    atomic["AtomicOperator<br/>direct consumer"] --> local
    finite["FiniteOperator<br/>bounded transitive consumer"] --> atomic
    audit --> atomic
    audit --> finite
    dft --> atomic
    dft --> finite
    local --> continuum["Existing ContinuumDensity import<br/>preserved in a pure path move"]
    local --> product["Mathlib HasDerivAt.mul<br/>existing generic mathematics"]
    local --> integral["Mathlib dominated parametric integral<br/>all hypotheses remain explicit"]
```

## 7. Implementation gates and current validation

Before any move, resolve the target `Physics/` placement amendment and its proposed Alpha subject provenance, freeze old/new paths and unchanged declaration namespace, and review all 18 bodies and the direct/transitive consumer set. Inspect references in the manifest, module/source maps, diagrams and any proof-document discovery/resolver paths; unchanged constant names do not by themselves prove that every path-based consumer still works. Do not invent a migrated dossier or assume the compendium discovers modules solely from declaration namespaces.

During a future code migration, compile the moved module and all five affected modules as appropriate, replay all eight existing LDA named axiom reports and the relevant audit, inspect pins/admissions, review source/crosswalk links and generated state, and verify all unaffected source bytes. Apply the existing root/package/toolchain/shared-foundation full-build escalation gates explicitly before implementation; this planning map neither waives them nor authorizes a toolchain/dependency change. Commands against a not-yet-created target are plans, not successful validation receipts.

The source-document mirror contains current module documentation only; this migration plan lives separately under `docs/tasks/dft/kohn-sham/local-xc/`. General Lean verification architecture lives outside the mirror at [`docs/architecture/lean-verification.md`](../../../../architecture/lean-verification.md).

This pass changes documentation only and does not create `Math/`, `Physics/` or a per-work Papers Lean module, alter `AGENTS.md`/Lake configuration, or perform a migration. There is no new mathematics, axiom, dependency, numerical execution or theorem-status claim to replay, so no Lean build is needed or run. Exact source/pin/declaration/import/link inspection and a rendered source-defined Mermaid diagram validate the map. The working `Ragasa2026A` family and the provisional in-progress `2026a` label are outside this pilot and remain untouched; no completed/publication status is inferred.
