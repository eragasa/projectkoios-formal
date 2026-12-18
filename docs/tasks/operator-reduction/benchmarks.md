# Operator-reduction benchmark ladder

[Programme](index.md) · [Execution priorities](../index.md#current-priority) · [Common protocol](protocol.md) · [Representation tracks](representations.md) · [HF endpoint](hartree-fock.md)

**Scheduling:** this is the case inventory, not a list of simultaneous active projects. Use the [first-box mathematical specification and proof list](box-1d.md) to freeze the 1D Dirichlet-box protocol before expanding the case count. Existing proofs, proposed physics, runtime evidence and publication scope remain separate.

## Benchmark families

| Family | Proposed dimensions / setting | Scientific purpose |
|---|---|---|
| Particle in a box | 1D, 2D, 3D; begin with explicitly declared rectangular Dirichlet boxes | boundary conditions, spatial representation, retained-state selection, tensor extensions and degeneracies |
| Bloch box / periodic cell | 1D, 2D, 3D; exact meaning and boundary/domain conventions still to be frozen | quasimomentum dependence, reciprocal geometry, state/frame correspondence, periodic potential coupling, bands and dispersion |
| Harmonic oscillator | 1D, 2D, 3D; declare isotropic/anisotropic frequencies and degeneracy conventions | localization, basis truncation, observable matrix elements, tails and degenerate subspaces |
| Hydrogen atom | nonrelativistic 3D Coulomb problem with declared domain and bound-state scope | singular potential, angular momentum, degenerate bound states and separation from continuum channels |
| HF extension | proposed first interacting case: closed-shell helium in a declared finite orbital basis; H₂ later | density-dependent Fock operators, occupied/virtual spaces, exchange, representation transfer and eventual self-consistency |

The first four families give ten nominal model/dimension combinations before parameter sweeps, periodic-potential variants or HF extensions. They are planned cases, not ten completed calculations or full formalizations.

### Bloch-box definition to freeze

- [ ] Decide whether “Bloch box” means a free quasiperiodic cell, a cell with a nonzero periodic potential, or both. Recommended staging: free-cell control followed by an explicitly chosen nonzero periodic potential.
- [ ] Declare whether states are full Bloch functions or cell-periodic factors; state the common-space identification used for comparisons across quasimomenta.
- [ ] Fix cell geometry, reciprocal convention, phase sign, boundary/operator-domain conditions, momentum units, energy zero and sampling weights.
- [ ] Do not identify a finite periodic hopping chain, a free continuum Bloch cell and a periodic-potential Schrödinger problem merely because each has a dispersion relation.

### Nontrivial tests, not only exact recovery

Selecting exact eigenstates as the retained frame reproduces their selected energies by construction. Keep this as a positive control, but do not use it as the only evidence for the method. Include trial spaces or restricted model classes that do not already contain the answer, and controlled cases where small spectral error conceals incorrect operator action, subspace correspondence or observables. Degenerate states must be compared through appropriate subspaces/alignment rather than arbitrary eigenvector labels.

Use the 2D/3D cases to test dimensional extension, tensor structure, degeneracy and eventually coupling—not as six repetitions of a 1D argument. A separable benchmark does not establish general nonseparable behavior.

## Existing formal support and limits

| Existing support | Reuse boundary |
|---|---|
| [Retained frames and operator representation](../../api-maps/operator-reduction.md) | native state/subspace/basis binding, intrinsic entries and finite coordinate compression; no automatic physical subspace selection or partial unbounded-operator domain bridge |
| [PIAB1D spectrum](../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Spectrum.lean) | exact centered modes, actual normalized complete finite basis, adopted-parent full reconstruction and proper retained-column binding; continuum physical-domain correspondence, residual adapters and runtime refinement remain explicit [first-case obligations](box-1d.md#7-things-to-prove-directly-from-the-tex) |
| [Oscillator inventory](../../../ProjectKoios/QuantumMechanics/HarmonicOscillator/README.md) | substantial 1D continuum closure/basis/evolution and finite truncation work; higher-dimensional completeness and application/runtime bindings retain their recorded limits |
| [Scalar Bloch/chain map](../../api-maps/tight-binding-curvature.md) | actual adopted finite chain and finite scalar hopping-symbol/curvature results; not a full continuum plane-wave representation or general multiband spectral theorem |
| [Hydrogen bridge](../../../ProjectKoios/QuantumMechanics/Operator/Hydrogen.lean) | symmetry, dense-definedness and closability; not exact self-adjoint domain, ESA or the hydrogen spectrum |
| HF / localized-orbital / full PW endpoint | contracts, actual matrix-element/source bindings and corresponding scientific calculations are not established by this task page; no global upstream-absence claim is made |

The [declaration manifest](../../theorem-manifest.md), not this table, determines exact theorem status. Reuse qualified Mathlib/Physlib/Alpha carriers and adequate proofs, preserving existing names, propositions, stable IDs and source/adaptation credit.
