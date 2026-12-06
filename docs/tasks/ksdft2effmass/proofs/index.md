# Things to prove from the monograph

Concrete mathematical statements extracted from the KSD TeX, not a list of organizational topics. Sources below are relative to `docs/publications/research-monograph/` in `ksdft2effmass`. The [program map](../index.md) routes the work; the [existing-support inventory](../inventory.md) identifies mathematics to reuse.

**Source:** branch `work/monograph-current-library-capabilities`, HEAD `4835e7bf9161729cc8f0537bcc13db083896a6ae`, read-only checkout with 112 status entries. Of 47 monograph TeX files, 46 match that commit. `chapters/composite-band-gauge-alignment.tex` is a working-tree source, SHA-256 `42b8c62f9a329f505dcdc475cde76b356760b7e9da86ca923fc7919297637992`; its statements must not be attributed to the committed bytes.

An unchecked item means the source-specific proof or binding has not been discharged by this extraction, **not** that no reusable Lean theorem exists. Check the [declaration manifest](../../../theorem-manifest.md) before implementing. In particular, the monograph's older `PRF-05` backend-status table is not the status of this Formal repository. Definitions, numerical observations and physical assumptions are not promoted to theorems here.

## 1. Lattice geometry and coordinates

Source: `chapters/periodic-geometry.tex:172–625`, especially `eq:training-induced-metric`, `eq:training-dual-identity`, `eq:training-projector-identities` and `eq:training-adapter-metric-identity`.

- [ ] For a real full-column-rank primitive basis $A$, prove $G=A^{\mathsf T}A$ is positive definite and $\|As\|^2=s^{\mathsf T}Gs$.
- [ ] Prove the rectangular reciprocal basis $B=2\pi AG^{-1}$ satisfies $A^{\mathsf T}B=2\pi I$, lies in the same tangent space, and reduces to $2\pi A^{-\mathsf T}$ in the square case.
- [ ] Prove $A^+=G^{-1}A^{\mathsf T}$ recovers fractional coordinates and $AA^+$ is the orthogonal projector onto the embedded lattice plane.
- [ ] For an orthonormal plane frame $Q$, prove $C=Q^{\mathsf T}A$ has $C^{\mathsf T}C=G$; prove ambient orthogonal rotations preserve this metric and the resulting intrinsic scalar operator.
- [ ] Prove integer shifts of reduced momentum leave Bloch seam phases unchanged; distinguish reciprocal classes from the chosen half-open representatives.

## 2. Bloch fibers and the cosine parent

Sources: `chapters/periodic-geometry.tex:444–529`; `chapters/bloch-periodic-finite-differences.tex:396–478`; `chapters/isolated-band-fourier-reduction.tex:57–242`.

- [ ] Prove multiplication by $e^{ikx}$ identifies the periodic and quasiperiodic fiber realizations, including the corresponding operator domains and boundary traces.
- [ ] Derive the conjugated kinetic operator $\hbar^2(-i\partial_x+k)^2/(2m)$ on the periodic realization, rather than treating $k$ as an added potential.
- [ ] Derive the cosine-parent plane-wave matrix: diagonal kinetic entries $\hbar^2(k+nG)^2/(2m)$ and potential couplings $V_0/2$ only between adjacent reciprocal indices.
- [ ] Prove the dimensionless scaling by $E_G=\hbar^2G^2/(2m)$ preserves the stated eigenproblem and physical units.
- [ ] Establish the stated Floquet–Bloch direct-integral equivalence for a selected periodic operator class; the finite fiber matrices alone do not prove it.

## 3. Dirichlet boxes and tensor products

Sources: `chapters/quantum-states-and-operators.tex:465–648`; `chapters/particle-in-a-box-higher-dimensions.tex:253–473`; `appendices/D-particle-in-a-box-residuals.tex:158–371`.

