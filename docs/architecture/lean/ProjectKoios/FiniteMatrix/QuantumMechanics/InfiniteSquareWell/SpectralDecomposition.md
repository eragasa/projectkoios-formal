# Full decomposition of the actual constructed well

Source: [`SpectralDecomposition.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SpectralDecomposition.lean). Namespace: `ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid`.

The unchanged old physical modes, energies and eigen-equations now belong to this analysis layer, leaving construction transitively free of local spectral imports. Actual parameter/operator and energy correspondences prove the normalized intrinsic equation $T u_k=E_k u_k$ before coordinates (`FM-ISW-SPECTRAL-LEM-006`). The nonzero canonical-mode proof now reuses the normalized sine state's nonvanishing and exact scaling identity rather than repeating exponential calculations. Diagonal/intertwining coordinates use the weaker [algebraic basis layer](../../../Mathematics/LinearAlgebra/Matrix/Basis.md) directly; orthonormality is used only for the adjoint inverse in the [shared Mathlib-only eigenbasis bridge](../../../Mathematics/Analysis/InnerProductSpace/Spectrum.md), which retains its established orthonormal specialization and reconstruction statements. Canonical representation defines the same prescribed square $U$, so $HU=U\operatorname{diag}(E)$ and $H=U\operatorname{diag}(E)U^\dagger$ still refer to the original actual parent, not a replacement operator or Mathlib's chosen sorted eigenbasis.

```mermaid
flowchart TD
    H["Actual adopted construction and explicit parameter bridge"]
    basis["Proved complete normalized sine basis"]
    U["Square unitary U with actual columns"]
    intrinsic["Actual intrinsic normalized equations T u_k = E_k u_k"]
    bridge["Shared native eigenbasis representation"]
    eigen["Same parent HU = U diag(E)"]
    full["Same parent H = U diag(E) U†"]
    basis --> U
    H --> intrinsic
    basis --> intrinsic
    intrinsic --> bridge
    U --> bridge
    bridge --> eigen
    bridge --> full
```

[RetainedControl](RetainedControl.md) is downstream: its $8\times3$ matrix is proved to contain exactly the first three columns of this full $U$, with the same adopted parent. A proper retained isometry does not supply the ambient inverse used above. See the [complete reconstruction companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FM-ISW-SPECTRAL-THM-001-full-hamiltonian-reconstruction.tex), [source identity](../../../../../../audit/finite-well-consolidation.md) and [authoritative manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding). No continuum realization, runtime order/unit-word authentication, native sorted-spectrum or scientific acceptance follows.
