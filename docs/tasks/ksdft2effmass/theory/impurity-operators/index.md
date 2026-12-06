# Defects and impurity operators

[Theory map](../index.md) · [Phosphorus](../../applications/phosphorus-silicon/index.md) · [Boron](../../applications/boron-silicon/index.md)

**Scope:** define a defect perturbation in a common represented space, then analyze localization and spectral consequences. Neutral self-consistent changes are not automatically ionized impurity potentials.

## Reuse

Use existing common-space/aligned subtraction, folding/route algebra, spin decomposition, finite rank-one determinant/resolvent and supplied-root eigenvector results. The [inventory](../../inventory.md) identifies remaining root, rank-$r$ and Feshbach obligations; a supplied secular root is not an existence theorem.

## Checklist

- [ ] Freeze host/defect branches, compatible state spaces/bases, cell geometry, scalar energy reference, spin/charge/occupation and extraction convention.
- [ ] Define the actual projected perturbation only after [alignment](../operator-alignment/index.md), retaining host/defect projection, numerical and reference errors separately.
- [ ] Specify shell/local/nonlocal decompositions and offsite/cross-coupling terms; do not infer impurity locality from band agreement or a radial plot.
- [ ] Develop selected secular-root positivity, monotonicity, existence/uniqueness/count and bracket soundness from explicit operator/resolvent hypotheses.
- [ ] Extend rank-one results to selected higher-rank/Woodbury or Feshbach reductions only when a real consumer needs them; bound eliminated-sector residuals.
- [ ] Distinguish finite periodic arrays, finite-volume defects, isolated-impurity limits and physical binding energies; prove the required limit/approximation rather than relabeling a supercell.

**Exit:** an identified impurity operator and a bounded spectral/locality theorem under explicit premises. No donor/acceptor physics or numerical root certificate is inherited automatically.
