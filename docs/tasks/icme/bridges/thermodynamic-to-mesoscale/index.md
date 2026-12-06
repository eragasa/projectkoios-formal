# Thermodynamic to mesoscale models

## Objective

Connect bulk thermodynamic free energies and selected interfacial or kinetic data to a phase-field
functional and evolution law.

## Candidate chain

```text
calibrated bulk free energy and chemical potentials
+ gradient/interfacial contribution
+ mobility model
→ phase-field functional
→ Allen–Cahn or Cahn–Hilliard evolution
```

## Obligations

- preserve composition, temperature, pressure and reference-state conventions;
- distinguish homogeneous bulk free energy from gradient regularization;
- bind gradient coefficients to an explicit atomistic, interfacial or empirical source;
- derive chemical potentials through justified variational derivatives;
- prove mass conservation or free-energy dissipation for the selected PDE;
- state mobility positivity, anisotropy and boundary conditions;
- separate equilibrium matching from kinetic calibration; and
- treat the sharp-interface limit as a separate asymptotic theorem with a stated scaling regime.

## Numerical follow-up

A discrete Cahn–Hilliard or Allen–Cahn method requires its own mass/dissipation and convergence
proof. The continuum identity does not automatically transfer to finite differences, spectral
methods or finite elements.
