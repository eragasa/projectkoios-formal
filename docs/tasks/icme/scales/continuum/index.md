# Continuum engineering scale

## Scope

Continuum work consumes selected constitutive and transport data in weak formulations suitable for
engineering-scale analysis and discretization.

## Candidate theory

- Cauchy balance laws and constitutive relations;
- linear and nonlinear elasticity, hyperelasticity and selected plasticity models;
- diffusion, drift–diffusion and other transport equations;
- incompressible or compressible fluid models where selected;
- weak formulations, coercivity, compactness and stability;
- finite-element and Galerkin discretization;
- Reynolds transport and Arbitrary Lagrangian–Eulerian mesh kinematics; and
- geometric conservation laws for moving meshes.

## Bridge obligations

- identify the constitutive tensor or transport coefficient and its fine-scale provenance;
- prove symmetry, frame indifference or positivity only under explicit model hypotheses;
- state domain regularity, boundary conditions and null-space removal needed by Korn,
  Poincaré or Lax–Milgram arguments;
- distinguish constitutive stability from discrete stability;
- bind reference and current configurations consistently;
- expose mesh, quadrature, time-integration and linear/nonlinear solver errors; and
- preserve mass, momentum or geometric conservation only for schemes that actually satisfy it.

## First relevant consumer

For the selected vertical slice, the initial continuum consumer is an effective-mass or transport
operator on a larger spatial domain, not full FEM/CFD/ALE coverage.
