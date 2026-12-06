# Calculation numerics

[Program](../index.md) · [Proof list](../proofs/index.md) · [Mathlib / Physlib / PhyslibAlpha bindings](libraries.md) · [First numerical slice: box dispersion](box.md)

This is the numerical worklist for the **actual current `ksdft2effmass/calculations/` tree**. All 25 packages in its root index have been located and their primary records inspected, including proposed and extraction-only packages. The first pass enumerated 579 files, inspected selected protocols, and followed the box producer/verifier into maintained source. Enumeration is not a review of every file or verification of every result.

Source checkout: `/Users/eugene/repos/ksdft2effmass`, branch `work/monograph-current-library-capabilities`, commit `4835e7bf9161729cc8f0537bcc13db083896a6ae`. `git status --porcelain=v1 --untracked-files=all` reports 325 entries overall and zero under `calculations/`; ignored state is not thereby certified. The retained packages and their statuses are source observations, not new Formal acceptance. Old family names in the [historical inventory](../inventory.md) must not substitute for this checkout's actual paths.

Paths in the tables are relative to `calculations/`. Their `README.md` or root-index-linked primary record supplies the package status; protocols, amendments and source identities must be read before each later proof/refinement tranche. **No calculator, retained-result verifier, plotting script or archive extractor has been executed in this pass.**

## Bulk silicon: five packages

