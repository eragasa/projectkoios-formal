# Constructed rectangular finite well

Source: [`RectangularProblem.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularProblem.lean). The preserved parameterized construction stays in `ProjectKoios.QuantumMechanics.PiabNd`; adopted grid data are under `ProjectKoios.QuantumMechanics.InfiniteSquareWell.RectangularDirichletGrid`.

The former mixed rectangular module is split without changing established declarations or proof bodies. This file owns the native product grid, relative dimension-tagged positions and actual independent coordinate-update stencil sum. No spectral family or desired diagonal occurs in the constructor or its imports. For an adopted Physlib well, only positive interior counts are added; widths, common mass and declared SI scalar action remain the well's own. Every axis is an existing one-dimensional adopted Dirichlet grid. The translated product coordinates are proved equal to those actual axis points; the parent action is proved equal to the sum of their actual Hamiltonian actions.

```mermaid
flowchart TD
    adopted["One adopted well: mass and Cartesian walls"]
    counts["Positive per-axis interior counts"]
    axes["Existing actual one-dimensional Dirichlet grids"]
    parent["Independently constructed axis-stencil sum"]
    equality["Same translated positions and actual axis Hamiltonian action"]
    adopted --> axes
    counts --> axes
    axes --> equality
    parent --> equality
```

[RectangularSpectrum](RectangularSpectrum.md) is the separate spectral consumer, proving a complete normalized product basis and full reconstruction of this same parent. [Source/path crosswalk](../../../../../../audit/finite-well-consolidation.md), [controls](../../../../../../../tests/lean/InfiniteSquareWellSpectral.lean) and the [manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding) preserve distinct authority. Cartesian geometry is not periodic boundary identification; oblique mixed derivatives, continuum transport and runtime flattening remain outside scope.