- [ ] Bind the sine eigenfunctions and eigenvalues to the actual Dirichlet realization $H^2(a,b)\cap H_0^1(a,b)$; establish the completeness required by its spectral expansion.
- [ ] Bind the finite sine vectors to the declared $N$-interior-point matrix and prove their normalization, orthogonality, completeness and eigenvalues $4h^{-2}\sin^2[n\pi/(2(N+1))]$. Reuse existing finite-mode identities.
- [ ] Prove the sample-normalization identity $v_n(j)=\sqrt h\,\psi_n(x_j)$ and fixed-mode eigenvalue convergence as $N\to\infty$; do not strengthen this to uniform accuracy of all resolvable modes.
- [ ] Prove the 2D/3D Kronecker-sum eigenvectors are tensor products and their energies are sums of the 1D energies, with the declared vectorization order.
- [ ] Establish the box residual distinctions: consistently compressed zero potential, discarded-sector residual, and boundary-realization difference are different operators; reproduce the stated non-identifiability construction using the existing finite algebra.

## 4. Metric finite differences and Bloch seams

Source: `chapters/bloch-periodic-finite-differences.tex:71–394,580–626`, especially `eq:training-metric-laplacian`, `eq:training-seam-product`, `eq:training-fd-hermiticity` and the pure/mixed difference symbols.

- [ ] Derive $\nabla_{\parallel}f=AG^{-1}\nabla_s\widetilde f$ and $\Delta f=\sum_{ij}g^{ij}\partial_i\partial_j\widetilde f$ for a constant full-rank basis, including the factor two on mixed terms.
- [ ] Prove the endpoint-excluded tensor-grid indexing is bijective and componentwise Euclidean division records both wrapped indices and signed seam crossings.
- [ ] Prove a corner crossing multiple seams receives the product of all corresponding phases, including negative crossings and integer-twist invariance.
- [ ] Prove the assembled pure/mixed stencil is Hermitian by pairing reverse connections with conjugate phases; include coincident wrapped targets in the admitted small-grid cases.
- [ ] Derive the pure symbol $-4h_i^{-2}\sin^2(\theta_i/2)$ and mixed symbol $-(h_i h_j)^{-1}\sin\theta_i\sin\theta_j$, then prove the full metric Laplacian is nonpositive under the stated metric hypotheses.
- [ ] Prove the claimed second-order pure/mixed consistency estimates under explicit derivative bounds, and propagate them through the metric and physical kinetic prefactor.
- [ ] Prove exact unitary conjugacy between uniform-link and seam-localized twist representations, with the same sign convention, parent and ordering in both routes.

## 5. Projection and discarded sectors

Source: `chapters/projection-and-retained-spaces.tex:41–404`; `appendices/C-operator-spaces-compression-alignment.tex:61–221`.

- [ ] Bind $P=VV^\dagger$, compression and additive splitting to the selected retained-space inclusion and, for unbounded parents, its actual domain. Reuse the existing frame/compression algebra.
- [ ] For an invariant spectral projector, prove $H-PHP=QHQ$, vanishing cross blocks, and the finite discarded-energy Frobenius identity. Track the added $cQ$ term when the energy zero is shifted by $c$.
- [ ] Bind the two-band example $H(k)^2=d(k)^2I$, $P_-=(I-H/d)/2$ and $H_-=(H-dI)/2$ to the existing projection/nonlocality construction; establish that the stated nonzero-coupling example has no finite Fourier support.
- [ ] Prove the required regularity of a retained spectral-projector family from the actual parent/gap hypotheses; finite sampled eigenvalues do not supply a global gap or a smooth frame.

## 6. Oscillator comparison maps

Source: `appendices/E-harmonic-oscillator-comparison.tex:173–402`.

- [ ] Bind symmetric Gram orthonormalization $J=S(S^\dagger S)^{-1/2}$ and $J^\dagger J=I$ to the sampled oscillator vectors, including the positive-definiteness hypothesis and the selected quadrature metric. Reuse the existing exact construction.
- [ ] Prove the source-specific pullback/error decomposition in common ladder coordinates, including diagonal versus off-diagonal Frobenius power and the intertwining-residual identity when $J$ is isometric.
- [ ] Establish quantitative box-tail, sampling/Gram and finite-difference errors for the declared retained states; separate the limits in box size, grid spacing and retained rank instead of formalizing a plotted trend.

## 7. Centered Fourier reduction and direct fitting

