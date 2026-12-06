# Scale-bridge inventory

## Purpose

Bridge tasks identify the mathematical and evidence obligations required to move parameters,
operators or observables between models. A bridge is complete only for a selected pair of models
and a stated validity regime.

## Inventory

| Bridge | Main transferred objects | Status |
|---|---|---|
| [Electronic to reduced operators](electronic-to-reduced/index.md) | retained subspaces, hopping operators, curvature, effective masses | selected first bridge |
| [Electronic to thermodynamic](electronic-to-thermodynamic/index.md) | ground-state, vibrational and configurational energies | deferred |
| [Atomistic to continuum](atomistic-to-continuum/index.md) | stress, elastic response and homogenized coefficients | deferred |
| [Thermodynamic to mesoscale](thermodynamic-to-mesoscale/index.md) | bulk free energy, chemical potentials, interface parameters | deferred |
| [Mesoscale to continuum](mesoscale-to-continuum/index.md) | averaged constitutive response and moving-interface data | deferred |

## Common review questions

For every bridge:

- What is the immutable source statement and selected model revision?
- Are the fine and coarse carriers mathematically compatible?
- Which map performs reduction, averaging or coarse graining?
- Which observable is preserved exactly or approximately?
- Which symmetries, conservation laws and units survive?
- What regularity, gap, stability, scale-separation or ergodicity assumptions are required?
- What is the approximation norm and validity domain?
- Which errors are mathematical and which remain external numerical evidence?
- Is a certificate feasible without importing the runtime into Formal?
- What empirical calibration or validation remains a human scientific decision?

## Composition warning

A chain of bridge diagrams is not automatically an end-to-end theorem. Intermediate reference
states, coordinate systems, measures, units and error norms must match, and errors must be composed
without omission or double counting.
