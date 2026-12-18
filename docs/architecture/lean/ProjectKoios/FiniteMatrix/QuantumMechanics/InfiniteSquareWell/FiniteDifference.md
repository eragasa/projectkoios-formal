# Spectrum-independent finite-well stencil and corner construction

Source: [`FiniteDifference.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FiniteDifference.lean). The established namespace is `ProjectKoios.QuantumMechanics.Piab1d`.

The signed real Hamiltonian is defined directly from the independently constructed centered Dirichlet matrix, with symmetry inherited from that actual stencil. Explicit first/last corner entries define a separately declared cyclic closure; subtracting it gives exactly the negative corner term, supported only at those two corners. No mode or eigenvalue enters any constructor.

```mermaid
flowchart TD
    stencil["Actual centered Dirichlet stencil"]
    signed["Signed scaled finite Hamiltonian"]
    symmetry["Real matrix symmetry"]
    corners["Explicit first/last corner perturbation"]
    closure["Declared cyclic closure of a supplied matrix"]
    difference["Exact negative corner difference and off-corner zero support"]
    stencil --> signed
    signed --> symmetry
    corners --> closure
    corners --> difference
    closure --> difference
```

The import boundary is strict: only the source-neutral centered stencil and native matrix foundations are imported. Three unchanged comparison declarations (`PIAB1D-FD-THM-002`, `PIAB1D-BOUNDARY-THM-003/004`) belong downstream in [Spectrum](Spectrum.md), because their native complex/periodic carriers import the legacy twisted-cycle → Dirichlet-mode → exponential-mode chain. Their names, IDs, propositions and proof bodies are preserved; moving only the adopted mode declarations would not have cut that transitive analysis dependency.

The scoped presentation cleanup places mathematical summaries before stable-ID metadata, and `cyclicCornerCoupling_isSymm` now uses `lemma` consistently with its unchanged `PIAB1D-BOUNDARY-LEM-001` ID and existing manifest classification. No statement or proof body changes in this construction module. Actual consumers are [adopted construction](DirichletProblem.md) and [Units](Units.md). [Construction-only controls](../../../../../../../tests/lean/InfiniteSquareWellConstruction.lean) verify that Hermiticity/geometry are available while local and legacy mode-analysis declarations are absent. Algebraic scale/spacing parameters here are unrestricted; adopted physical positivity, continuum realization, genuine periodic boundary semantics and runtime words are separate. Status remains in the [root manifest](../../../../../../theorem-manifest.md); [AUD-SRC-072](../../../../../../audit/source-library-provenance.md#aud-src-072) and [AUD-VAL-199](../../../../../../audit/trusted-base-audit.md#aud-val-199) record bounded identity and checks.