Source: `chapters/isolated-band-fourier-reduction.tex:278–565`, especially `eq:training-isolated-fourier-orthogonality`, `eq:training-isolated-hopping-hermiticity`, `eq:training-isolated-parseval` and `eq:training-isolated-fit-fourier-solution`.

- [ ] Prove the actual positive even-$N$ centered mesh and representatives realize the existing finite-character inventory, with the declared origin phase, positive reconstruction phase and normalization.
- [ ] Bind the forward/inverse transforms and modular conjugate pairing to that inventory, including the self-opposite negative Nyquist representative. Modular pairing is not by itself literal integer pairing for an off-grid real interpolant.
- [ ] Instantiate the existing finite Parseval and least-squares optimality/uniqueness results to prove direct equal-weight fitting equals complete-transform truncation under precisely the source's hypotheses.
- [ ] Prove $A^\dagger A=NI$ gives full column rank and condition number one for the matched exact design; distinguish rank-deficient designs with non-identifiable coefficients.
- [ ] Prove the staggered withheld mesh is disjoint from the training mesh using the stated divisibility argument; do not infer that rounded runtime coordinates are distinct without representation bounds.
- [ ] Exhibit or bound route disagreement when weights, fitting domain, support or constraints change. Separate this changed-objective effect from numerical solution error.

## 8. Curvature, physical mass and derivative error

Sources: `chapters/isolated-band-fourier-reduction.tex:567–632`, `eq:training-isolated-reduced-curvature` and `eq:training-isolated-physical-curvature`; `appendices/H-two-dimensional-wannier-reduction.tex:347–370`; `appendices/K-envelope-theory-luttinger-kohn-burt-ermoneit.tex:171–312`.

- [x] Bind the source's paired ordered integer/scalar coefficient parameters to the adopted Alpha carrier, preserving literal labels and the actual range predicate. `BG-KSD-SCALAR-LEM-002`–`004` prove coefficient/filter/curvature correspondence; `LEM-007`–`009` specialize the inspected M1 64-label/range-one inventory. Actual coefficient bytes/parser/execution binding remains open, as does exact Hermitian reality of rounded data.
- [ ] Complete multidimensional Hessian coordinates and inverse-mass interpretation. The supplied one-dimensional symbol's conversion $E''_{kk}=G^{-2}E''_{\kappa\kappa}$ is proved, and the existing chain yields $2ta^2$ (`CM-TB-DISP-THM-001`); physical scale, band-edge and conditioning assumptions remain separate.
- [x] Derive the same-coefficient finite nested-support bound $(2\pi)^2\sum_{R\in F\setminus S}R^2|t_R|$ (`CM-BLOCH-SCALAR-THM-002`), including the actual source range mask and real-projected diagnostic (`BG-KSD-SCALAR-THM-001`, `LEM-006`). These are local corollaries of the source derivative formula, not quoted monograph tail theorems; the existing scalar dossier contains their complete proofs.
- [ ] Prove a coefficient-perturbation counterpart and any genuinely infinite/continuum-tail result with its own summability and differentiability hypotheses. The finite comparison-model theorem does not bound missing coefficients outside that model.
- [ ] Prove zero mixed curvature and the stated equal-diagonal consequences for the separable/isotropic parent, under the actual axis and extremum assumptions.
- [ ] Establish a quadratic-band remainder bound with sufficient regularity, and a mass-inversion error bound away from zero/singular curvature; neither follows from finite-mesh energy agreement or a bare $C^2$ assumption.

## 9. Procrustes alignment, rank and transport

Source: working-tree `chapters/composite-band-gauge-alignment.tex:246–604`, especially the pointwise/global solutions, rank-deficient family and positive-overlap identities.

- [ ] Bind the source's right-action Procrustes objective and its minimum $2M-2\sum\sigma_m$ to existing supplied-polar-witness minimality and frame/projector results; retain the exact overlap orientation.
- [ ] Establish the stated complete optimizer family $L\operatorname{diag}(I_r,W)V^\dagger$ at rank $r<M$ and uniqueness exactly at full rank; distinguish exact uniqueness from numerical rank thresholds.
- [ ] Prove the global aggregate-overlap minimizer and its uniqueness criterion, including the possibility that individually nonsingular overlaps cancel into a singular aggregate.
- [ ] Bind neighborwise polar transport to the existing exact transport structures; prove quantitative perturbation stability under a strictly positive lower singular-value bound.
- [ ] Prove closure-holonomy distribution produces the declared sewn periodic frame, with explicit matrix-root/phase branches; do not assume identity sewing or infer continuum topology from one loop.

