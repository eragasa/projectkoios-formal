# ksdft2effmass — formalization work breakdown

**Scheduling:** use the [root priority queue](../index.md#current-priority). This tree is a supporting scientific work breakdown and later application inventory, not a second global execution queue. The current starting deliverable is the [1D box benchmark contract](../operator-reduction/protocol.md#first-contract-to-freeze).

For a selected source/model obligation, use the [concrete proof list extracted from the monograph TeX](proofs/index.md). It lists mathematical statements and source locations, with existing results to reuse in the [inventory](inventory.md).

The near-term [operator-reduction benchmark and pre-DFT representation plan](../operator-reduction/index.md) records the proposed first-paper direction and its box/Bloch/oscillator/hydrogen/HF ladder. It reuses this tree's theory, numerical and binding tasks without making new DFT foundations a prerequisite.

This is the program map for the **whole KSD scientific reduction chain**, not a single curvature task. Detailed work lives in the theory, numerics, runtime-binding and application directories below. Each has its own inputs, reusable mathematics, open obligations and exit condition.

The chain runs from a declared KS/model parent through retained subspaces, represented/Wannier operators, aligned pristine/doped comparison, reduced hopping models and band geometry to selected impurity/continuum models. Garrigue's thesis organizes the DFT/HK/KS foundations; it is not the source of every Bloch/Wannier, reduction or effective-mass claim. Independent finite results retain their supplied-data assumptions.

**Status:** documentation and research decomposition only. Existing proofs remain governed by the [declaration manifest](../../theorem-manifest.md). No package-wide verification, new theorem, runtime certificate, retained calculation, material validation or publication claim follows from this task tree.

## 1. Scientific theory

| Work package | Main obligation |
|---|---|
| [Parent models, geometry and units](theory/parent-models/index.md) | Define the actual KS/model parent, domains, physical branches and coordinate/unit conventions. |
| [Bloch subspaces and Wannier representations](theory/bloch-wannier/index.md) | Spectral isolation, projection/disentanglement, frames, localization and topology. |
| [Operator and frame alignment](theory/operator-alignment/index.md) | Common-space comparison, right-unitary gauges, transport, closure and perturbation stability. |
| [Fourier and hopping reduction](theory/hopping-reduction/index.md) | Finite quotient versus continuous interpolant, support/locality, truncation and reconstruction. |
| [Model adequacy and admissible classes](theory/model-adequacy/index.md) | Norms, identifiability, fit/model-class limits, common witnesses and decision semantics. |
| [Band geometry and effective mass](theory/band-geometry/index.md) | Band derivatives, degeneracy, Hessians, reciprocal conversion and inverse-mass conditioning. |
| [Defects and impurity operators](theory/impurity-operators/index.md) | Aligned defect extraction, locality, resolvents, secular roots and eliminated-sector errors. |
| [Continuum reduction](theory/continuum-reduction/index.md) | Envelope/long-wavelength limits, donor/acceptor channels, embeddings and approximation bounds. |

The [theory index](theory/index.md) records dependencies between these packages. Mathematical abstraction must not erase the physical parent, representation or assumptions being compared.

## 2. Numerical analysis and execution contracts

The [calculation-by-calculation worklist](calculations/index.md) covers all 25 packages currently indexed under the owner's `calculations/`, with explicit [Mathlib / Physlib / PhyslibAlpha bindings](calculations/libraries.md). The [box dispersion draft](calculations/box.md) starts actual analytical error work without claiming to verify the retained eigensolver or binary64 execution.

| Work package | Main obligation |
|---|---|
| [Parent discretization and sampling](numerics/discretization-sampling/index.md) | Plane waves/finite differences, boundaries, meshes, quadrature, aliasing and convergence. |
| [Spectral, subspace and SCF solvers](numerics/spectral-solvers/index.md) | Residuals, gaps, ordering, rank, polar/SVD stability and fixed-point versus solution error. |
| [Fourier transforms and parameter fitting](numerics/fourier-fitting/index.md) | Actual centered transforms, support inventories, least squares, conditioning and fit uncertainty. |
| [Curvature and mass estimation](numerics/curvature-and-mass/index.md) | Analytical/stencil/fit derivatives, derivative-weighted error and conditioned mass inversion. |
| [Arithmetic, parallelism and cost](numerics/arithmetic-execution/index.md) | Actual products/reductions, complex arithmetic, FMA, SIMD/tails, memory and measured performance. |

The [numerics index](numerics/index.md) owns error-channel composition. It consumes the shared [Numerics work](../numerics/index.md), rather than implementing another backend or floating-point theory inside KSD Formal tasks.

## 3. Runtime and external-evidence bindings

The [binding work package](runtime-bindings/index.md) maps exact owner revisions/APIs, represented inputs, algorithm schedules and retained evidence to individual formal statements. It preserves the boundary between a model proof, algorithm refinement, checker soundness, compiled execution, software tests and scientific acceptance.

That package holds the source inspection tuple, owner-path map, existing Formal support links, common integration checklist and certificate limitations. It is not a new importer, catalog, workflow engine or production schema.

## 4. Application and proof slices

| Application | Scope / next boundary |
|---|---|
| [Reference model systems](applications/reference-models/index.md) | QHO, particle in a box and periodic/Mathieu calibration models; reuse existing proofs while separating discretization and runtime error. |
| [Periodic 1D isolated band](applications/periodic1d-isolated-band/index.md) | Actual finite-parent → sampled scalar band → Fourier/fitting → diagnostics chain. |
| [1D scalar curvature](applications/periodic1d-isolated-band/curvature/index.md) | Existing bounded analytic slice and open runtime-capture gate; reuse as needed, not the next default benchmark or a new execution authorization. |
| [Finite periodic matrix models](applications/finite-periodic-matrix-models/index.md) | 1D/2D/3D, composite rank, reciprocal geometry, nonorthogonal coordinates/bases and locality. |
| [Periodic model defects](applications/periodic-defects/index.md) | Finite defect/route/folding/twist and multidirectional symmetry/limit obligations. |
| [Composite-band alignment](applications/composite-band-alignment/index.md) | Existing higher-rank D1/frame/transport program and its source-specific bindings. |
| [Bulk silicon](applications/silicon-bulk/index.md) | Selected non-SOC KS parent, Wannier/operator reduction, $sp^3s^*$ model and valley observables. |
| [Phosphorus in silicon](applications/phosphorus-silicon/index.md) | Neutral donor extraction versus an explicitly controlled donor-core interpretation and multivalley continuum model. |
| [Boron in silicon](applications/boron-silicon/index.md) | Spinor/SOC branch, valence-manifold reduction and multiband acceptor model. |

The [application index](applications/index.md) distinguishes existing reusable results, active research and unclosed physical/numerical bindings. A finite example does not verify a material, and an application need not wait for every unrelated work package to finish.

## 5. Sequencing and completion rules

- [ ] For each selected slice, identify the actual scientific model and prior literature before promoting proofs; record exact source windows, versions, assumptions and deliberate adaptations.
- [ ] Reuse the [calculation-family inventory](inventory.md), [higher-rank plan](../../BandGauge/higher-rank-composite-band-formalization-plan.md) and existing source/API crosswalks. Preserve established declarations and IDs.
- [ ] Select the smallest coherent mathematical output and a real non-Audit consumer. Add complete companions, schematics, manifest/crosswalk entries and affected validation when production proofs are implemented.
- [ ] Keep source reading, kernel proofs, implementation refinement, numerical tests, benchmarks and human/scientific acceptance separate. Bind owner data only through an explicitly reviewed contract.
- [ ] Treat dependency/toolchain changes, commits, publication and protected calculations as separately scoped actions; do not run QE/Wannier90 or adopt a library merely because a task mentions it.

The 1D curvature reading and [private FloatLib/LeanCert probes](../numerics/library-probe.md) are bounded inputs, not package adoption or implementation completion. The [thesis-led DFT plan](../dft/index.md) and its Chapter 1 sequence remain preserved as future/deferred work; this decomposition does not restart or replace them. PhysKit model/geometry/unit foundations remain in the [Lean-checked physics track](../lean-checked-physics/index.md).

**Authority:** Formal owns mathematical models/proofs, source/API links and soundness/refinement arguments. KSD owns its application specifications, algorithms, calculations and scientific interpretation; PhysKit/Numerics own their reusable runtime capabilities; QE/Wannier90 own their external calculations; References/Ingestion/Notes own source identity, rights, processing and reading artifacts; Obsidian owns guarded projection; Workflow owns execution authorization, not theorem or scientific status.
