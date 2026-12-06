# Spectral, subspace, alignment and SCF solver contracts

[Numerics map](../index.md) · [Alignment theory](../../theory/operator-alignment/index.md)

**Scope:** numerical eigenspaces, gaps, SVD/polar operations and self-consistency. Exact finite spectral/frame theorems remain reusable, but their hypotheses do not follow from a successful solver call.

## Checklist

- [ ] Bind actual Hermitian/generalized eigenproblems, overlap metrics, ordering, multiplicities and returned vectors; preserve the distinction between eigenvalue accuracy and eigenspace accuracy.
- [ ] Derive residual-to-spectrum/subspace bounds only with the necessary norm, gap and normalization hypotheses, including degenerate clusters.
- [ ] Certify or bound numerical Hermiticity, orthonormality/isometry, spectral gaps and lower singular/principal values instead of treating tolerances as exact equalities.
- [ ] Separate numerical rank decisions, rank-deficient branches and polar completion from full-rank mathematical uniqueness.
- [ ] Propagate solver/frame/subspace error through the actual compression/alignment map and the correct maximum versus RMS spectral inequality.
- [ ] Distinguish an SCF fixed-point residual, convergence of an iteration, uniqueness/stability of a solution and proximity to a selected ground-state/minimizer. None follows from the others without additional analysis.
- [ ] Keep solver/SCF stopping criteria and owner diagnostics separate from a checked certificate and scientific convergence acceptance.

**Exit:** a selected solver-dependent implication with all stability/gap hypotheses and an actual [runtime evidence obligation](../../runtime-bindings/index.md), not a theorem that NumPy/QE always returns an exact eigensystem or converged parent.