## 10. Matrix hoppings, gauge locality and spectral bounds

Sources: working-tree `chapters/composite-band-gauge-alignment.tex:156–245,365–407,605–689`; `chapters/finite-dimensional-foundations.tex:174–216`; `appendices/H-two-dimensional-wannier-reduction.tex:492–624`.

- [ ] Bind matrix Fourier inversion, modular adjoint pairing, and normalized omitted-block/RMS Parseval identities to the arbitrary-rank/dimension theorems already implemented.
- [ ] Prove the selected momentum-dependent rotation preserves projectors and complete pointwise spectra while changing truncated hopping content; reuse existing exact separation witnesses where they match.
- [ ] Establish quantitative gauge-convolution/tail bounds beyond the existing finite-support results, with explicit summability and support conventions.
- [ ] Bind the source's maximum spectral error and rank-normalized RMS errors to the separate existing Weyl and Hoffman–Wielandt transfers; do not use the RMS normalization as a maximum-eigenvalue bound.
- [ ] Prove complete point-group shell retention preserves the declared symmetry; distinguish geometric shell definitions and gauge transformations that mix cells.

## 11. Two-dimensional factorization, symmetry and topology

Source: `appendices/H-two-dimensional-wannier-reduction.tex:142–449,492–624`.

- [ ] Prove the separable parent, finite matrices, eigenpairs and declared Fourier transform factor into their one-dimensional components under the fixed vectorization convention.
- [ ] Prove the appropriate real-potential time-reversal and square/rectangular point-group spectral/projector covariance, including degenerate-cluster handling rather than arbitrary eigenvector matching.
- [ ] Extend the existing loop/Bargmann identities to the declared plaquette/Wilson conventions with nonzero-overlap and orientation hypotheses; qualify any discrete Chern-integrality and branch-unwrapping claims separately.
- [ ] Establish the claimed topological obstruction to a global periodic localized Wannier frame for a precisely specified gapped bundle class. The schematic Chern formula and numerical diagnostic are not an adequate theorem statement by themselves.

## 12. Aligned impurity extraction and locality

Sources: `chapters/impurity-operator-extraction.tex:221–803`; `appendices/I-impurity-effective-mass-models.tex:178–216,849–899`; `appendices/J-two-dimensional-defect-extraction.tex:56–189`.

- [ ] Bind the two signed common-space impurity differences and their unitary equivalence/covariance to the actual identification map; reuse the existing pullback/subtraction proofs.
- [ ] Derive the change in the extracted operator under an energy-reference error, separating the isometric/projected and genuinely unitary cases instead of replacing every identity by the ambient $I$.
- [ ] Prove the locality block partition and bounds retain interior, exterior and both cross-coupling blocks; an exterior-only residual does not control the whole discrepancy.
- [ ] Prove the minimum-image distance/shell and $D_4/D_2$/axis-swap covariance claims for the selected periodic 2D geometry and defect family.
- [ ] Prove the weighted-coordinate reconciliation uses the actual inverse/dual and induced metric; a nonunitary weighted transform does not admit the ordinary-adjoint unitary comparison formula.
- [ ] Reproduce the exact kinetic/potential non-identifiability: adding Hermitian $K$ to one component and subtracting it from the other preserves the total while changing the decomposition.

## 13. Reduction routes and finite-rank impurity roots

Sources: `chapters/mathematics-of-reduction.tex:167–209`; `appendices/I-impurity-effective-mass-models.tex:849–1020`.

