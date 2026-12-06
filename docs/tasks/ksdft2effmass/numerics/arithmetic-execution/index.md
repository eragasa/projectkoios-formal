# Arithmetic, reductions, parallel execution and cost

[Numerics map](../index.md) · Reuse [shared floating-point work](../../../numerics/floating-point.md) and the [bounded library probes](../../../numerics/library-probe.md).

**Scope:** the actual numerical realization and schedule of a selected KSD operation. Exact-real equality, logical IEEE-model proof, compiled backend behavior, tests and performance evidence are different layers.

## Checklist

- [ ] Freeze representable inputs, format, rounding/tie rule, overflow/subnormal behavior, complex-operation decomposition, FMA policy and finite-intermediate obligations.
- [ ] Separate source-data representation, coefficient/function evaluation, products and reductions; instantiate library bounds only after their exact operation/reference hypotheses are met.
- [ ] Retain the actual initial accumulator, traversal order, duplicates, chunk/tree topology, BLAS-owned reductions and producer/verifier differences. Reassociation is not floating-point equivalence.
- [ ] Specify SIMD lane width, masks, padding and partial tails; masked operations may still trigger invalid evaluation or out-of-range memory access before masking.
- [ ] Bind contiguous layout, immutable storage, copying/aliasing and capability-local backends without inventing an ISA, thread count or reduction topology from NumPy syntax.
- [ ] Distinguish arithmetic work, span, setup/repeated work, temporary/retained storage and total peak live memory. An element bound or fewer operations is not a speedup benchmark.
- [ ] Keep compiler substitutions, generated code, host FPU/libm and external BLAS boundaries explicit; checking one result does not verify every producer execution.
- [ ] Complete dependency/provenance qualification before production library adoption. The private FloatLib/LeanCert profile proves neither arbitrary Python behavior nor a full IEEE conformance claim.

**Exit:** one bounded numerical realization/refinement or checked-result implication plus a truthful cost contract. Runtime backends, profiling and optimization remain with KSD/PhysKit/Numerics; preserve Optimization's protected capability/algorithm boundaries.
