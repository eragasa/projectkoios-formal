# Fourier representation, hopping reduction and locality

[Theory map](../index.md) · [Finite-periodic matrix applications](../../applications/finite-periodic-matrix-models/index.md)

**Scope:** the represented operator/dispersion, its finite Fourier coefficients, selected support and reconstruction. Projection, interpolation/aliasing, gauge change, truncation and parameter fitting are different maps.

## Reuse

Use the existing [finite Fourier crosswalk](../../../../BandGauge/ksdft2effmass/finite-fourier-least-squares-crosswalk.md), [arbitrary-dimension/rank lattice least-squares crosswalk](../../../../BandGauge/ksdft2effmass/finite-periodic-lattice-matrix-least-squares-crosswalk.md), support/shell, direct onsite/nononsite and gauge-locality work. Do not recreate finite Parseval or exact truncation optimality.

## Checklist

- [ ] Bind actual periods, character inventory, positive/negative phase, FFT shift, normalization, axes, equal weights and reciprocal geometry.
- [ ] Distinguish residue classes from chosen integer lattice representatives; resolve centered/Nyquist, seam and Wigner–Seitz/boundary-weight conventions before defining an off-grid interpolant.
- [ ] Preserve coefficient ordering, support completeness, duplicates where meaningful and matrix axes. A shape or normalization flag is not the exact finite inventory.
- [ ] Apply existing Parseval/least-squares results only with matching norms, rank normalization, support and common witnesses.
- [ ] Distinguish finite-support model assumptions from quantitative decay/locality results. Derive selected gauge-convolution/tail and closure bounds rather than inferring locality from equal bands.
- [ ] Keep finite-grid, continuous-torus and infinite-lattice limits separate; supply summability/regularity before infinite differentiation or reconstruction claims.

**Exit:** a chosen finite representation/reduction theorem and owner-specific applicability map. Curvature needs [band geometry](../band-geometry/index.md) and derivative-weighted error, not only unweighted Fourier power.
