# Finite infinite-square-well construction, spectrum and retention

This is the single finite-matrix owner for complementary construction, full spectral analysis and retained reduction of the adopted Physlib infinite square well. Established `ProjectKoios.QuantumMechanics.Piab1d` and `PiabNd` declaration namespaces and stable IDs are preserved; old import paths are not forwarding façades.

## Three layers, one actual parent

```mermaid
flowchart TD
    well["Adopted Physlib well<br/>mass and ordered walls"]
    construction["DirichletProblem / RectangularProblem<br/>Actual finite grids, hard walls and stencils"]
    parameters["WellParameters<br/>Explicit SI parameters, offsets and actual operator equality"]
    spectral["SineBasis / SpectralDecomposition / RectangularSpectrum<br/>Complete normalized columns, square unitary U, H = U diag(E) U†"]
    retained["RetainedControl<br/>Selected columns J of the same U; exact range, P = JJ† and J†HJ"]
    evolution["TimeEvolution<br/>Existing finite-target unitary dynamics for the same constructed H"]
    well --> construction
    construction --> parameters
    construction --> spectral
    parameters --> spectral
    spectral --> retained
    construction --> evolution
    spectral --> evolution
```

Construction is not replaced by spectral data. The Hamiltonians are defined independently from signed Dirichlet stencils, not from desired eigenvalues. Their construction imports now also exclude the local spectral layers transitively; unchanged Hermiticity belongs to construction, while the old modes/energies/eigen-equations belong to analysis. The remaining legacy mode-analysis import chain is cut too: unchanged complexification/periodic comparison declarations move from `FiniteDifference` into `Spectrum`, while the stencil and explicit corner constructors import only centered-matrix foundations. The shared [native eigenbasis representation](../../../Mathematics/Analysis/InnerProductSpace/Spectrum.lean) derives diagonal coordinates, intertwining and reconstruction only after the actual intrinsic mode equations and complete bases have been proved. `WellParameters` proves the old quantity factory equals the already constructed one-dimensional Hamiltonian, with $L=b-a$, the adopted mass and the existing scalar SI $\hbar$. Positions include the lower-wall offset. The rectangular parent is proved to act by the sum of the existing adopted one-dimensional axis Hamiltonians.

Full decomposition uses every normalized mode, so its square $U$ satisfies both inverse identities and reconstructs the actual parent as $H=U\operatorname{diag}(E)U^\dagger$. The eight-node, three-state control instead uses a proper $8\times3$ matrix $J$, proved to be exactly the first three columns of that same $U$. Its ambient projection is not the identity, and retained compression is not a full reconstruction.

## Modules

- [`FiniteDifference.lean`](FiniteDifference.lean): spectrum-independent real signed stencil and explicit corner construction; [`Spectrum.lean`](Spectrum.lean): preserved complexification/periodic comparisons, canonical exponential modes and cosine eigen-equations.
- [`DirichletProblem.lean`](DirichletProblem.lean): adopted well, actual finite Hamiltonian, finite hard-wall admissibility and Hermiticity, with no local spectral dependency.
- [`Units.lean`](Units.lean): preserved dimension-tagged/coherent-quantity factories and exact unit covariance.
- [`WellParameters.lean`](WellParameters.lean): explicit adopted SI width/mass/action and same-operator/position correspondence.
- [`SineBasis.lean`](SineBasis.lean): preserved prescribed normalized complete one-dimensional basis and exact finite levels.
- [`SpectralDecomposition.lean`](SpectralDecomposition.lean): preserved old modes/energies/eigen-equations, actual normalized intrinsic action, square unitary columns and full Hamiltonian reconstruction.
- [`RectangularProblem.lean`](RectangularProblem.lean): actual rectangular construction and adopted per-axis finite-grid correspondence, with no spectral dependency.
- [`RectangularSpectrum.lean`](RectangularSpectrum.lean): preserved product eigenbasis and full reconstruction of that same adopted rectangular parent.
- [`RetainedControl.lean`](RetainedControl.lean): preserved exact selected span/frame/projector and added same-parent/full-column bindings.
- [`TimeEvolution.lean`](TimeEvolution.lean): preserved finite-target dynamics and the spatially discrete continuous-time TDSE; its explicit analysis import supports mode phases, pending a separate dynamics/spectral-evolution split.
- [`rectangular-model.md`](rectangular-model.md): scope and degeneracy conventions for the rectangular extension.

## Authority and remaining boundaries

The [root manifest](../../../../docs/theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding) alone assigns declaration status. The [source/migration record](../../../../docs/audit/finite-well-consolidation.md) identifies the two adopted dirty candidate files and the bounded relocation; the other worktree and its unrelated migration remain untouched. Generic product geometry stays under Mathematics, and the legacy orthonormal-extension owner is not overwritten by another worktree's same-path candidate.

The explicit SI tags bind to the existing numerical construction convention. They do not authenticate runtime words, upgrade legacy constants into coherent quantities, identify continuum states/measures/domains, or establish scientific validation. Rectangular labels are not energy order; degeneracy requires a separate retained-cutoff policy. No periodic wrapping, oblique mixed-derivative model, continuum convergence or runtime certificate is supplied.
