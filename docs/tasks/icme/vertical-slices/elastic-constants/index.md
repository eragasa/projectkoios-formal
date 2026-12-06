# Deferred vertical slice: elastic constants across scales

## Motivation

Elastic constants provide a recognizable ICME quantity that can be followed from electronic energy
through atomistic and thermodynamic models to a continuum weak form. This is a strong second slice,
not the first Project Koios milestone.

## Candidate chain

```text
DFT energy under lattice deformation
→ atomistic/Cauchy–Born energy density
→ finite-temperature Helmholtz or Gibbs response
→ homogenized stiffness tensor
→ linear-elasticity weak form and FEM discretization
```

## Required stages

1. define reference lattice, deformation gradient, strain measure and energy normalization;
2. prove force/stress relations with all basis and Pulay terms addressed;
3. define the second variation under sufficient differentiability;
4. prove major/minor symmetries only from the selected energy and strain conventions;
5. require mechanical stability before claiming positive definiteness;
6. incorporate thermal, configurational or fluctuation corrections separately;
7. state Cauchy–Born, homogenization or RVE assumptions;
8. bind the tensor to a continuum constitutive law;
9. discharge domain, boundary and null-space assumptions for Korn and Lax–Milgram; and
10. prove the selected FEM consistency/stability/error result separately.

## Risks

- Materials near phase transitions or instabilities need not have positive-definite stiffness.
- Finite differences of noisy energies do not establish an exact Hessian.
- Zero-temperature crystalline response is not automatically a finite-temperature polycrystalline
  constitutive tensor.
- RVE convergence requires more than a large finite cell.
- FEM well-posedness does not validate the fine-to-coarse constitutive bridge.

## Entry gate

Begin only after the first electronic reduced-operator bridge has produced a reusable pattern for
units, reference states, observables and decomposed errors, and after a concrete elasticity consumer
is selected.
