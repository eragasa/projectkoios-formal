# Parent problems, geometry, units and operator realizations

[Theory map](../index.md) · [KSD program](../../index.md)

**Scope:** identify the actual reference problem before reducing it. The scalar periodic training parent, pristine silicon, neutral phosphorus defect and spinor boron defect are different branches, not interchangeable instances of an unspecified Hamiltonian.

## Reuse and sources

Use the KSD physical specification through the [owner map](../../runtime-bindings/index.md), existing Formal Schrödinger/KS domain and spin layers, the [thesis-led DFT work](../../../dft/index.md), and [PhysKit foundations](../../../lean-checked-physics/index.md). Source assumptions and model constants remain explicit; source copying does not prove them.

## Checklist

- [ ] Freeze geometry, lattice/basis, units, boundary conditions, state space, occupations, XC/pseudopotential model, spin/SOC, charge state and energy reference for the selected branch.
- [ ] Relate PhysKit finite-domain/index/wrap semantics to the selected mathematical coordinates; integer indices are not physical lengths. Preserve reciprocal-basis and $2\pi$ conventions.
- [ ] State actual operator/form domains and realization; distinguish symmetry, closability, self-adjointness, essential self-adjointness, existence and numerical approximation.
- [ ] Separate an assumed converged KS parent from a proof of minimizer/SCF existence, uniqueness or convergence; reuse the existing DFT work instead of restarting it.
- [ ] Keep neutral donor screening/occupation distinct from an ionized donor-core model, and the non-SOC bulk branch distinct from spinor/SOC acceptor physics.
- [ ] Record physical/model assumptions separately from exact mathematics and from discretization choices.

**Exit:** one explicit parent contract, source/API crosswalk and unresolved-assumption list, sufficient for a named [application](../../applications/index.md) to state what it reduces. No physical validation or universal parent theorem is inferred.