| Package | Source status | Numerical statement or contract to establish | Library binding |
|---|---|---|---|
| `bulk-silicon/materials-project/` | External reference data | Prove unit/coordinate conversion and lattice-metric identities; distinguish tolerance-qualified symmetry metadata from exact symmetry and a production lattice parameter. | [Geometry and units](libraries.md#geometry-and-units) |
| `bulk-silicon/qe-example01-si-scf-davidson/` | Accepted tutorial reproduction | Relate SCF residual, solver/basis error and printed energy to the declared KS reference; printed agreement and exit zero are not a bound on the exact solution. Preserve unresolved IEEE flags. | [Physical operators](libraries.md#physical-operators-and-domains) |
| `bulk-silicon/qe-example01-si-bands-davidson/` | Calculated tutorial; awaiting source-owner review | Bound finite eigenproblem residuals and band ordering on the actual tutorial path; account for printed precision before comparisons. No valley or mass claim follows from this path. | [Spectral and frame errors](libraries.md#spectral-and-frame-errors) |
| `bulk-silicon/qe-7.5-si-scf-smoke-comparison/` | Calculated mechanical comparison | Bound coordinate/unit/print-rounding effects in the two-version comparison; distinguish native-array differences from printed equality and backend conformance. | [Geometry and units](libraries.md#geometry-and-units), [physical operators](libraries.md#physical-operators-and-domains) |
| `bulk-silicon/production-convergence-preflight/` | Provisional finite-setting bootstrap | Separate cutoff, SCF, reciprocal sampling and observable errors; finite differences between tested settings do not bound the infinite-setting error. Preserve the unclassified IEEE-warning blocker and no-selected-cutoff/mesh boundary. | [Physical operators](libraries.md#physical-operators-and-domains), [quadrature](libraries.md#quadrature) |

## Conference Paper 1: eight packages

Common prefix: `ICMSEP2026/conference/paper_1/`.

| Package | Source status | Numerical statement or contract to establish | Library binding |
|---|---|---|---|
| Parent `paper_1/` | Calculated scalar admissible-set demonstration | Connect interval endpoints, common witness and global separation lower/upper bounds to exact or outward-enclosed input values; no plot/grid establishes separation. | [Quadratics and certificates](libraries.md#quadratics-and-certificates) |
| `isolated-band/` | Retained M1 | Separate finite PW reference, FD refinement, centered transform, truncation, direct fit, withheld evaluation, bandwidth and curvature errors. Bind actual complex operations and scalar-loop versus NumPy reductions. | [Fourier and curvature](libraries.md#fourier-and-curvature), [box stencil](box.md) |
| `multiband-alignment/` | Retained M2 | Bound eigenspace/projector error, polar conditioning, closure, pointwise/global alignment and truncation separately; retain the right-action convention and nonidentity-gauge test's limited scope. | [Spectral and frame errors](libraries.md#spectral-and-frame-errors) |
| `constrained-admissible-sets/` | Retained M3 | Establish the positive-definite, unclipped quadratic premises for all finite alignment branches; bound computed extremes and certify witness membership/separation in the same metric. | [Quadratics and certificates](libraries.md#quadratics-and-certificates) |
| `constrained-admissible-sets-threshold-sensitivity/` | Post-hoc reanalysis | Justify shared-axis/shared-center approximations or retain perturbation enclosures before claiming an exact threshold-distance curve; keep compatibility and resolution crossings separate. | [Quadratics and certificates](libraries.md#quadratics-and-certificates) |
| `two-dimensional-common-space/` | Draft M4; unexecuted | Prove the sampled Fourier map is an isometry, derive the skew-cell pure/mixed FD symbol, and prove the common-space discrepancy is the declared diagonal kinetic-symbol difference when all potential transfers are resolved. | [Geometry](libraries.md#geometry-and-units), [Fourier](libraries.md#fourier-and-curvature) |
| `hopping-shell-hierarchy/` | Draft HSH-1; unexecuted | Prove symmetry projection and common-space shell nesting; retain projection error, then certify critical-class decisions through witnesses and global bounds. No critical shell has been calculated. | [Fourier](libraries.md#fourier-and-curvature), [quadratics](libraries.md#quadratics-and-certificates) |
| `silicon-wannier-kinetic-preview/` | Extraction of external tutorial prototype | Bind the 64-block finite transform, same-frame $H=T+R$ split, componentwise truncation and separate spectral errors. The finite non-kinetic remainder is not an identified local scalar potential. | [Fourier](libraries.md#fourier-and-curvature), [spectral errors](libraries.md#spectral-and-frame-errors) |

## Research monograph: twelve packages

Common prefix: `research-monograph/`.

| Package | Source status | Numerical statement or contract to establish | Library binding |
|---|---|---|---|
| `harmonic-oscillator/` | Calculated comparison | Bound Hermite evaluation, finite-box tails, quadrature/Gram conditioning, orthonormalization, FD error and pulled-back operator discrepancy separately. | [Oscillator](libraries.md#oscillator), [quadrature](libraries.md#quadrature) |
| `particle-in-box/` | Calculated; numerical proof prototype started | Fixed-mode dispersion error and relative error; separately full-spectrum/nonuniform dispersion, eigensolver residuals, same-grid norms and identifiability fits. The [box slice](box.md) begins the analytical error component. | [Box](libraries.md#box) |
| `periodic-1d/` | Calculated nominal/stress/composite/Wannier studies | Separate PW/FD parent errors, Mathieu oracle normalization, phase transport, scalar/block FFT, tail/withheld errors and external localization. Missing retained frame/density arrays limit independent reconstruction of several reported channels. | [Fourier](libraries.md#fourier-and-curvature), [spectral errors](libraries.md#spectral-and-frame-errors) |
| `periodic-2d/` | Accepted bounded synthetic exercise | Prove product/separable oracles, nonseparable FD and mixed curvature, rank-three frame error and shell tails. Treat QWZ/Hofstadter/Haldane phase diagnostics, failed/corrected Wannier attempts and embedding sensitivity as distinct substudies. | [Geometry](libraries.md#geometry-and-units), [topology](libraries.md#topology-and-localization) |
| `periodic-2d-optimizer-basin/` | Calculated, including negative convergence evidence | Bound common-estimator quadrature and spread/center/density comparisons; distinguish optimizer stationarity from convergence/global optimality and retain censored endpoints. Regression is post-hoc, not physical uncertainty quantification. | [Quadrature](libraries.md#quadrature), [topology/localization](libraries.md#topology-and-localization) |
| `impurity-spin-spaces/` | Accepted bounded synthetic exercise | Refine spin lift, block permutation, rotations, half-partial-trace fit and Pauli residuals under numerical input/reduction error. Do not equate generic spin degeneracy with an SOC Hamiltonian. | [Spin](libraries.md#spin) |
| `impurity-defect-1d/` | Calculated planted extraction | Propagate parent, map, energy-anchor, truncation and numerical residual errors through the common-space subtraction and model-class fits; keep finite-size and observable channels separate. | [Spectral/frame errors](libraries.md#spectral-and-frame-errors), [operators](libraries.md#physical-operators-and-domains) |
| `impurity-defect-1d-independent-route/` | Calculated independent routes | Bound real-space versus folded-fiber routes with the same parent and support; derive the induced metric/dual for weighted coordinates and preserve altered-contract noncommutativity controls. | [Fourier](libraries.md#fourier-and-curvature), [operators](libraries.md#physical-operators-and-domains) |
| `impurity-defect-1d-blind-alignment/` | Accepted bounded synthetic exercise | Derive polar/partial-isometry identifiability and noise sensitivity from anchor singular values and the energy-reference estimator; hidden authored values remain post-inference oracles. | [Spectral and frame errors](libraries.md#spectral-and-frame-errors) |
| `impurity-defect-1d-analytical-oracle/` | Calculated resolvent/root study | Prove below-edge Green-function monotonicity and the actual pole-coupling condition, then certified root existence/uniqueness, brackets and vector/projector errors. Bound each primitive inverse, finite sum and bisection comparison. | [Resolvents and roots](libraries.md#resolvents-and-roots) |
| `impurity-defect-1d-continuum-refinement/` | Calculated; negative profile-crossover result retained | Prove scaled-dispersion remainder and operator/observable transfer through explicit embeddings; separate continuum grid/domain, supercell, lattice scale and profile width. | [Box/stencils](box.md), [operators](libraries.md#physical-operators-and-domains) |
| `impurity-defect-2d/` | Accepted bounded Stage A/B/C packages plus failures/designs | Prove two-direction seam and twist-gauge bridges, $D_4/D_2$/axis-swap covariance, directional/nonlocal fits, QR residuals, shell/cross-block diagnostics and approximate alignment bounds. Stage D/E are not executed successors. | [Geometry](libraries.md#geometry-and-units), [spectral/frame errors](libraries.md#spectral-and-frame-errors) |

`research-monograph/campaigns/piab1d/` is identified by the owner index as operational campaign-run material, not a 26th self-contained calculation family. Nested artifacts and substudies remain inside their owning rows rather than becoming invented independent results.

## Shared numerical error obligations

- [ ] Identify exact inputs, reference object and units before composing analytical discretization, finite-domain/subspace, interpolation/truncation, solver and representation/evaluation/reduction error.
- [ ] Bind actual eigensolver order, complex arithmetic, initial accumulator, FFT and BLAS schedules, finite intermediates and exceptional-value policy. A real-number formula is not a NumPy refinement.
- [ ] Prove premises of each certificate from exact or enclosing data; small binary64 cross terms, approximate Hermiticity or approximate isometry do not become exact zero/equality assumptions.
- [ ] Reuse Mathlib, Physlib and PhyslibAlpha through the [native API map](libraries.md), with their real hypotheses. Generic numerical lemmas belong in Mathlib-shaped semantic staging; physical realizations retain the appropriate Physlib/core-or-Alpha carrier.
- [ ] Promote each completed slice only with exact source/API correspondence, a real consumer, accurate declaration kinds/IDs, companions and bounded audits. No dependency adoption or runtime certificate is inferred from this worklist.

**Started:** five private Lean lemmas for the box's exact dispersion formula, relative error, cosine-carrier bridge and Physlib well-parameter scaling. They are a draft numerical-analysis result, not production integration, continuum-operator completeness, binary64/eigensolver verification or acceptance of a retained calculation.
