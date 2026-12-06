# Atomistic scale

## Scope

Atomistic work covers particle and molecular models used after selecting an interatomic or
coarse-grained interaction. The interaction's origin and adequacy remain separate from the exact
mechanics proved for it.

## Candidate theory

- Hamiltonian and Lagrangian mechanics for finite particle systems;
- NVE, NVT and NPT model definitions and invariant measures;
- Liouville flow and ergodic/statistical assumptions;
- symplectic and splitting integrators, beginning with Velocity Verlet;
- energy, momentum and angular-momentum invariants where applicable;
- radial and correlation observables; and
- microscopic force, stress and heat-flux definitions.

## Bridge obligations

- bind a DFT-derived, fitted or learned potential to a precise energy and force model;
- prove force/energy consistency rather than infer it from sampled agreement;
- retain permutation, translation, rotation and locality symmetries;
- distinguish exact integrator invariants, modified-energy bounds and observed drift;
- specify thermostat/barostat dynamics rather than treating ensemble labels as proofs; and
- expose finite-time, finite-size, sampling and statistical errors.

## Later exit candidates

- one conservative finite-particle model with a proved symplectic update contract; or
- one microscopic-to-virial stress identity under explicit boundary and averaging conventions.

No atomistic implementation work is selected by the current first milestone.
