# Actual well, quantity factory and coordinate correspondence

Source: [`WellParameters.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/WellParameters.lean). This is a local construction-level bridge in namespace `ProjectKoios.QuantumMechanics.InfiniteSquareWell`, not a replacement units framework or physical model.

The adopted widths are tagged as SI lengths, the adopted mass as SI mass, and the supplied action's value is explicitly the construction's existing scalar `Constants.ℏ`. The earlier signed-stencil identity proves equality with the actual `DirichletGrid.hamiltonianMatrix`. Its node is proved equal to the lower wall plus $L(j+1)/(N+1)$. All three numerical inputs match; a dimension tag alone would not establish their unit context or physical identity.

```mermaid
flowchart TD
    Q["Existing adopted well and declared SI convention"]
    factory["Existing quantity factory with matching width, mass and scalar action"]
    equality["Actual matrix equality and translated node identity"]
    Q --> equality
    factory --> equality
```

The legacy scalar constant is not upgraded to a coherent `Dimensionful` constant or authenticated binary64 word. [Full spectral reconstruction](SpectralDecomposition.md) consumes this same-operator bridge. [Construction provenance](../../../../../../audit/finite-well-consolidation.md) and the [manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding) remain distinct from this architecture explanation.
