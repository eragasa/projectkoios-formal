# Verification sequence across scales

## Principle

Use exact theory first and numerical refinement second. Neither should be presented as a substitute
for scientific validation.

```mermaid
flowchart TD
    A[Physical assumptions and source statement]
    B[Exact fine and coarse mathematical models]
    C[Exact identity, invariant or conditional bridge theorem]
    D[Approximation and conditioning bounds]
    E[Discretization and algorithm specification]
    F[Arithmetic, reduction and solver error]
    G[Runtime refinement or checked certificate]
    H[External convergence and material validation]

    A --> B --> C --> D --> E --> F --> G --> H
```

## Evidence layers

1. **Model layer:** carriers, domains, units, boundary conditions, gauges and constitutive choices.
2. **Exact layer:** algebraic, variational, spectral, conservation or weak-form results.
3. **Approximation layer:** reduction, truncation, asymptotic and homogenization errors.
4. **Discretization layer:** finite basis, quadrature, time stepping, Galerkin or mesh errors.
5. **Arithmetic layer:** representation, rounding, reduction order and conditioning.
6. **Runtime layer:** implementation identity, input identity, solver residuals and certificates.
7. **Scientific layer:** convergence studies, comparison with experiments or higher-fidelity models,
   calibration and domain-expert acceptance.

## Completion rule

A task must state exactly which layer it closes. For example, an exact finite-hopping curvature
identity does not establish a physical effective mass; a stable FEM scheme does not establish the
constitutive law; and a successful material comparison does not prove a Lean proposition unless an
explicit checked bridge exists.

## Numerical-analysis role

The existing [numerics task](../../numerics/index.md) is the shared algorithm/error track. ICME
scale tasks should consume it rather than define separate arithmetic backends or duplicate solver
implementations. Scheme-specific proof plans remain attached to the scientific model that supplies
their domain, invariants and physical interpretation.
