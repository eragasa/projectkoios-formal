# ICME and multiscale materials-modeling formalization

## Status

**Scheduling: long-term horizon.** Follow the [root priority queue](../index.md#current-priority); the immediate work is the pre-DFT benchmark programme. “First slice” below means first within the ICME roadmap, not the next benchmark or the first proposed arXiv paper.

This is a long-term program decomposition, not a claim that Project Koios currently formalizes the
entire Integrated Computational Materials Engineering stack. No new theorem, runtime binding,
material result or scientific-validation claim is established by these task documents.

## Objective

Build a Lean-checked mathematical spine from quantum electronic structure to continuum engineering
by proving explicit reduction and upscaling contracts between selected models. Each bridge must
identify its validity regime and preserve formal proof, numerical evidence and physical validation
as separate authority classes.

## Scale map

The programme diagram is retained here, with the long-term scale architecture, rather than placed ahead of the current task queue.

```mermaid
flowchart LR
    DFT[Electronic structure and DFT]
    RO[Reduced electronic operators]
    MD[Atomistic and molecular models]
    TH[Thermodynamic models]
    PF[Mesoscale and phase-field models]
    CT[Continuum FEM / CFD / ALE]
    NUM[Shared numerical verification]

    DFT --> RO
    DFT --> MD
    DFT --> TH
    RO --> CT
    MD --> TH
    MD --> CT
    TH --> PF
    PF --> CT
    NUM -. error and refinement contracts .-> DFT
    NUM -. error and refinement contracts .-> RO
    NUM -. error and refinement contracts .-> MD
    NUM -. error and refinement contracts .-> TH
    NUM -. error and refinement contracts .-> PF
    NUM -. error and refinement contracts .-> CT
```

| Scale | Candidate theory | Candidate bridge obligation |
|---|---|---|
| [Electronic](scales/electronic/index.md) | DFT, Bloch theory, spectral subspaces, forces and response | energy/force consistency, reduced bands and effective operators |
| [Atomistic](scales/atomistic/index.md) | Hamiltonian and statistical mechanics, MD integrators, observables | potentials, virial stress, coarse-grained interactions |
| [Thermodynamic](scales/thermodynamic/index.md) | free energies, chemical potentials, convexity and phase equilibrium | DFT/phonon/configurational data to Gibbs models |
| [Mesoscale](scales/mesoscale/index.md) | phase-field energies, Allen–Cahn and Cahn–Hilliard dynamics | thermodynamic/interfacial data to diffuse-interface coefficients |
| [Continuum](scales/continuum/index.md) | elasticity, transport, FEM, CFD and ALE weak formulations | homogenized constitutive data and stable discretizations |

## Bridge map

- [Bridge architecture](architecture/index.md)
- [Bridge inventory](bridges/index.md)
- [Electronic to reduced operators](bridges/electronic-to-reduced/index.md)
- [Electronic to thermodynamic models](bridges/electronic-to-thermodynamic/index.md)
- [Atomistic to continuum models](bridges/atomistic-to-continuum/index.md)
- [Thermodynamic to mesoscale models](bridges/thermodynamic-to-mesoscale/index.md)
- [Mesoscale to continuum models](bridges/mesoscale-to-continuum/index.md)

## Vertical slices

- **Selected first slice:** [DFT to effective operators and transport](vertical-slices/dft-effective-transport/index.md).
- **Deferred comparative slice:** [elastic constants across scales](vertical-slices/elastic-constants/index.md).

The first slice is selected because it matches the existing `projectkoios-formal`, BandGauge,
`ksdft2effmass`, PhysKit, Numerics/Optimization and transport research assets. Elastic constants
remain a strong later ICME demonstration but should not displace the active reduced-operator chain.

## Shared work

- [Verification sequence](verification/index.md): exact theory, approximation, discretization,
  arithmetic, runtime binding and scientific validation.
- [Roadmap](roadmap/index.md): bounded phases and gates.
- Existing [numerics plan](../numerics/index.md): owner-connected error and execution contracts.
- Existing [Lean-checked physics plan](../lean-checked-physics/index.md): physical models, units and
  runtime refinement.

## Non-goals for the organizational phase

- Do not introduce a new `MatSciLean` repository or package.
- Do not add broad scale namespaces before a selected theorem and consumer justify them.
- Do not duplicate runtime models or solvers in Formal.
- Do not imply that a proved conditional bridge establishes empirical model adequacy.
- Do not start all scales simultaneously.
- Do not make completion of full continuum DFT, MD, CALPHAD, phase-field or CFD theory a gate on
  bounded finite reduced-operator results.
