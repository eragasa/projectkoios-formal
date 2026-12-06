# Atomistic to continuum models

## Objective

Derive selected continuum stress, elasticity or transport coefficients from a precisely specified
atomistic model and averaging procedure.

## Candidate theory

- virial and Irving–Kirkwood-type stress identities;
- Cauchy–Born energy under affine lattice deformation;
- linear-response and fluctuation formulas;
- representative-volume averaging;
- Hill–Mandel macro-homogeneity; and
- periodic, Dirichlet, Neumann or mixed-cell homogenization.

## Obligations

- fix finite/infinite system, ensemble, boundary conditions and reference configuration;
- distinguish instantaneous microscopic stress from time, ensemble and spatial averages;
- state ergodicity or sampling assumptions instead of inferring them from trajectories;
- prove frame and translation covariance for the selected definition;
- identify thermodynamic-limit or scale-separation hypotheses;
- state RVE representativeness and stochastic assumptions;
- separate constitutive identification from its FEM use; and
- expose finite-size, finite-time and statistical uncertainty.

## Stability warning

Symmetry may follow from a sufficiently regular energy Hessian. Positive definiteness does not:
it requires an explicit stable reference state and can fail near an instability or phase change.
