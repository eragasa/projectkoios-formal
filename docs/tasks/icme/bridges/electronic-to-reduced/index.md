# Electronic structure to reduced operators

## Selection

This is the first Project Koios ICME bridge. The detailed application plan remains [ksdft2effmass](../../../ksdft2effmass/index.md); this document records its place in the wider multiscale architecture.

## Fine and coarse objects

Fine objects may include a selected periodic Kohn–Sham operator, finite basis representation,
Bloch fibers, isolated band or composite spectral subspace, and pristine/doped operator pair.
Coarse objects may include a finite hopping operator, envelope Hamiltonian, scalar effective-mass
tensor or multiband reduced operator.

## Required theorem chain

1. define the selected parent and represented operator with units and conventions;
2. identify the retained spectral subspace and its gap/regularity assumptions;
3. prove gauge-consistent projector, frame or aligned-subspace statements;
4. construct and qualify the finite represented or hopping operator;
5. prove finite-interpolant derivative and curvature identities;
6. carry reciprocal-coordinate and `2π`/`ℏ` factors into physical units;
7. define scalar or multiband effective operator;
8. prove symmetry and prove positivity only from an explicit stable extremum hypothesis;
9. establish a local dispersion or observable error bound; and
10. separate runtime, material and convergence validation from the exact theorem.

## Error budget

Keep distinct:

- parent-model and exchange-correlation error;
- basis, domain and sampling discretization;
- subspace selection, disentanglement and alignment;
- interpolation, Fourier representation and hopping truncation;
- Taylor or long-wavelength reduction;
- coordinate and unit conversion;
- floating-point reduction and eigensolver residuals; and
- downstream transport discretization and solver error.

## First bounded result

Use the existing isolated-band scalar hopping analyzer: exact zone-center second derivative,
derivative-weighted omitted-hopping bound and physical-coordinate conversion. The exit is not a
validated material mass or universal continuum reduction.