- [ ] Bind folding and common linear pullback to the source's independent extraction routes; prove exact commutativity only for the same parent, coordinates, support and maps. Reuse existing route algebra.
- [ ] Prove the gauge-invariance of a conformant path residual separately from whether the two paths commute; provide the selected unequal-map/nonlinear-fit defect bound or counterexample.
- [ ] Starting from the existing rank-one determinant/resolvent algebra, derive the source's folded secular function $G_N(E)$ and its equivalence to the finite defect eigenproblem.
- [ ] Prove positivity, strict monotonicity and endpoint limits of the below-edge Green function, then root existence/uniqueness for attractive coupling under the required nonzero coupling to the lowest host eigenspace. Do not infer that hypothesis from the plotted controls.
- [ ] Prove the zero/repulsive no-below-edge cases by spectral order, and justify a root bracket/error enclosure independently of a floating-point root finder.
- [ ] Prove the fixed-profile scaling $E_a(q)=E_0+[E_{\mathrm{lat}}(aq)-E_0]/a^2$ preserves band-edge curvature, and quantify the small-$a$ dispersion remainder under stated regularity. A finite refinement sweep is not the limit theorem.

## 14. Excluded-space reduction

Sources: `chapters/projection-and-retained-spaces.tex:279–326`; `chapters/mathematics-of-reduction.tex:9–43` (`PRF-20.02`).

- [ ] Prove Schur/Feshbach elimination reconstructs the excluded component and the retained eigenproblem when $E-H_{QQ}$ is invertible, with appropriate domains in the unbounded setting.
- [ ] Prove the correction estimate $\|H_{PQ}(E-H_{QQ})^{-1}H_{QP}\|\leq\|H_{PQ}\|\|H_{QP}\|/\Delta_Q$ from an actual self-adjoint resolvent-distance bound; specialize to $\|H_{PQ}\|^2/\Delta_Q$ only with the adjoint relation.
- [ ] Derive selected eliminated-sector and eigenvector/subspace residual bounds needed by the reduced impurity problem. Real off-spectrum elimination is not a resonance/width theorem.

## 15. Admissible sets, fitting and incompatibility

Sources: `chapters/admissible-sets-and-certificates.tex:172–541`; `chapters/structured-learning.tex:126–204`; `chapters/mathematics-of-reduction.tex:118–165` (`PRF-30.03`, `PRF-40.01`, `PRF-40.03`, `PRF-40.04`).

- [ ] Bind finite-alignment admissibility to the union over all allowed alignments, and common-witness acceptance to simultaneous spectral/operator inequalities for the same candidate; reuse existing decision semantics.
- [ ] Bind the expanded quadratic loss to its completed-square form and empty/singleton/ellipse classification under $Q\succ0$; handle semidefinite flat directions and parameter clipping separately.
- [ ] Prove the ellipse directional extrema and global directional-separation certificate with the declared metric and every alignment branch; distinguish an exact clipped extreme from a conservative outer bound.
- [ ] Prove nonempty compact admissible sets attain their distance and disjoint compact sets have positive separation; empty sets and merely failed searches are separate cases.
- [ ] Prove existence of a fitted minimizer from the stated nonempty compact parameter domain and continuous loss; uniqueness, conditioning and physical identifiability require additional hypotheses.
- [ ] Prove genuine model-class inclusions imply monotone best-error infima, with a nonzero normalization denominator and explicit common-space embeddings. Class names and training-error trends do not prove nesting or attained optima.

## 16. Crossover and operator-to-observable control

Sources: `chapters/mathematics-of-reduction.tex:45–116` (`PRF-30.01`, `PRF-30.02`); `chapters/continuum-effective-mass.tex:9–47`; `appendices/I-impurity-effective-mass-models.tex:306–390`.

- [ ] For nested exterior orthogonal projections, prove $\eta(R)=\|P_{>R}DP_{>R}\|$ is nonincreasing for a bounded common-space discrepancy $D$.
- [ ] Separate existence of an admissible radius, infimum, attainment, and the smallest persistently passing tested radius. No finite crossover follows without the declared locality/tolerance hypotheses, and cross-coupling residuals need their own criterion.
- [ ] Derive spectral and gapped invariant-subspace error bounds from the actual operator discrepancy and identification map; reuse finite spectral transfers and state extra hypotheses for infinite-dimensional observables.
- [ ] Establish a selected lattice-to-continuum or band-edge approximation with an explicit state-space embedding, stability, scaling and error bound. Keep grid, volume, lattice scale and physical profile changes as different limits.

