# Electronic structure to thermodynamic models

## Objective

Connect selected electronic, vibrational and configurational calculations to a finite-temperature
free-energy model without treating zero-temperature DFT energies as Gibbs free energies by default.

## Candidate chain

```text
selected electronic energies
+ phonon or vibrational contribution
+ electronic/magnetic/configurational contribution
→ Helmholtz free energy
→ pressure or Legendre transformation
→ Gibbs free energy and phase comparison
```

## Obligations

- specify reference structures, compositions, charge states and energy zeros;
- state the Born–Oppenheimer, harmonic, quasiharmonic or cluster assumptions actually used;
- prove finite partition-function and Legendre-transform statements under exact hypotheses;
- account for volume, pressure, temperature and composition domains;
- separate truncation/fitting errors from DFT and phonon numerical errors;
- distinguish convexification from the unrelaxed model curve; and
- retain CALPHAD assessment and experimental fitting as external scientific evidence.

## First possible milestone

A small finite configurational or harmonic model with a proved free-energy identity and convexity
statement. This remains deferred until the selected electronic reduced-operator bridge is stable.
