# Band geometry, curvature and effective mass

[Theory map](../index.md) · [Current 1D curvature slice](../../applications/periodic1d-isolated-band/curvature/index.md)

**Scope:** derivatives of an actual band/cluster and their interpretation in physical coordinates. This is distinct from differentiating arbitrary matrix entries or fitting sampled energies.

## Checklist

- [ ] Research the selected band model and prior derivative/mass statements before fixing a formal target; distinguish original statements, adaptations and local corollaries.
- [ ] Specify band/cluster, expansion point/valley, differentiability, gap/nondegeneracy and any multiband/degenerate effective operator.
- [ ] Supply the actual continuous hopping/torus interpolant and integer representatives before differentiation; finite-mesh equality does not determine off-grid derivatives.
- [ ] Prove selected finite-hopping first/second derivative identities and derivative-weighted truncation bounds. Energy agreement or unweighted Fourier-tail power alone does not certify a Hessian.
- [ ] For matrix models, include eigenvector/interband and, where relevant, overlap-metric derivative terms. Keep exact full-field gauge invariance separate from differentiation/truncation of a momentum-dependent matrix gauge; band curvature is not a retained matrix-entry Hessian.
- [ ] Carry reciprocal-basis, $2\pi$, energy, length and $\hbar$ factors into the inverse-mass convention; distinguish reduced coordinate, physical wave vector and momentum.
- [ ] Establish the needed band/projector perturbation and Taylor bounds. $C^2$ alone does not supply a cubic remainder.
- [ ] Control scalar/matrix mass inversion away from zero/singularity, with sign/positive-curvature and degeneracy hypotheses stated rather than inferred from a fit.

**Exit:** one source-reconciled mathematical band-geometry statement with physical-model limits. [Numerical curvature](../../numerics/curvature-and-mass/index.md) supplies estimator/error contracts; [continuum reduction](../continuum-reduction/index.md) requires additional approximation theory.
