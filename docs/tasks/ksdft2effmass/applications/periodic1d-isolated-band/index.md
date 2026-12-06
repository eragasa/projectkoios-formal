# Periodic 1D isolated-band reduction

[Applications](../index.md) · [Runtime owner map](../../runtime-bindings/index.md)

**Actual consumer:** `periodic1d/isolated_band/calculate.py` and its verifier compose finite plane-wave/finite-difference parents, a selected sampled scalar band, complete Fourier/truncation and direct-fit routes, withheld evaluation and band-shape diagnostics. Those operations do not by themselves construct Wannier orbitals or a physically validated effective mass.

## Subdivision

- [Parent/discretization](../../numerics/discretization-sampling/index.md): exact finite parent, domain, sample inventory and approximation to the stated model.
- [Fourier/fitting](../../numerics/fourier-fitting/index.md): centered mesh, coefficients, support selection, direct fit and independent routes.
- [Model adequacy](../../theory/model-adequacy/index.md): what the chosen scalar class and observations identify.
- [Curvature source/proof slice](curvature/index.md): its own source review, reading inventory, analytic and numerical gates.
- [Arithmetic/implementation](../../numerics/arithmetic-execution/index.md): producer/verifier schedules, complex values and represented inputs.

## Checklist

- [ ] Bind selected band index, sampled versus continuous isolation, eigenvalue ordering and parent normalization; preserve unresolved gap/degeneracy cases.
- [ ] Identify the exact scalar sampled-energy representation separately from eigenspaces, gauges, overlaps, densities and Wannier functions.
- [ ] Match complete-grid, support-truncated and direct-fit models to the same declared reference before route comparison.
- [ ] Preserve withheld/sampled bandwidth diagnostics versus continuous extrema, and imaginary-tolerance diagnostics versus exact Hermiticity.
- [ ] Compose parent, interpolation, truncation, fit, solver and arithmetic errors without inferring one channel from another.
- [ ] Close the selected [curvature leaf](curvature/index.md) only under its own source/model assumptions; keep remaining family obligations open.

**Exit:** a source-specific finite scalar reduction statement/refinement, not package-wide or material verification. No new parent or numerical pipeline is introduced here.