## 17. Luttinger–Kohn and Burt envelope equations

Source: `appendices/K-envelope-theory-luttinger-kohn-burt-ermoneit.tex:55–717`. These targets come from the monograph's source exposition; they do not certify the original papers' equations or assumptions.

- [ ] Prove the adapted-basis expansion is orthonormal, complete and invertible under the actual Bloch-basis/normalization hypotheses.
- [ ] Bound the discarded nonzero reciprocal transfers in the gentle-potential approximation; do not import a universal $(a/a_i)^2$ error from the source's scale estimate.
- [ ] Prove a controlled canonical-transformation expansion and the resulting quadratic simple-band operator, including an actual remainder and the domain conditions needed beyond finite matrices.
- [ ] Derive the off-center/multivalley and degenerate coupled-envelope equations in a fixed band-edge basis; identify the correction that determines valley combinations/splittings and the SOC-gap condition for any single-band reduction.
- [ ] Prove Burt's full band-limited envelope transform is unitary/invertible and its restricted-delta kernel is a projector; prove the complete transformed equation is spectrally equivalent to the same parent before reduction.
- [ ] Quantify the globally-slow/nonlocal-to-local approximation and remote-band elimination instead of replacing a projected kernel by a Dirac delta without an error estimate.
- [ ] Derive position-dependent mass/derivative ordering and whole-matrix adjoint pairing from the elimination; establish the stated interface flux/current conditions on the corresponding operator domain.
- [ ] Prove the retained-state/observable comparison includes remote-envelope and zone-edge terms; small dominant-envelope norm error alone is not an error bound for an unbounded observable.

## 18. Valley-sector projectors and energy-reference invariance

Source: `appendices/K-envelope-theory-luttinger-kohn-burt-ermoneit.tex:718–991`, especially `eq:ermoneit-sector-projector`, `eq:ermoneit-project-multiply-project`, the two reference-shift identities and `eq:ermoneit-valley-splitting-matrix`.

- [ ] Prove disjoint complete valley sectors give orthogonal projectors, unique complete envelope decomposition and the stated normalization; record separately what is lost by dropping bands or sectors.
- [ ] Derive the project–multiply–project potential kernel and its slowly varying phase transform, with the integral/interchange and domain hypotheses actually required.
- [ ] Prove $U\mapsto U+U_0$ adds only the diagonal sector identity to the exact kernel and leaves intervalley coupling invariant; derive the spurious off-diagonal shift introduced by the unrestricted local replacement.
- [ ] Prove the two-valley matrix has splitting $2|\Delta|$ and the nonlocal double-integral matrix element equals the displayed single-integral form when envelopes remain sector projected.
- [ ] Prove the filtered-local construction restores sector support and energy-reference invariance when its projected state is nonzero; provide a separate approximation bound before identifying it with the exact nonlocal theory.

## Existing mathematics to reuse, not restart

The [inventory](../inventory.md) already records frame/projector/compression and pullback covariance, finite Fourier/Parseval/least-squares, support/shell and gauge-separation examples, supplied-polar Procrustes/transport identities, separate maximum/RMS spectral transfers, finite box/oscillator algebra, folding/spin, rank-one resolvent algebra and finite loop/Bargmann identities. Many elementary statements above therefore need an exact TeX-to-API binding rather than another generic proof. This list does not change their manifest status or assert that every source-specific hypothesis is already satisfied.

## Statements still needing a precise target

The TeX's physical anchored-frame existence/adequacy claim (`PRF-10.01`), global localization/topology claim, full first-principles-to-continuum error and scientific interpretation of a donor/acceptor crossover do not yet supply complete application hypotheses and propositions here. Resolve those source/model gaps before selecting a theorem. Numerical observations, a converged solver, a plotted mass or a learned residual cannot be substituted for the missing statement.

No Lean declaration, owner runtime, dependency, calculation, canonical reference or publication status is changed by this extraction. Magnetic-field extensions explicitly marked outside the initial scope in Appendix K are not silently added to the active list.
