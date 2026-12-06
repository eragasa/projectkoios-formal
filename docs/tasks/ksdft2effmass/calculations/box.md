# Box: first numerical proof slice

[All calculation families](index.md) · [Native library bindings](libraries.md#box)

## Actual source and statement

Consumer: `calculations/research-monograph/particle-in-box/`, including its fixed-mode convergence, high-eigenpair, norm and identifiability studies. Its retained convention is $L=m=\hbar=1$, $h=1/(N+1)$, with $N=8,16,32,64,128,256$. This slice addresses analytical dispersion error, not all five studies or the floating-point execution.

The source protocol gives

$$
E_n=\frac{\pi^2n^2}{2},\qquad
E_{n,N}=2(N+1)^2\sin^2\!\left(\frac{n\pi}{2(N+1)}\right).
$$

The inspected maintained implementation is `python/src/ksdft2effmass/analysis/model_systems/particle_in_box/model.py`, `ParticleInBoxAnalytical.energy_levels` and `ParticleInBoxFiniteDifference.discrete_energy_levels`. `campaigns/piab1d/convergence.py` uses the actual tridiagonal eigensolve; `campaigns/piab1d/verification.py`, `ParticleInBoxConvergenceVerifier`, independently compares the observed relative error with $1-(\sin z/z)^2$. These are distinct computed and exact-reference channels.

## Mathlib-derived analytical bounds

Start from native `Real.abs_sub_sin_le` and `Real.sin_sq_le_sq`, not a newly axiomatized approximation rule. The private Lean draft derives

$$
0\leq x^2-\sin^2x\leq\frac{x^4}{3},
$$

then specializes to

$$
0\leq E_n-E_{n,N}
\leq\frac{\pi^4n^4}{24(N+1)^2}.
$$

For $n>0$, it also derives

$$
0\leq\frac{E_n-E_{n,N}}{E_n}
\leq\frac{\pi^2n^2}{12(N+1)^2}.
$$

These bound the exact closed-form expressions. For an actual nonzero finite-grid eigenstate, retain the admissible mode restriction $1\leq n\leq N$ and the existing mode/eigensystem obligations. The constants depend on $n$; this is not a uniform bound tending to zero over all growing mode indices.

The draft's cosine identity connects $E_{n,N}$ to the existing `ProjectKoios.QuantumMechanics.Piab1d.dirichletPhaseAngle` and finite canonical-mode carrier, rather than introducing another box representation. It is not yet a full refinement proof for the tridiagonal eigensolver, represented matrix or serialized eigenvalues.

## Physlib and PhyslibAlpha binding

A fifth private lemma scales the analytical inequality by $\hbar^2/(mL^2)$ on the actual `QuantumMechanics.InfiniteSquareWell 1` parameter carrier, with $L=Q.upper(0)-Q.lower(0)$ and Physlib's declared `Constants.ℏ`. This is a real-scalar parameter bridge, not an empirical constant or Pint-conversion validation.

The pinned core `InfiniteSquareWell/Basic.lean` defines the well, restricted measure and Hilbert space, but its Hamiltonian/ESA/quantum-system entries are **informal**. No proved continuum realization is inferred from them. PhyslibAlpha's domain-aware spectral-resolution and unitary-conjugation APIs are the relevant later interface once the actual operator/domain/resolution is constructed; they must not be filled with assumed endpoint data to claim the bridge is complete.

## Evidence and remaining work

Private workspace: `/private/tmp/koios-numerics.z4k__t4k/`. `Box.lean` contains `sq_sub_sin_sq_bound`, `energy_error`, `cosine_energy`, `relative_energy_error` and `well_scaled_energy_error`. All five compile without warnings and their named axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. `APIs.lean` successfully checks selected actual Mathlib/core/Alpha declarations together; its four selected library axiom reports are standard-only as well. The bounded missing core square-well module was built using populated dependencies. This is not a repository-wide build, whole-library axiom audit, integrated production result or manifest-status change.

- [ ] Freeze the production statement/API placement and complete the textbook companion, source crosswalk, actual non-Audit consumer and manifest/audit integration before promotion.
- [ ] Derive fixed-mode convergence from the explicit bound and separately formalize a nonuniform high-mode dispersion statement.
- [ ] Bind the source's represented tridiagonal entries, positivity, mode ordering/nonzero basis and exact continuum spectrum/domain; reuse existing finite mode mathematics and adequate pinned library results.
- [ ] Bound rounded parameters, stored $\pi$, integer conversion, spacing, sine evaluation, products and the independently computed analytical reference. Exact-real formula agreement is not floating-point equivalence.
- [ ] Derive eigensolver/output bounds from actual residual/gap/normalization evidence; the retained verifier's machine-epsilon allowances are not accepted Lean arithmetic bounds by assertion.
- [ ] Treat common-space projection/norm/identifiability studies as separate numerical consumers; do not infer operator convergence by comparing raw norms on changing grids.

No retained calculation has been rerun, modified or accepted by this slice. No runtime certificate, general continuum theorem, material result or numerical-library adoption is claimed.
