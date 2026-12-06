# KSD numerical contracts

[KSD program](../index.md) · [Scientific theory](../theory/index.md) · [Runtime bindings](../runtime-bindings/index.md)

Numerical work is divided by the approximation being justified, not by a universal “tolerance passed” flag.

| Contract | Tasks |
|---|---|
| [Discretization and sampling](discretization-sampling/index.md) | Parent basis/grid, boundaries, mesh inventory, quadrature and refinement. |
| [Spectral/subspace/SCF solvers](spectral-solvers/index.md) | Residual, gap, ordering, rank, polar transport and fixed-point stability. |
| [Fourier and fitting](fourier-fitting/index.md) | Transform identity, support, conditioning, numerical fitting and independent checks. |
| [Curvature and mass](curvature-and-mass/index.md) | Derivative estimators, weighted tails, coordinate factors and inversion conditioning. |
| [Arithmetic and execution](arithmetic-execution/index.md) | Representation/evaluation/reduction, complex/FMA behavior, scheduling, cost and backend refinement. |

## Composition gate

- [ ] Define the common reference objects, spaces, norms and observables before composing parent-model, discretization/sampling, subspace/alignment, interpolation, reduction/truncation, solver and floating-point errors.
- [ ] Prove the actual composition and avoid double-counting channels; no generic additive interface is accepted merely because it has all the desired field names.
- [ ] Identify which budgets are analytical consequences, supplied hypotheses, computed certificates, numerical observations or unresolved obligations.
- [ ] Design owner-led accuracy/performance comparisons on representative inputs, with units, versions, dtype, layout, threads/backend, tolerances and reference arithmetic. Work/span is not speedup.

Reuse the shared [numerics plan](../../numerics/index.md), [arithmetic/library work](../../numerics/floating-point.md) and existing PhysKit/Numerics runtime capabilities. KSD-specific application budgets belong here; reusable backend implementations remain with their owners. These checklists authorize no tests, benchmarks or external calculations.
