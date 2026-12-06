# Reference model systems for operator reduction

[Applications](../index.md) · [Discretization](../../numerics/discretization-sampling/index.md) · [Parent models](../../theory/parent-models/index.md)

**Scope:** connect existing QHO, particle-in-a-box and periodic/Mathieu mathematics to actual owner calibration models. The shared [operator-reduction benchmark/paper plan](../../../operator-reduction/index.md) adds the proposed 1D/2D/3D ladder, hydrogen and staged HF endpoint, with localized-orbital and plane-wave representation tracks. Hydrogen/HF extensions and those representation endpoints are planned, not established by this page. These are legitimate reference problems, not synthetic substitutes for a requested material calculation or proof of all application physics.

## Checklist

- [ ] Reuse the [implemented Formal inventory](../../inventory.md), including oscillator/Hermite/completeness/ESA, box/finite-mode, finite ladder/difference, projection and Fourier results at their actual status.
- [ ] Bind the owner operator, units, normalization, interval/cell/domain and boundary conditions to those exact mathematical objects; do not infer finite-box/grid correspondence from a continuum solution.
- [ ] Separate exact analytic solutions, finite matrix identities, discretization/convergence, eigensolver residuals and floating-point realization.
- [ ] Specify what each calibration tests about a representation or algorithm and what it cannot establish for silicon, donor/acceptor models or another discretization.
- [ ] Keep computational basis size, retained-state count and sampling count separate; preserve nonorthogonal orbital metrics instead of treating every basis array as an orthonormal frame.
- [ ] Freeze the Bloch-cell meaning and boundary conventions; test nontrivial periodic coupling, not only free-particle diagonal kinetic energy.
- [ ] Separate frozen-reference HF operator reduction from self-consistent reduced HF and from HF approximation/correlation error; do not infer a DFT implementation or SCF convergence from either.
- [ ] Reuse genuine existing owner artifacts when a checked-result task is separately selected; do not create a new fixture/pilot merely to satisfy a workflow.

**Exit:** one real calibration-family applicability/refinement statement, preserving existing completed proofs and their open physical/numerical boundaries.
