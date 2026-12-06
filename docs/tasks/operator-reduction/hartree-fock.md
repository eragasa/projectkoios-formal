# Hartree–Fock endpoint before DFT

[Programme](index.md) · [Execution priorities](../index.md#current-priority) · [Representation tracks](representations.md) · [Benchmarks](benchmarks.md) · [Common protocol](protocol.md)

**Scheduling:** frozen-reference HF follows the initial one-particle benchmarks and the required orbital/density/integral contracts. Self-consistent reduced HF is a later stage, not the immediate task. Neither HF nor periodic HF is a prerequisite for the independent plane-wave representation track.

## Physical and mathematical distinction

HF introduces a density-dependent Fock operator, schematically $F[P]=h+V_H[P]-K[P]$. Spatial-orbital versus spin-orbital density conventions and occupation factors must be fixed before using this formula quantitatively. For fixed density input, the operator acts linearly on states; finding that input self-consistently is a different, nonlinear problem.

### Stage A: frozen-reference Fock operator

- [ ] Select a source-qualified reference density in one finite orbital parent and hold it fixed while constructing/reducing/comparing its Fock operator.
- [ ] Use hydrogen only as a one-electron control: one-electron HF has no genuine electron-correlation test, and any finite-basis/discretization error remains.
- [ ] Prefer closed-shell helium as the first interacting example. Include virtual/test orbitals in the operator comparison rather than reducing immediately to one occupied spatial orbital and one energy number.
- [ ] State the result as reduction of a reference HF operator, not a self-consistent reduced-HF solution.

### Stage B: self-consistent reduced HF

- [ ] Transform the one- and two-electron quantities consistently, preserve electron number/occupation/spin constraints, and reconstruct the reduced density in its declared metric.
- [ ] Distinguish projection of a reference density/Fock operator from rebuilding the HF problem and solving it within a smaller space; the two procedures are not generally interchangeable.
- [ ] Separate an SCF fixed-point residual, solver termination and variational/global-minimum claims. Convergence and correct occupancy are not assumed from an energy value alone.
- [ ] Consider H₂ geometry dependence after the atomic example. Restricted-HF symmetry/correlation limitations, especially in stretched configurations, must not be relabelled as operator-reduction error.

## First-paper scope decision

The recommended first-paper capstone is a bounded frozen-reference helium example, subject to a separately frozen scientific protocol and available evidence. Self-consistent helium/H₂ is the next stage unless explicitly brought into the paper's reviewed scope. This is a recommendation, not an already selected or executed calculation.

HF and Kohn–Sham/generalized-Kohn–Sham theories can reuse representation, density and comparison machinery, but have different energy/effective-operator constructions. Reaching this representation endpoint does not supply an exchange-correlation functional, justify its approximation, prove SCF convergence or complete DFT.
