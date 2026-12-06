# DFT formalization plan — thesis-led decomposition

**Priority: FUTURE / DEFERRED.** The [root task queue](../index.md#current-priority) starts with the pre-DFT benchmark programme. Operator reduction and its existing BandGauge/representation/alignment work are current. Preserve the DFT/HK/KS results and reading plans below, but do not resume them or make them prerequisites for current operator reduction. The local-XC architecture draft is also deferred; no DFT Lean migration is active.

## Purpose and checklist conventions

Use **`Garrigue2020thesis`** as the organizing backbone for the DFT/Hohenberg–Kohn/Kohn–Sham track,
not as the sole authority or a replacement for existing work. Chapter locations below come from
the inspected table of contents; exact theorem hypotheses and paper-version equivalences still
require passage-level review. This is a working decomposition, not a completed thesis proof audit.

Build on the shared [Lean-checked physics foundation](../lean-checked-physics/index.md), explicitly
including PhysKit's units, geometry, states/operators and numerical realization. These contracts
need actual model proofs and implementation bindings, not trust inferred from Python library use.

- [x] Establish the thesis chapter structure as the planning spine.
- [x] Preserve the existing formalization rather than restart it or rename declarations by chapter.
- [ ] Complete a statement-level crosswalk: thesis section/page/theorem → exact paper revision →
      existing Lean module/declaration → additional hypotheses → remaining obligation.
- [ ] Refine each queued chapter into a bounded source-to-proof tranche before implementation.

A checked **baseline** item records existing work under its documented assumptions, not a new
proof or a physical-model completion claim. An unchecked item is planned work, not a Lean admission.
The [declaration manifest](../../theorem-manifest.md), source audits and proof dossiers remain the
authorities for declaration status. Keep implemented definitions, proved conditional lemmas,
undischarged analytic hypotheses, numerical evidence and human acceptance separate.

## 1. Starting point — reuse, do not redo

- [x] Original strict HK argument: retain `DFT-HK1964-LEM-001` (state equality) and
      `DFT-HK1964-THM-001` (conditional a.e. potential recovery). The latter still requires actual
      operator/domain bindings and a.e. nonvanishing; state equality itself does not require UCP.
- [x] Retain `DFT-HK1964-THM-002`, the original density variational principle on its explicitly
      nondegenerate v-representable domain; do not replace it with constrained search.
- [x] Retain the abstract strict-ground-state interface `DFT-HK-THM-001` and the distinct actual
      shared-eigenstate a.e. interface `DFT-HK-SHARED-LEM-002`. Neither is an unconditional physical
      many-electron HK theorem. See the [shared-state map](../../api-maps/hohenberg-kohn-shared-eigenstate.md).
- [x] Retain abstract constrained-search results `DFT-CONSTRAINED-THM-001` and `002`; these do not
      construct physical density domains or prove independent minimizer existence.
- [x] Reuse the implemented local Sobolev, approximation, cutoff, form, energy and density-point
      machinery. `GARRIGUE2018-UCP-THM-001` gives the selected real scalar **n > 2** positive-measure
      zero-set → all-order mass implication, not strong UCP or all weak encodings.
- [x] Reuse `GARRIGUE2018-UCP-LEM-036`: the selected ordinary weak-H² derivative-mass implication
      with supplied original mass flatness and a compact closed-ball window. Preserve its disclosed
      H²-interpolation adaptation and proved coefficient eight rather than printed four.
- [x] Reuse existing continuum density/spin-density, finite-basis and local KS operator interfaces,
      including `DFT-KS-FUNCTIONAL-THM-001`. Supplied functionals, domains, ESA, filling or band-balance
      hypotheses remain supplied where the current declarations require them.
- [x] Reuse the existing `Garrigue2018a.v7` PDF/transcript/note in Notes and
      [Formal's read-only source consumer](../../architecture/python/projectkoios/formal/sources/index.md).

Detailed existing analytic scope: [Garrigue scalar UCP map](../../api-maps/garrigue-2018-scalar-ucp.md).
Existing KS scope and remaining analytic gates: [KS 1965 map](../../api-maps/kohn-sham-1965.md).

The bounded [local-XC architecture pilot](kohn-sham/local-xc/index.md) records source (2.3)/(2.7), six current declarations, exact analytic assumptions and a prospective one-file Physics migration with its actual import cone. This DFT draft is deferred and its earlier whole-file move candidate is not an approved semantic split; no code move or new Math/Papers wrapper is performed. It does not drive current operator-reduction work. Current module documentation remains in the [Lean source mirror](../../architecture/lean/ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md).
Application theory and numerical refinement: [ksdft2effmass formalization](../ksdft2effmass/index.md).
That track reuses the existing BandGauge work; the thesis is not claimed to cover its full
Bloch/Wannier, reduction and effective-mass theory.

## 2. Reading and source reconciliation — supports every phase

- [ ] Execute the [thesis reading task](garrigue2020thesis_reading/README.md): faithful
      original-language transcription, separate English translation of the French introduction,
      reading notes and explicit checked/unchecked page coverage.
- [ ] Execute [Garrigue2020a reading](garrigue2020a_reading/README.md): use the already available
      Pauli-sequel versions and identify the exact corrected-Carleman source for each adopted claim.
- [ ] Execute [Garrigue2020b reading](garrigue2020b_reading/README.md) for potential/state/density
      mappings; retain the 2020 preprint versus 2021 journal distinction.
- [ ] Execute [Garrigue2020c reading](garrigue2020c_reading/README.md) for interactions, spin and
      thermal results; retain the 2019 journal versus 2020 revision distinction.
- [ ] For each relied-on passage, record exact source identity, locator, hypotheses, mathematical
      role, differences between versions and current formal counterpart; do not infer equality of
      thesis chapters and papers from matching topics or theorem numbers.
- [ ] Inventory and reuse existing artifacts before acquiring, extracting or transcribing again.
      Preserve printed errors; keep translations, critical corrections and reading notes separate.
- [ ] Keep source material in `projectkoios-notes` through the existing owner boundaries. References
      owns identity/custody/rights, Ingestion owns processing/evidence, Obsidian owns guarded Notes
      projection, and Formal consumes it. Extend the consumer narrowly only when an actual artifact
      requires it; do not build another project, producer pipeline, catalog or workflow engine.

Whole-dissertation transcription is **not** a gate on work supported by an already inspected source
window. Missing current projection/readiness results stay explicit, but do not force a restart of
existing reading or proofs. No synthetic-fixture detour is part of this plan.

## 3. Part I, Chapter 1 — UCP and physical HK foundations

**Deferred future proof phase, not current work.** Thesis Chapter 1 begins at printed page 30. Start from the current
scalar route; magnetic/Pauli extensions are separate obligations, not consequences of scalar code.

### 3.1 Next bounded tranche: radial calculus and source reconciliation

- [ ] Build the exact statement/proof crosswalk for thesis §1.2.1 and §1.3, `Garrigue2018a.v7`
      equations (7)–(8), and the selected `Garrigue2020a` theorem/corollary revision. Check actual
      theorem numbers: publisher numbering differs from the arXiv numbering.
- [ ] Resume and successfully compile the existing radial/conjugation scratch; it has not yet
      established accepted production results. Do not replace failed checks with assumed endpoints.
- [ ] Prove the needed real-power/logarithmic profile derivatives and sign/convexity bounds under
      explicit radial-domain and parameter hypotheses.
- [ ] Prove quantitative exponential/logarithmic damping estimates with verified radii and constants.
- [ ] Prove first- and second-order exponential-conjugation identities, retaining the curvature
      term and genuine differentiability assumptions; distinguish scalar identities from PDE results.
- [ ] Check the pinned Mathlib, Physlib and PhyslibAlpha candidates for these exact prerequisites;
      record fit and limits, and place reusable results in narrow upstream-shaped semantic modules.

**Exit:** a complete compiling bounded prerequisite chain, source deltas and exact public interfaces;
not a Carleman or UCP completion claim.

### 3.2 Prove the actual corrected Carleman estimate

- [ ] Establish the logarithmic/spherical coordinate map, Jacobian, integration measure and actual
      radial/angular Laplacian transformation.
- [ ] Prove the conjugated-operator calculation, adjoints, symmetric/skew decomposition,
      commutators and integration-by-parts identities on the specified test domain.
- [ ] Prove large-parameter absorption with the source's quantifier order and explicit dependencies.
- [ ] Inspect the needed original Hardy sources and verify their hypotheses, Gamma constants,
      parameter ranges and normalization; preserve any access or coverage gaps.
- [ ] Prove the required fractional Hardy/Fourier interpolation and identify ordinary Δ under the
      pinned Fourier 2π convention. Do not substitute Bessel norms for original-function norms.
- [ ] Reconcile ball radii/support, loss parameters, square-root conversion of squared estimates,
      powers of τ and constants. Printed version discrepancies must be discharged or disclosed,
      not normalized away.

### 3.3 Close the weak-solution and nonvanishing route

- [ ] Establish any required compatibility/regularity bridge between the selected first-order
      weak interface and the ordinary weak-H² interface before composing the existing endpoints.
- [ ] Use one actual cutoff state and a genuine approximation sequence to pass the punctured
      compact-smooth estimate to the selected weak solution; prove weighted integrability first.
- [ ] Justify the ordered inner/outer cutoff and large-parameter limits without importing a
      ready-made Carleman/UCP package or adding unproved original global regularity.
- [ ] Derive strong continuation in the selected domain, with propagation/connectedness hypotheses
      and the exact supplied potential form bound.
- [ ] Combine the existing positive-measure and derivative-mass results only under compatible
      hypotheses; derive a.e. nonvanishing of the selected nonzero state. Do not infer representative
      pointwise values from a.e. facts or extend the n > 2 result without a separate proof.

### 3.4 Bind the result to an actual electronic HK model

- [ ] Construct the selected N > 0 configuration space, coordinate/measure identification, fixed
      interaction and common symmetry sector using native physical and functional-space carriers.
- [ ] Prove the required configuration-space/fractional form bounds for the chosen one-body and
      pair-potential class, including energy shifts, collision sets and coordinate transport.
- [ ] Establish the Hamiltonian realization, multiplier/operator domains and weak regularity
      required to apply the proved continuation result to the supplied physical eigenstates.
- [ ] Bind normalization, phase/ray semantics, density and the finite external-energy pairing to
      the concrete variational model; do not substitute a supplied scalar energy for that analysis.
- [ ] Use degeneracy-compatible non-strict comparisons in one common invariant sector to obtain
      the required shared-state relation; preserve the original strict HK1964 argument separately.
- [ ] Discharge the actual a.e. shared-eigenstate recovery premises and one-body shift/energy
      identity. A pointwise conclusion or ground-state existence is a separate result if claimed.

## 4. Part I, Chapter 2 — interactions, spin and thermal HK

**Queued.** Primary reading companion: `Garrigue2020c`. Thesis chapter begins at printed page 61.

- [ ] Separate scalar density, pair correlations, spin density/magnetization and thermal observables
      into distinct models with explicit allowed variations and degeneracy hypotheses.
- [ ] Decompose interaction/pair-correlation recovery into variational comparison, shared-state
      identities and the appropriate potential-identification argument.
- [ ] Specify the actual spin/Zeeman Hamiltonian and domains; identify which continuation statement
      applies and which field-recovery constraints are genuinely obtained.
- [ ] Formalize the source's matrix/nonlocal counterexample and partial spin results with their
      exact scope. Nonzero Ψ with AΨ = 0 does not imply matrix A = 0; scalar HK is not general SOC HK.
- [ ] Define the chosen thermal ensemble, admissible density matrices, entropy, trace/partition
      finiteness and temperature assumptions before proving thermal variational identities.
- [ ] Separate the joint potential/temperature-to-density/entropy claim from density-only claims;
      extract the exact assumptions of any positive-temperature uniqueness or stability result.

## 5. Part II, Chapters 3–5 — potential-to-density maps

**Queued.** Primary reading companion: `Garrigue2020b`; exact chapter/paper correspondence remains
an open crosswalk item. Chapter starts are printed pages 94, 101 and 136 respectively.

### 5.1 Chapter 3: binding potentials and path-connectedness

- [ ] Define the precise potential spaces, interactions, binding/threshold condition and topology;
      identify existing native operator/form constructions and missing physical bindings.
- [ ] Prove the required spectral/energy estimates and the source's path construction; do not
      replace the binding-potential set by all admissible potentials.

### 5.2 Chapter 4: smoothness and compact differential

- [ ] Separate the potential-to-ground-space projector, phase-dependent state, density and energy
      maps. Record spectral-gap/nondegeneracy and local versus global selection assumptions.
- [ ] Prove the potential inequalities, resolvent/projector dependence and differentiation in the
      exact source topologies; changing form domains and operator domains are distinct issues.
- [ ] Bind wavefunction/projector-to-density maps to existing representative-safe density carriers
      and prove their required regularity rather than just pointwise algebraic identities.
- [ ] Derive the claimed continuity, compactness and inverse ill-posedness with their full premises.
      Distinguish injectivity, surjectivity, representability and stability of inversion.

### 5.3 Chapter 5: degenerate perturbations

- [ ] Specify isolated spectral clusters, multiplicity, gaps and the relevant projector/state
      objects; do not assume a global single-valued ground-state density map in degenerate cases.
- [ ] Decompose the stated perturbation theorem and its application to the actual many-body
      Hamiltonian; distinguish finite-dimensional spectral algebra from analytic operator results.

## 6. Part III, Chapter 6 — KS regularization, duality and inversion

**Queued.** Thesis chapter begins at printed page 147. Use the existing KS interfaces as starting
points, not as a proof of this chapter. Reconcile later inverse-KS publications before adopting their
claims; no additional paper version or working key is selected by this plan.

- [ ] Fix the interacting/noninteracting density domains and actual kinetic and Coulomb functionals;
      distinguish pure-state, Slater and ensemble constrained searches and their representability.
- [ ] Prove the required lower bounds, compactness, minimizer existence and constrained-search
      identifications; abstract real infima do not supply these physical results.
- [ ] Define the chapter's pseudo-discrete regularizations of Levy–Lieb/Lieb and their precise
      primal/dual admissible spaces, gauge choices, attainment and limiting claims.
- [ ] Establish Hartree finiteness, bilinearity/symmetry and first variation under genuine integral
      hypotheses; L¹ density membership alone is insufficient.
- [ ] Establish orbital kinetic energy and admissible variations; derive weak Euler equations with
      multiplier matrices, their Hermitian property and canonical-orbital reduction.
- [ ] Prove any passage from weak equations to the actual self-adjoint operator domains; retain
      symmetry, essential self-adjointness and existence as distinct obligations.
- [ ] Derive the analytic band balance currently supplied to the KS double-counting identity.
- [ ] Prove the selected regularized inverse-potential construction and its exact convergence or
      attainability conclusion, without claiming universal noninteracting v-representability,
      lowest-level filling, excited-state HK uniqueness or SCF convergence for free.

## 7. Part III, Chapter 7 — algorithms and numerical investigations

**Queued after its analytic prerequisites.** Thesis chapter begins at printed page 169.

- [ ] Separate algorithm definitions and provable guarantees from the reported numerical experiments.
- [ ] Specify admissible states/potentials, discretization, optimization and normalization conditions;
      prove only the justified monotonicity/convergence/error conclusions for that model.
- [ ] Relate finite matrix problems to actual continuum operators with explicit approximation,
      domain and error bridges. Existing weak trial-space identities are not strong eigenstate or
      solver-validation results.
- [ ] Keep numerical execution and scientific/numerical validation with their owners. An exact
      checked certificate requires its own checker/soundness boundary; numerical plots are not proofs.

## 8. Per-tranche completion checklist

Use this list for each bounded proof tranche, not as a demand for a whole-thesis rewrite.

- [ ] Freeze the exact source statements, assumptions, locators and version/adaptation deltas;
      identify unresolved ambiguities before any principal source claim is promoted.
- [ ] Inventory and reuse the actual pinned library declarations, imports and physical carriers.
      Keep generic analysis source-neutral and semantic; keep source assembly and audit metadata local.
- [ ] Preserve established declarations, IDs, propositions and unrelated work. Use `LEM`/`lemma`
      for new supporting results and `THM`/`theorem` only for principal results.
- [ ] Complete actual proofs without admissions, scientific axioms, hidden endpoint assumptions or
      numerical bypasses; retain genuine integrability, representative and quantifier guards.
- [ ] Supply complete textbook companions, docstrings and conceptual proof schematics; update the
      existing manifest/crosswalk/inventory without presenting conditional results as unconditional.
- [ ] Compile changed modules, bounded consumers and the relevant audit; check pins, axiom/admission
      coverage, links, rendering and preservation. Separate targeted evidence from full builds and
      reuse eligible evidence; do not rerun historical exact-tree validators on descendants.
- [ ] Record bounded technical review and remaining obligations separately from independent/human,
      scientific, rights or publication acceptance. Protected actions require their own authorization.

## 9. Immediate next planning deliverables

- [ ] Finish the Chapter 1 theorem/lemma-level source-to-Lean crosswalk, starting with radial and
      Carleman prerequisites; explicitly mark existing results, conditional interfaces and open gates.
- [ ] Select the smallest coherent radial/conjugation proof batch and its affected validation targets.
- [ ] Begin the French-introduction reading/translation tranche without delaying already supported
      Chapter 1 work or restarting the existing 2018 reading material.
- [ ] Refine the later chapter checklists only as their source statements and prerequisites are read.

## 10. ksdft2effmass — application theory and numerics

Use the dedicated [theory-and-numerics checklist](../ksdft2effmass/index.md), alongside the [shared numerics work](../numerics/index.md). Preserve the existing KSD support inventory, source crosswalks and finite exact results rather than restarting them.

- [ ] Crosswalk the selected KS → subspace/Wannier → aligned operator → hopping reduction →
      effective-mass/continuum chain to exact owner specifications, existing Lean APIs and open gates.
- [ ] Develop the missing physical/analytic bridges while keeping projection, gauge alignment,
      truncation, spectral error and continuum approximation distinct.
- [ ] Formalize band derivatives, coordinate/units conversion, derivative-weighted truncation and
      effective-mass error under actual regularity/gap hypotheses; energy agreement alone is not
      curvature or mass agreement.
- [ ] Bind the actual numerical algorithms to discretization, solver, floating-point/reduction and
      parallel/SIMD contracts without transferring numerical or scientific authority into Formal.
- [ ] Select the proposed bounded finite-hopping curvature tranche against its existing KSD consumer;
      do not treat it as a converged silicon mass or change the current Chapter 1 priority implicitly.
