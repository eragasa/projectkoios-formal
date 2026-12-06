# Lean-checked physics foundation — including PhysKit

**Scheduling: selected-case support.** Follow the [root priority queue](../index.md#current-priority). Supply only the physical state/domain, units, normalization or geometry contract needed by the selected [operator-reduction benchmark](../operator-reduction/protocol.md), rather than starting a whole-PhysKit migration or every foundation item below. Historical source/build observations are retained as historical, not refreshed by this organization.

## Direction and scope

Build the physics-bearing capabilities of **`projectkoios-physkit`**, the reusable numerical layers and **`ksdft2effmass`** on explicit **Lean-checked mathematical models and results**. Formalization is a foundation of the design, not just a certificate attached after a calculation.

This is a program direction and checklist, **not a claim that all existing physics or runtime code is already verified**. Lean checks the encoded mathematical propositions under their assumptions; it does not establish the empirical truth of a physical approximation, measured constants or material parameters. Plotting, storage and orchestration retain their ordinary software contracts; physics-bearing claims must trace to their mathematical model and actual proof scope.

Use the existing [ecosystem ownership boundary](../../ecosystem-architecture.md). Formal owns reusable models/proofs, numerical soundness and crosswalks; PhysKit owns its runtime representations and models; Numerics/Optimization owns its numerical backends/algorithms; KSD owns application science and calculations. This does not introduce a shared Python superclass, another physics runtime, a workflow engine, a new Lean dependency in production packages or a competing source catalog.

Before rebuilding numerical foundations, use the [library reuse evaluation](../numerics/library-evaluation.md). FloatLib and selected kernel-only LeanCert APIs are promising candidates; their import/axiom, compatibility and runtime-refinement boundaries must be qualified before adoption. The [authorized numerical-library probe](../numerics/library-probe.md) closes selected compatibility and logical proof checks, not the physical-model or Python-runtime correspondence.

Related tracks:

- [DFT/HK/KS foundations](../dft/index.md), organized using Garrigue's thesis;
- [KSD theory and numerics](../ksdft2effmass/index.md);
- [numerical error, reductions and SIMD](../numerics/index.md);
- [rounding models and error-free transformations](../numerics/floating-point.md).

## 1. Verification chain for each physics capability

```text
explicit physical-model assumptions and mathematical definitions
→ kernel-checked identities, invariants and analytical results
→ proved approximation/algorithm/error statements
→ explicit runtime refinement or checked-data boundary
→ application under its actual model, units, domain and validity regime
```

- [ ] For each supported physics contract, identify its exact definitions, assumptions, conventions, invariants and claimed result before implementing or promoting a numerical counterpart.
- [ ] Reuse adequate pinned Mathlib/Physlib/PhyslibAlpha models and existing Formal declarations; add narrow semantic mathematics only where genuinely missing. Do not prove projections of an assumed endpoint package and call that the underlying physics proof.
- [ ] Record the physics/source-to-Lean-to-runtime correspondence using existing manifests, crosswalks and owner architecture pages, not a new runtime registry or control plane.
- [ ] Keep unproved, conditional and not-yet-bound capabilities explicit. A Python class, unit tag, tolerance test, source citation or successful package build does not discharge a Lean premise.
- [ ] State the implementation link precisely: a model theorem, a proved algorithm refinement, a verified extraction/compiler boundary, or a particular checked certificate. These are different guarantees; checking one result does not verify every execution of a Python implementation.
- [ ] Compose the layers only after identifying their actual carriers, hypotheses and error terms; expose remaining physical or external obligations rather than claiming complete closure.

## 2. PhysKit is an explicit foundation target

Read-only owner inspection identifies the distribution/repository **`projectkoios-physkit`** and namespace **`projectkoios.physkit`**. The existing local checkout directory is named `physkit`; no replacement checkout or project was created.

- Branch `main`, commit `173ba998a0cf9ce2731182893d0e2118da9b35d8`.
- Tracked and visible-untracked status was clean; ignored/cache state was not exhaustively audited.
- Maintained source is `src/python/projectkoios/physkit/`; do not substitute legacy/mirrored source trees or regenerate their contents as part of this plan.
- KSD's inspected dependency pin is **`ed2e8118db9902316797d270305456735fab9712`**, an ancestor of this checkout, not the same revision. PhysKit's current declared Optimization pin is **`f0fa13693543c89b2c40f11583a1140df0cf7b0b`**, distinct from the Optimization snapshot in the numerics task. Do not infer cross-revision API compatibility or update pins automatically.

Bounded inspected surfaces:

| PhysKit source at the recorded commit | Foundation work |
|---|---|
| [Package architecture][physkit-architecture] | Inventory actual physics capabilities and their current ownership; not a whole-package proof audit. |
| [Units/quantities architecture][physkit-units] | Units, immutable real/complex quantities, affine versus multiplicative conversions and nondimensionalization. Pint compatibility is not a Lean proof of a model normalization. |
| [Periodic architecture][physkit-periodic] | Separate physical direct/reciprocal geometry from integer index domains and represented mechanics. |
| [`periodic/lattice/finite_domain.py`][physkit-domain] | Actual `FinitePeriodicDomain`, indexer, coordinate resolver and periodic-image resolver: positive extents, 1-D/2-D/3-D scope, last-axis-fastest ordering and Euclidean division. Integer coordinates do not themselves carry physical lengths. |

### 2.1 Units, coordinates and geometry

- [ ] Bind unit dimensions, conversion laws, affine offsets and coherent nondimensionalization to existing typed physical-unit models where adequate. Keep exact definitions and measured/empirically fitted constants with uncertainty distinct.
- [ ] Prove the selected direct/reciprocal basis, metric, volume, orientation and `2π` conventions, retaining their physical units and the hypotheses for nondegeneracy/invertibility.
- [ ] Bind finite integer domains, cardinality, indexing/resolution inverses and periodic wrap/quotient identities to the existing finite lattice carriers; cover negative coordinates and nonuniform axis extents without assuming unimplemented dimensions.
- [ ] Relate physical lattice vectors to integer labels through an explicit map, not a type-name coincidence. Include boundary phases, Bloch characters, sewing and quotient seams as selected.

### 2.2 States, operators and model physics

- [ ] Inventory the current quantum, periodic/solid-state, mechanics/wave and thermal/statistical model surfaces against existing Lean coverage. Uninspected models remain unreviewed, not absent or implicitly verified.
- [ ] Give each selected model actual state spaces, scalar products/measures, operator actions, units, domains and boundary conditions before spectral, dynamical or conservation claims.
- [ ] Prove the relevant normalization, Hermiticity/self-adjointness, symmetry, covariance, conservation or variational results under their exact hypotheses; finite matrix symmetry is not automatically essential self-adjointness of a continuum operator.
- [ ] Reuse existing oscillator, square-well, spin/Pauli, folding, frame/projector and spectral results where applicable. Keep model-specific interactions, spin/SOC couplings, thermal assumptions and continuum limits separate rather than assuming a universal physics wrapper.
- [ ] Make pedagogical and computational examples consume the same identified mathematical model; a notebook plot or agreement with a tabulated value is not a replacement proof.

### 2.3 Numerical realization and application

- [ ] Link grid, quadrature, finite-difference, Fourier, linear-algebra/eigensolver and optimization operations to exact algorithm specifications and justified approximation/error results.
- [ ] Add arithmetic/representation/reduction analysis for the actual backend, including exceptional values, range, subnormals, conditioning, FMA, scheduling and explicit SIMD/parallel semantics.
- [ ] Preserve nominal runtime identities and versioned records during any future owner migration; do not weaken exact-type or unit checks to make an old/new dependency pair appear compatible.
- [ ] Carry these contracts into DFT/KSD subspace selection, aligned differences, truncation, curvature/effective mass and continuum claims with their actual additional assumptions.
- [ ] Assess each proof/implementation link separately. Do not describe all PhysKit or KSD code as verified because one model theorem, certificate or test suite passes.

## 3. First foundation tranche and sequencing

- [ ] Freeze the actual PhysKit/KSD/Numerics source-version tuple and existing public contracts. Resolve version-specific fit before any adoption; source inspection does not authorize a dependency migration or edits in another owner repository.
- [ ] Select the smallest PhysKit finite-domain/index/periodic-image contract and map it to existing finite quotient/product carriers, with exact index ordering and source/API locators.
- [ ] Prove the missing cardinality, inverse-index and Euclidean-wrap statements rather than duplicating existing library constructions. Add a real non-Audit consumer and full companions.
- [ ] Connect physical reciprocal scaling/units to the selected Fourier/hopping consumer, then the [finite-interpolant curvature tranche](../ksdft2effmass/applications/periodic1d-isolated-band/curvature/index.md). Its mathematics may proceed under explicit supplied data while runtime bindings remain open.
- [ ] Preserve the thesis-led DFT analytic route as future/deferred; resume only through a separately selected task. Neither a whole-PhysKit rewrite nor completion of every physical DFT theorem is a gate on already well-scoped exact finite work.

Each later tranche must have a specific mathematical exit, affected targets and a truthful implementation/evidence boundary. Do not turn this broad direction into unbounded simultaneous repository edits or mark an entire package Lean-checked from a first successful slice.

## 4. Historical Formal integration baseline

This is the recorded 2026-12-01 checkpoint, not the current source tree or a new build claim. Current proof/build status remains in the [existing audit ledger](../../audit/trusted-base-audit.md).

A repository-wide **`LEAN_NUM_THREADS=1 lake build` passed on 2026-12-01**, reusing populated `.lake` state with no dependency update, cleanup or new worktree:

- 9,481 Lake jobs; 23 existing warnings in six byte-preserved older modules, not a warning-free build.
- Formal HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with uncommitted work.
- 212 owned Lean files; source-tree digest `000f166747ecc260c54925e5fbaa2ae284d84341d25e642fa6b0e232dc4e7a99` (sorted relative path, space, file SHA-256, newline).
- Lean 4.36.0 / Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/PhyslibAlpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`.
- `lean-toolchain` SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json` SHA-256 `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.
- Pin inspection passed; audit coverage reports 1,696 proved lemma/theorem rows and 1,715 unique named axiom reports. The build's reports are axiom-free or use only `propext`, `Classical.choice` and `Quot.sound`; report coverage includes constructions/metadata, not just physics theorems.
- Retained full-build log SHA-256 `178ebe7766ea8faf4f31651926e3bb58ac4d1d50d9c29e8dbd0589dc45b01f5c`.

This is a full **Formal build** of the recorded Lean tree, not a release freeze or fresh recompilation of every cached dependency. Subsequent changes in this planning tranche are Markdown only and preserve that Lean tree and configuration. No PhysKit/KSD/Optimization tests or benchmarks, QE/Wannier90 calculations or new physics proofs were performed. The build does not close the open Carleman/UCP, physical HK/KS, PhysKit refinement or effective-mass obligations.

## 5. Per-tranche completion checklist

- [ ] Exact source/model/algorithm statement, assumptions and adaptation delta are recorded.
- [ ] Relevant pinned library APIs are inspected and reused; model-neutral additions have native semantic placement rather than a broad catch-all namespace or compatibility facade.
- [ ] Complete kernel-accepted proofs, stable presentation kinds/IDs, manifest/crosswalk records, textbook companions and truthful schematics accompany any new mathematical results.
- [ ] Changed Lean modules, bounded consumers and audit targets pass; source/pin identity, axiom/admission coverage, rendering and preservation evidence are recorded. Apply full-build escalation gates rather than rebuilding the repository for each local proof edit.
- [ ] Runtime refinement, checked data, numerical tests, benchmarks and scientific acceptance are distinguished, with remaining gaps visible. No publication, release, commit/push, dependency change or protected production execution follows automatically from this checklist.

[physkit-architecture]: https://github.com/eragasa/projectkoios-physkit/blob/173ba998a0cf9ce2731182893d0e2118da9b35d8/docs/architecture/projectkoios/physkit/index.md
[physkit-units]: https://github.com/eragasa/projectkoios-physkit/blob/173ba998a0cf9ce2731182893d0e2118da9b35d8/docs/architecture/projectkoios/physkit/units/index.md
[physkit-periodic]: https://github.com/eragasa/projectkoios-physkit/blob/173ba998a0cf9ce2731182893d0e2118da9b35d8/docs/architecture/projectkoios/physkit/periodic/index.md
[physkit-domain]: https://github.com/eragasa/projectkoios-physkit/blob/173ba998a0cf9ce2731182893d0e2118da9b35d8/src/python/projectkoios/physkit/periodic/lattice/finite_domain.py
