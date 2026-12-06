# Finite periodic matrix models and locality

[Applications](../index.md) · [Hopping theory](../../theory/hopping-reduction/index.md) · [Fourier numerics](../../numerics/fourier-fitting/index.md)

**Scope:** finite periodic 1D/2D/3D mathematics, matrix rank and coordinate/basis conventions. Existing dimension-parametric Formal theorems do not imply matching runtime coverage or a validated physical model in every dimension.

## Checklist

- [ ] Reuse existing arbitrary-rank/dimension lattice Fourier/Parseval/least-squares, direct onsite/nononsite, support/shell, gauge-locality and ordered spectral results from the [inventory](../../inventory.md).
- [ ] Select the actual owner family/protocol and immutable implementation revision for each dimension; directory/experiment presence alone is not a reviewed implementation or retained calculation.
- [ ] Bind periods, full product mesh, character inventory, matrix rank/axes, reciprocal basis, support and seam/Nyquist conventions.
- [ ] Keep nonorthogonal reciprocal geometry separate from a nonorthogonal orbital basis. The former does not change character orthogonality; the latter introduces an overlap metric/generalized spectral problem.
- [ ] For orbital overlap models, record positivity/invertibility, metric normalization and overlap derivatives before borrowing orthonormal-basis spectral/curvature conclusions.
- [ ] Apply common-space/gauge and exact quotient-radius/shell results only after owner convention binding; pointwise band equality does not establish zero-mode locality or a physical hopping radius.
- [ ] Distinguish finite product-mesh witnesses, continuous-torus comparators, quadrature and infinite-volume/continuum claims.

**Exit:** one dimensional/rank/basis family bound to existing exact mathematics, with runtime and physical applicability separately stated. Composite alignment is tracked [separately](../composite-band-alignment/index.md), not hidden in a generic matrix wrapper.
