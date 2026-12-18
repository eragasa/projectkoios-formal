# Adopted finite Dirichlet construction

Source: [`DirichletProblem.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/DirichletProblem.lean). Namespace: `ProjectKoios.QuantumMechanics.InfiniteSquareWell`. This is construction of the adopted Physlib well's finite representation, not another physical well.

The grid records a positive interior count. Its actual spacing and translated nodes use the adopted lower/upper endpoints. Extended hard-wall potential is zero inside and infinite at/beyond walls; full nodal admissibility is proved equivalent to zero endpoint values. Interior samples are finite/zero before conversion into the finite diagonal potential matrix. The Hamiltonian is the actual signed finite kinetic stencil plus that zero potential matrix, with the adopted positive mass and existing scalar SI reduced Planck constant. Real stencil symmetry proves Hermiticity here, with its established `FM-ISW-EVOLUTION-LEM-001` ID unchanged. The construction imports no local spectrum, normalized basis or eigenbasis representation, even transitively. The old nonnormalized modes, energies and canonical eigen-equations have moved unchanged to [SpectralDecomposition](SpectralDecomposition.md); their semantic names and IDs are preserved.

```mermaid
flowchart TD
    well["Adopted well: mass and ordered walls"]
    grid["Actual interior/full nodal grid"]
    walls["Infinite wall admissibility = zero endpoints"]
    parent["Actual finite kinetic + potential Hamiltonian"]
    hermitian["Actual Hermiticity from real stencil symmetry"]
    well --> grid
    grid --> walls
    grid --> parent
    parent --> hermitian
```

[WellParameters](WellParameters.md) supplies exact quantity/position correspondence. [SpectralDecomposition](SpectralDecomposition.md) adds the actual normalized complete basis and full reconstruction; [TimeEvolution](TimeEvolution.md) preserves dynamics of this same parent. [Source/migration limits](../../../../../../audit/finite-well-consolidation.md) identify the untracked candidate bytes adopted read-only. Status belongs to the [manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding), not this page. This is not a Galerkin/continuum domain or sampling theorem.
