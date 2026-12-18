# Same-parent finite time evolution

Source: [`TimeEvolution.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/TimeEvolution.lean). The established namespace is `ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid`; adopted proof bodies and `FM-ISW-EVOLUTION-*` IDs are retained.

The actual constructed finite Hamiltonian's unchanged Hermiticity lemma now belongs to [construction](DirichletProblem.md). It is packaged as the native Physlib finite target through Mathlib's matrix/continuous-operator star-algebra correspondence. Transported evolution is unitary, equals identity at zero time, acts as the native evolved state on every finite input, and solves the spatially discrete continuous-time TDSE. On each established old finite mode it gives the actual exponential energy phase; supplied finite superpositions evolve coefficientwise. No time mesh or unrelated propagator is introduced. The explicit `SpectralDecomposition` import supplies the unchanged old mode/eigen-equation API for phase analysis; core dynamics and spectral evolution have not been split into separate modules in this pass.

```mermaid
flowchart TD
    H["Same actual constructed Hermitian finite H"]
    target["Native self-adjoint Physlib FiniteTarget"]
    evolution["Unitary finite evolution and exact discrete TDSE"]
    modes["Actual old mode eigen-equations"]
    phase["Exact mode phases and finite superpositions"]
    H --> target
    target --> evolution
    modes --> phase
    evolution --> phase
```

[Full spectral decomposition](SpectralDecomposition.md) is complementary analysis of the same parent, not a replacement model or a claim that the old superposition theorem already supplied arbitrary coefficients. [Provenance](../../../../../../audit/finite-well-consolidation.md) and the [manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding) retain separate authority. There is no runtime time-stepping/FPU refinement, continuum TDSE/domain bridge or scientific-validation claim.
