# Project Koios Formal tasks and priorities

[Directory guide](README.md) · [Current programme](operator-reduction/index.md) · [First benchmark contract](operator-reduction/protocol.md#first-contract-to-freeze)

Task documents are planning records, not theorem status, numerical evidence, scientific acceptance or publication readiness. The [declaration manifest](../theorem-manifest.md) remains the declaration-status authority. This page is the **single cross-track priority queue**; subject indexes contain the details, not competing global schedules.

## Current priority

**Current programme: operator reduction on controlled quantum benchmarks, ending at pre-DFT representations and a bounded HF application.** Existing DFT/HK/KS results are preserved, but new DFT foundations and the local-XC migration remain deferred. Do not make a whole-package rewrite, every continuum theorem or the long-term ICME chain a prerequisite for the first benchmark.

Read the queue top to bottom. “Next” and “Later” describe dependencies, not authorization to launch all workstreams concurrently.

| When | Work | Concrete exit / boundary |
|---|---|---|
| **Now** | [Freeze the first 1D Dirichlet-box contract](operator-reduction/protocol.md#first-contract-to-freeze), including the exact source/model and existing-proof crosswalk | One unambiguous physical parent, computational basis, retained frame, reduction procedure, comparison criterion, observable and bounded gap list; no numerical run is implied |
| **Next** | [Apply the method nontrivially in 1D](operator-reduction/benchmarks.md#nontrivial-tests-not-only-exact-recovery): first the box, then reuse the oscillator work | One common reduced candidate tested against spectral and aligned-operator criteria, with an observable and explicit error channels; exact eigenbasis recovery is only a control |
| **Next** | [Build the representation needed by the next case](operator-reduction/representations.md): 1D Bloch/plane waves and localized-orbital metrics | Freeze “Bloch box,” geometry and phases; distinguish basis size from retained rank; track nonorthogonal overlap instead of assuming every array is an isometric frame |
| **Later** | [Extend the benchmark ladder](operator-reduction/benchmarks.md) to 2D/3D and hydrogen | Explicit tensor, degeneracy, domain and bound-state assumptions; not blanket multidimensional or hydrogen-spectrum completion |
| **Pre-DFT endpoint** | [Frozen-reference HF](operator-reduction/hartree-fock.md#stage-a-frozen-reference-fock-operator), preferably a bounded helium case | Source-qualified orbital/density/integral contracts and a fixed reference Fock operator; include virtual/test states; the exact first-paper capstone remains to be frozen |
| **Deferred extension** | [Self-consistent reduced HF and H₂](operator-reduction/hartree-fock.md#stage-b-self-consistent-reduced-hf) | Separate nonlinear self-consistency, occupancy, solver and HF correlation/model error; not silently included in the frozen-reference result |
| **Deferred** | [DFT/HK/KS/XC foundations](dft/index.md) and material-specific KS/Wannier/dopant applications in [KSD](ksdft2effmass/index.md) | Retain results and source plans; reopen only through a separately selected slice, not as a gate on the current programme |
| **Long-term horizon** | [ICME and larger-scale bridges](icme/index.md) | Keep the architecture and selected electronic-to-transport direction, but do not start every scale or call it the next paper |

### Support only when the selected case needs it

- [Source reading](ksdft2effmass/theory/operator-alignment/index.md#source-reading-sequence): use References → Ingestion → Notes and exact source windows; retain blocked/proposed states and the stopped synthetic-fixture boundary. Neither all-book nor all-thesis completion is a blanket prerequisite for a supported bounded statement.
- [Numerics](numerics/index.md): selected quadrature, spectral, reduction and arithmetic obligations; reuse existing checked-dot/finite-curvature work rather than repeating library surveys or treating native FFI as executed.
- [Physics/PhysKit foundations](lean-checked-physics/index.md): actual units, geometry, normalization and state/domain bindings needed by the selected benchmark, not a whole-runtime migration.
- [Lean documentation](lean-docstrings-update/README.md): complete the affected module's documentation, proof companion and schematic with its mathematical tranche; a bulk corpus cleanup is not the first benchmark.
- [Existing curvature/capture work](ksdft2effmass/applications/periodic1d-isolated-band/curvature/index.md): preserve its analytic results and open runtime gate; no new capture or scientific execution follows from changing priorities.

## Where task detail belongs

| Directory | Role |
|---|---|
| [`operator-reduction/`](operator-reduction/index.md) | Current science question, first-paper direction, benchmark inventory, common protocol, representation tracks and staged HF |
| [`ksdft2effmass/`](ksdft2effmass/index.md) | Existing detailed theory, numerics, evidence bindings and application inventories; select only the leaves serving the queue above |
| [`numerics/`](numerics/index.md) | Shared owner-connected mathematical/numerical support, with its existing implementation and trust limits |
| [`lean-checked-physics/`](lean-checked-physics/index.md) | Shared physical-model, unit, geometry and runtime-refinement support |
| [`lean-docstrings-update/`](lean-docstrings-update/README.md) | Bounded documentation migration and historical checklist |
| [`dft/`](dft/index.md) | Deferred thesis-led DFT/HK/KS and source-reading work; existing proofs remain intact |
| [`icme/`](icme/index.md) | Long-term scales, bridges and later vertical slices |

Keep the scientific programme in subject pages, exact declaration status in manifests/audits, source-module architecture in its actual mirror and runtime/calculation authority with its owners. Do not create duplicate global backlogs, move source publications into Formal, or invent registries/workflow engines to implement this document order.

## Longer-term programme, not the immediate benchmark

Project Koios develops formally grounded electronic-structure and reduced-operator methods for defensible larger-scale models. The organizing principle is bounded **scale-bridge contracts**: identify the fine/coarse objects, preserved observables and invariants, assumptions and distinct model/discretization/solver/arithmetic errors. The full [scale map](icme/index.md#scale-map) lives with the ICME programme rather than ahead of the current task queue.

The selected first **multiscale** slice remains

```text
periodic Kohn–Sham parent
→ gauge-consistent retained band subspace
→ finite represented/reduced operator
→ band curvature and effective-mass tensor
→ selected envelope or transport operator
→ larger-domain simulation
```

That is the longer-term direction, not a replacement for the first box/oscillator/Bloch benchmarks or an instruction to resume DFT. It reuses existing BandGauge, quantum, solid-state, numerical and KSD work without asserting that the whole chain is proved.

## Sequencing and authority rules

1. Freeze the physical model, source revision, carriers, units and conventions.
2. State the parent/coarse models, actual reduction rule and bridge proposition before building abstractions.
3. Prove exact identities and invariants under explicit assumptions, reusing adequate native libraries and preserving established IDs/propositions.
4. Add model-reduction/truncation bounds and then the selected discretization, arithmetic and solver contracts without merging their error channels.
5. Bind selected runtime evidence only through an explicit reviewed refinement/certificate boundary; a task checklist does not authorize a new calculation.
6. Keep empirical adequacy, scientific acceptance, novelty and publication decisions separate from Lean checking. Extract generic abstractions only when concrete consumers justify them.

Formal owns reusable mathematics, proofs, audit metadata and checked refinement/certificate soundness. Scientific/runtime owners retain their models, calculations and interpretation. See [authority boundaries](../authority-boundaries.md), [formal versus numerical evidence](../formal-vs-numerical-evidence.md) and [ecosystem ownership](../ecosystem-architecture.md). Commit/push, dependency changes, owner mutations, protected execution, publication and scientific-validation claims remain separately authorized actions.
