# Common operator-reduction benchmark protocol

[Programme](index.md) · [Execution priorities](../index.md#current-priority) · [Benchmarks](benchmarks.md) · [Representation tracks](representations.md) · [HF endpoint](hartree-fock.md)

**Immediate deliverable:** freeze one concrete **1D Dirichlet particle-in-a-box** benchmark contract. This page is the checklist for that contract, not an already frozen model, a calculation protocol approval or execution authorization. The 1D oscillator is the next reuse case, not a second simultaneous starting project.

## First contract to freeze

The [source-qualified first-box specification and TeX-derived proof list](box-1d.md) now fixes the mathematical $D=8$, $M=3$ case, distinguishes the source control from proposed comparison/observable extensions, and names the exact remaining bridges. It does not freeze numerical acceptance tolerances, authorize a run or mark these gates discharged merely because the formulas are written down.

- [ ] Identify the exact source and physical box model, interval/length, mass and energy/length units, normalization, boundaries and operator or form domain.
- [ ] Decide which continuum object is the reference and which actual finite parent is compared; do not identify the existing exact finite-difference spectrum with the continuum Hamiltonian without its bridge.
- [ ] Identify the basis/grid inventory $D$, retained inventory $M$ and the actual state-synthesis maps between them.
- [ ] Specify the operator-reduction procedure, candidate classes, free parameters, allowed alignment and a common-candidate acceptance criterion before selecting optimizer outputs.
- [ ] Select one observable in addition to energy, explicit positive/nontrivial/failing controls and distinct error channels.
- [ ] Map each required assertion to an existing checked declaration, a precisely sourced analytic input or an explicitly open obligation. Read only the sources needed for this selected case through the maintained owner chain.

**First exit:** one readable case specification with no ambiguous parent, representation, reduction rule or comparison criterion, and a bounded list of the missing bridges. Do not start a broad library rewrite, a numerical run or the next family just to fill this checklist.

## Reusable contract checklist

Before implementing or running a case, freeze one source-qualified contract containing:

- [ ] The scientific question, parent Hamiltonian, domains/boundaries, dimensionality, units, scales and actual source revision/locations.
- [ ] The computational basis/geometry and finite inventory $D$, retained subspace/frame and inventory $M$, occupations and physical observable(s).
- [ ] The reduction algorithm, candidate model hierarchy, conformant embeddings, allowed alignment family, energy reference and norms/normalizations.
- [ ] Spectral comparison with degeneracy-aware matching, aligned operator discrepancy, retained-space leakage/residual and at least one appropriate observable, such as density, localization, transition matrix elements or dispersion/curvature.
- [ ] One common candidate when testing simultaneous spectral/operator admissibility; do not combine separately optimized endpoints into an unproved common witness.
- [ ] Reference/oracle provenance and positive, nontrivial and deliberately failing controls. Analytic eigenstates may be oracles without being supplied as the reduction's answer.
- [ ] Separate computational-basis/domain truncation, retained-space/model selection, additional interpolation/Fourier truncation, solver, quadrature and arithmetic errors, plus HF approximation/correlation and SCF errors where applicable.
- [ ] Current theorem coverage and explicit proof/refinement gaps, numerical-evidence status and the remaining scientific-acceptance decision.

Use the existing [numerical work packages](../ksdft2effmass/numerics/index.md), [runtime-binding task](../ksdft2effmass/runtime-bindings/index.md) and [citation-first reading sequence](../ksdft2effmass/theory/operator-alignment/index.md#source-reading-sequence). Do not invent a Formal-local PDF/transcript pipeline, restart the stopped synthetic fixture, or treat acquisition/API inspection as completed source reading.
