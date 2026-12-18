# Numerics: error bounds, parallel reductions and SIMD-ready execution

**Scheduling: support on demand.** The [root priority queue](../index.md#current-priority) and [selected benchmark protocol](../operator-reduction/protocol.md) determine which numerical obligation is needed next. The quadrature/rounding/performance tranches below are a subject roadmap, not a competing global first task. Preserve completed checker/library evidence; neither a new backend nor fresh owner benchmarks are authorized by reprioritizing the documents.

## Goal and scope

Connect Formal's mathematical error/cost proofs to the **existing implementation in `projectkoios-optimization`**, whose reusable numerical capabilities live under `projectkoios.numerics`. Start with uniform one-dimensional trapezoidal quadrature and weighted map/reduce operations; make error, memory, reduction order and parallel execution explicit rather than bolting them onto an analytical theorem later.

**Status: analytic planning/read-only owner inspection, an initial [source-only vendored FFI slice](../../../vendor/README.md), and an implemented [checked binary64 dot-product slice](dot-product.md).** The dot-product checker proves acceptance soundness for supplied finite word data and checked strided views, reusing pinned FloatLib/LeanCert/Mathlib APIs. The vendored/dot-product native FFI stays unlinked and unexecuted. A separate [opt-in clipping pilot](../../../tests/native/positive-part/README.md) has source-qualified [isolated native/owner history](../../audit/higham-isolated-history.md), not a new foreign-solver run during integration; it does not enable a package backend. The [packed clipping handoff](spectral-clipping.md) records exact snapshots, rechecked weighted Gram proposals and the still-open owner production binding. No runtime scientific certificate, verified backend or performance claim is supplied. No owner tests, scientific calculators or benchmarks were executed in the receiving integration. This is not a replacement numerical runtime or competing optimization-contract collection.

This is the algorithm/error layer of the [Lean-checked physics foundation](../lean-checked-physics/index.md). Include PhysKit's mathematical model, units and represented-state/operator contracts in that foundation; a proved arithmetic bound does not by itself verify its physical inputs or Python API.

## Scientific application track

The [ksdft2effmass theory-and-numerics plan](../ksdft2effmass/index.md) applies this shared work to KS/Wannier/operator reduction, Fourier/hopping representations, band curvature and effective mass. It reuses the existing BandGauge proofs and actual KSD algorithms. Its application-specific model, subspace, truncation, derivative and solver errors remain distinct from the generic quadrature and floating-point contracts below; neither track creates a second numerical runtime.

## Reading foundation

Use the [targeted reading checklist](reading/index.md) and its [eight-entry seed bibliography](reading/references.bib): the four numerical-analysis books plus `BoldoMelquiond2011`, `BoldoMelquiond2017`, `DaumasMelquiond2010` and `RumpOgitaOishi2008`. The reading plan connects source statements to the existing owner APIs below and distinguishes checked bibliography metadata from unread proofs. The [floating-point/TwoSum task](floating-point.md) records the proposed arithmetic-model route, actual pinned-library candidates and template limits. References retains canonical bibliography authority; this task-local seed does not replace it.

Before rebuilding arithmetic/enclosure machinery, use the [library reuse evaluation](library-evaluation.md): FloatLib and selected kernel-only LeanCert APIs are the first candidates; FloatSpec, SciLean and NumLean have separately recorded roles and gaps. Only FloatLib's selected binary64 decode and LeanCert's public checked-bound APIs are now integrated for the [word-level dot checker](dot-product.md); neither whole-library trust nor native execution is adopted. The [authorized FloatLib/LeanCert probe](library-probe.md) retains the earlier bounded compatibility evidence. The separate [vendored FFI profile](../../../vendor/README.md) contains only buffer conversion and dot/matrix-product interfaces, excludes the upstream arbitrary-proof/Float-as-real cones, and does not link OpenBLAS or change resolved Git dependencies.

## 1. Inspected implementation and ownership

Owner snapshot:

- Repository: [projectkoios-optimization](https://github.com/eragasa/projectkoios-optimization).
- Branch: `work/closed-loop-polar-frame-transport`.
- Commit: `ef608716ae9f515f56406dd517c1a8b7487d3391`.
- Tracked and visible untracked Git status was clean at inspection. Ignored/runtime state was not exhaustively certified. These observations identify this snapshot, not all future owner changes.
- Distribution `projectkoios-optimization`, version `0.1.0.dev0`, Python >= 3.14. Optional backends are capability-local; package initializers intentionally avoid eager capability/backend imports.

Paths below are relative to that owner's `src/python/projectkoios/numerics/`; links pin the inspected commit rather than a floating branch.

| Existing owner surface | Observed behavior and Formal connection |
|---|---|
| [`quadrature/uniform_1d.py`][quad-definition] | `UniformClosedIntervalTrapezoidalRuleDefinition`: ordered finite binary64 endpoints, endpoint-inclusive `point_count >= 2`, represented positive spacing and half-weight, rule identifier/version and explicit conventions. |
| [`quadrature/numpy/uniform_1d.py`][quad-numpy] | `NumpyUniformClosedIntervalTrapezoidalRule.calculate` constructs immutable full weights; result records validate their correlation to the definition. No coordinates or general integrand evaluator are retained by this capability. |
| Same NumPy module | `restrict_homogeneous_dirichlet` exposes interior indices explicitly; `NumpyDiagonalQuadratureMassMatrix` retains only the diagonal, with dense expansion an explicit `to_dense()` operation. |
| [`finite_periodic/finite_series.py`][fourier-scalar-contract] and its [`numpy/finite_series.py` backend][fourier-scalar] | Ordered scalar Fourier evaluation has observable point, term and coordinate-component order. Its explicit scalar loops must not be silently replaced by a different reduction. |
| [`finite_periodic/batched_finite_series.py`][fourier-batched-contract] and its [`numpy/batched_finite_series.py` backend][fourier-batched] | Shared-grid, point-major batched evaluation uses bounded phase batches and `numpy.matmul`; backend identity/version are retained, and reduction order belongs to that backend, not the scalar contract. |
| [`finite_periodic/numpy/tensor_product_evaluation.py`][fourier-tensor] | Separable contractions, an explicit working-element budget and batch-size/temporary-element calculations already exist. Reuse these design lessons rather than inventing a parallel plan abstraction prematurely. |

Ownership remains unchanged:

- **Optimization/Numerics owner:** executable numerical capabilities, array contracts, optional backends, diagnostics and owner tests/benchmarks. Numerics must not import Optimization or downstream scientific packages.
- **Formal:** mathematical specifications, discretization/perturbation/reduction proofs, explicit arithmetic refinement and cost models, soundness of any separately checked certificates.
- **Scientific consumers:** units, physical models, admissibility, thresholds and interpretation.
- **Workflow owner:** authorization, dispatch, retries, persistence and lifecycle orchestration.

Do not refactor the owner's protected Pareto block, add a universal backend base or `Protocol` facade, or create a second numerics runtime in Formal. Future owner code changes require a bounded owner-led change; this task does not mutate that repository.

## 2. Existing mathematics — reuse, not a replacement trapezoidal rule

The pinned Mathlib **already contains** `Mathlib/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule.lean`, including `trapezoidal_integral`, `trapezoidal_error` and `trapezoidal_error_le_of_c2`. Inspected Mathlib revision: `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The native error definition is signed; its bound takes an absolute value.

- [x] Locate the existing composite-rule definition and sharp C² error theorem in the pinned source.
- [x] Locate the owner's existing rule, weight/mass records and quadrature tests.
- [ ] Freeze a statement-level owner-to-Lean crosswalk before adding missing proof interfaces.
- [ ] Use native definitions and narrow upstream-shaped additions; do not copy Mathlib's proof, create a local alias facade, or assume the numerical-analysis capability is wholly absent.

**Critical indexing bridge:** owner `point_count = m` counts nodes; Mathlib's rule parameter counts panels. Thus `n = m - 1 > 0`, not `n = m`. In exact real arithmetic, for `a < b`,

$$
 x_i=a+ih,\quad h=\frac{b-a}{m-1},\quad
 w_0=w_{m-1}=h/2,\quad w_i=h\ (1\le i\le m-2),
$$

and the analytical target, for an appropriate second-derivative bound B, is

$$
 |Q(f)-\int_a^b f(x)\,\mathrm{d}x|
 \le \frac{B(b-a)^3}{12(m-1)^2}
 =\frac{(b-a)B}{12}h^2.
$$

These exact quantities are not automatically equal to the backend's rounded spacing, weights or consumer-generated coordinates. The runtime rejects reversed/degenerate intervals even though Mathlib's oriented integration supports them; preserve that domain restriction in the refinement.

## 3. First proof tranche — current quadrature contract

- [ ] Complete the relevant first [reading tranche](reading/index.md), pinning actual editions and exact statements for discretization, rounding, reduction order and parallel/locality assumptions.
- [ ] Bind the owner's endpoint-inclusive count, interval and fixed conventions to the exact model; prove endpoints, uniform spacing, finite membership and the weighted-sum/native-rule identity.
- [ ] Discharge the native `ContDiffOn ℝ 2` and `iteratedDerivWithin` hypotheses exactly. The inspected C² theorem takes a bound formulated for every real argument; prove any interval-only or ordinary-second-derivative bridge, especially at endpoints, rather than silently weakening it.
- [ ] Obtain the h² error estimate by native theorem application with `n = m - 1`; distinguish a supplied valid curvature bound from one actually derived for an application.
- [ ] Prove constant/affine exactness and weighted-sample sensitivity in exact arithmetic, including the bound `sum_i |w_i| * epsilon_i` for supplied per-sample perturbations.
- [ ] Prove the homogeneous-Dirichlet restriction only with the required endpoint-vanishing hypotheses; generic nonzero endpoint data cannot be discarded. Treat diagonal/lumped mass algebra separately from a consistent finite-element mass matrix or physical normalization.
- [ ] Bind actual node generation separately: the rule currently retains weights, not coordinates. The `numpy.linspace` used in owner tests is not a universally mandated coordinate algorithm.

## 4. End-to-end error decomposition

The target is an explicit absolute-error budget, not a tolerance flag or a claim that NumPy values are exact real sums:

$$
 E_{\mathrm{total}}\le E_{\mathrm{discretization}}+
 E_{\mathrm{representation}}+E_{\mathrm{evaluation}}+E_{\mathrm{reduction}}.
$$

- [ ] Choose the reference interval: exact real values of retained binary64 endpoints versus an independently prescribed physical interval. Account for any conversion/domain error.
- [ ] Model rounded interval subtraction/division, endpoint half-weights, node construction and any integer conversion; positive finite spacing alone does not prove exact or distinct nodes.
- [ ] Relate perturbed nodes and function evaluations to the analytical samples using justified regularity and domain bounds. Do not double-count or silently omit coordinate error.
- [ ] Include weight perturbations and product/FMA rounding as well as summation error; state rounding mode, overflow/underflow/subnormal assumptions and finite-output obligations.
- [ ] Follow the [floating-point model and error-free transformation checklist](floating-point.md) before using TwoSum/FastTwoSum or a compensated schedule. These are proposed proof/backend capabilities, not algorithms already used by the inspected owner implementation.
- [ ] Keep absolute bounds valid in cancellation-heavy and zero-integral cases; any relative-error claim needs its own conditioning/nonzero-denominator hypotheses.
- [ ] Treat infinite-domain tails or other physical truncations as additional consumer obligations, not as part of the finite-interval quadrature theorem for free.
- [ ] Evaluate an interval/IEEE library only if needed for the selected bridge, at an immutable revision with license/toolchain/compatibility evidence. No new dependency is adopted here.

## 5. Parallelization and SIMD contract

- [ ] Express the calculation as independent weighted sample evaluation plus an explicit reduction. Specify which outputs/channels can be processed independently and what must remain ordered.
- [ ] Prove chunk coverage, disjointness, indexing and exact-real partition/tree-reduction identities; distinguish these identities from floating-point reproducibility.
- [ ] Give sequential, pairwise/tree, vector-lane and threaded reductions explicit schedules and corresponding error contracts. No reassociation or fused operation is automatically bitwise equivalent; the existing ordered scalar Fourier contract must remain intact.
- [ ] Preserve deterministic input/output ordering, duplicates where meaningful, and any declared accumulation behavior. Alternative numerical semantics need an explicit owner method/contract.
- [ ] Specify lane width, partial vectors, masks, padding and final partial chunks. Masked lanes must not cause invalid reads, out-of-domain evaluation or nonfinite contamination before masking.
- [ ] Use concrete contiguous typed arrays and capability-local backends. Preserve immutable public records and document copies versus zero-copy reuse, ownership/aliasing and thread safety.
- [ ] Keep diagonal weights diagonal in hot paths; do not materialize an O(m²) mass matrix for an O(m) weighted reduction. Determine fusion/streaming/chunk sizes from measured workloads.

## 6. Cost, memory and performance evidence

- [ ] Define a cost model for evaluation counts, arithmetic/reduction work, depth/span and storage; state the processor/lane model and whether function-evaluation cost is a parameter.
- [ ] Distinguish retained input/output, setup/copying, temporary arrays, peak live bytes and opaque NumPy/BLAS workspace. An element bound for one array is not a peak resident-memory guarantee.
- [ ] Reuse existing batched and separable capability boundaries where applicable; do not claim NumPy vectorization proves a particular SIMD instruction set, parallel speedup or thread count.
- [ ] Respect the owner's [repeated-evaluation profiling gate][repeated-evaluation]: reusable plans, cached phases and streaming are deferred until representative profiling establishes a need.
- [ ] Design owner-side quadrature/reduction benchmarks against the current implementation and reference arithmetic. Record setup versus repeated work, conversion/copy costs, memory, input shape, dtype, cancellation, environment, threads and backend/compiler/ISA configuration.
- [ ] Compare scalar, existing batched/vectorized and proposed parallel variants on identical data and accuracy requirements; include warm-up/repeats and avoid nested-thread oversubscription.
- [ ] Retain numerical error observations, cost proofs and measured performance as separate evidence classes. Do not repurpose unrelated optimization benchmarks as quadrature speedup evidence.

## 7. Actual owner verification targets and first milestone

Inspected tests, not rerun as part of this planning task:

- `tests/projectkoios/numerics/quadrature/test__UniformClosedIntervalTrapezoidalRuleDefinition__unit.py`
- `tests/projectkoios/numerics/quadrature/numpy/test__NumpyUniformClosedIntervalTrapezoidalRule__unit.py`
- `tests/projectkoios/numerics/quadrature/numpy/test__NumpyUniformClosedIntervalTrapezoidalRule__numerical.py`
- `tests/projectkoios/numerics/quadrature/test__QuadratureWheel__integration.py`

The tests cover represented weight identities, constant/affine numerical checks, Dirichlet restriction, diagonal mass algebra and malformed-input/storage cases. Their tolerance-based checks are not continuum error proofs, exact binary64 identities or SIMD/parallel certification.

**First bounded implementation milestone:** connect the existing full-rule and Dirichlet contracts to exact weighted sums and Mathlib's trapezoidal estimate, then prove sample sensitivity and partition/reduction identities. Record the remaining floating-point and performance gaps rather than creating a second implementation or claiming an end-to-end machine guarantee prematurely.

- [ ] Select the smallest coherent proof statements and an actual existing-owner consumer.
- [ ] Inspect pinned Mathlib/Physlib/PhyslibAlpha candidates; use semantic module placement and stable definition/lemma/theorem presentation without changing package roots unnecessarily.
- [ ] Add affected-target proofs, complete companions, axiom/admission checks and source/API crosswalks. Preserve existing statements, IDs and unrelated dirty work.
- [ ] Coordinate any runtime changes with the Numerics owner, preserving nominal contracts, capability-local optional dependencies, failure semantics and the protected Pareto boundary.
- [ ] Exercise m = 2, m = 3, odd counts, non-lane-multiple counts, nonzero endpoints, cancellation, extreme finite/subnormal inputs, stale definitions and scalar-versus-batched reduction cases.
- [ ] Record kernel checking, software/numerical tests, performance measurements and scientific or human acceptance separately. Commits, pushes, publication and dependency adoption are not authorized by this task record.

[quad-definition]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/quadrature/uniform_1d.py
[quad-numpy]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/quadrature/numpy/uniform_1d.py
[fourier-scalar-contract]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/finite_periodic/finite_series.py
[fourier-scalar]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/finite_periodic/numpy/finite_series.py
[fourier-batched-contract]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/finite_periodic/batched_finite_series.py
[fourier-batched]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/finite_periodic/numpy/batched_finite_series.py
[fourier-tensor]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/finite_periodic/numpy/tensor_product_evaluation.py
[repeated-evaluation]: https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/docs/tasks/tech_debt/finite-periodic-repeated-evaluation/index.md
