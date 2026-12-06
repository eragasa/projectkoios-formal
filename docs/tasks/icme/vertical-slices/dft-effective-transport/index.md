# Vertical slice: DFT to effective operators and transport

## Status and relationship to existing work

This is the selected first ICME slice. It organizes, but does not replace, the detailed [ksdft2effmass task](../../../ksdft2effmass/index.md), the [DFT plan](../../../dft/index.md), the [numerics plan](../../../numerics/index.md), and the [Lean-checked physics plan](../../../lean-checked-physics/index.md).

## Research question

Under which explicit spectral, regularity, scale-separation and numerical assumptions can a
selected periodic Kohn–Sham representation be reduced to an effective operator that reproduces
specified low-energy observables well enough to support simulations on domains or timescales that
direct Kohn–Sham DFT cannot reach?

## Chain

```mermaid
flowchart LR
    KS[Selected periodic KS parent]
    SUB[Retained isolated or composite subspace]
    GAUGE[Gauge-consistent aligned representation]
    HOP[Finite hopping / represented operator]
    CURV[Band curvature with error bounds]
    EFF[Scalar or multiband effective operator]
    TR[Transport-scale consumer]

    KS --> SUB --> GAUGE --> HOP --> CURV --> EFF --> TR
```

## Work packages

### WP1 — parent and subspace

- [ ] Freeze geometry, units, potential/XC model, occupations, spin/SOC and boundary conventions.
- [ ] Select isolated-band or composite-band scope.
- [ ] State gap, regularity and differentiability assumptions.
- [ ] Distinguish supplied converged data from existence or convergence proofs.

### WP2 — gauge and finite operator

- [ ] Reuse BandGauge frame, projector, alignment, compression and spectral-error results.
- [ ] Reconcile bases, orderings, phases, energy references and reciprocal coordinates.
- [ ] Bind one finite hopping/interpolant representation.
- [ ] Preserve disentanglement, interpolation and deliberate truncation as separate operations.

### WP3 — curvature and effective mass

- [ ] Prove the selected analytical first/second derivative identity.
- [ ] Prove derivative-weighted truncation and interpolation bounds.
- [ ] Carry Cartesian/reduced-coordinate and `2π`/`ℏ` conversions exactly.
- [ ] Define the inverse-mass tensor or multiband quadratic operator.
- [ ] Prove symmetry and conditional positivity at a selected stable extremum.
- [ ] Treat degeneracy and band crossings with a subspace model rather than arbitrary band labels.

### WP4 — reduction theorem

- [ ] State the selected local dispersion, resolvent, subspace or observable comparison.
- [ ] Prove the required Taylor or long-wavelength remainder under sufficient regularity.
- [ ] State conditioning of mass inversion and behavior near flat or sign-changing curvature.
- [ ] Compose only compatible model and representation errors.

### WP5 — numerical refinement

- [ ] Bind the actual interpolation, summation and eigensolver algorithms.
- [ ] Add discretization, representation, arithmetic, reduction-order and solver-residual bounds.
- [ ] Preserve scalar-loop versus NumPy/BLAS semantics.
- [ ] Define a checked certificate only for an exact or outward-bounded result with immutable input
      identity.

### WP6 — larger simulation

- [ ] Select one envelope or transport consumer and its domain/boundary conditions.
- [ ] Prove the relevant well-posedness, conservation or stability statement.
- [ ] Validate against the fine model only in a declared overlap regime.
- [ ] Record scale gain, accuracy and performance as external numerical evidence.

## First milestone

The first bounded milestone remains the exact finite scalar hopping curvature formula,
derivative-weighted omitted-hopping bound and physical-coordinate conversion for the existing
isolated-band analyzer.

## Non-claims

Completion of a work package does not by itself prove a converged material effective mass, all-band
Kohn–Sham reduction, full transport adequacy, empirical validity or end-to-end runtime verification.
