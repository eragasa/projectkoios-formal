# Kohn–Sham 1965: local equations and their checked operator realization

Primary source: W. Kohn and L. J. Sham, *Self-Consistent Equations Including Exchange and
Correlation Effects*, Physical Review **140**, A1133–A1138 (1965),
[DOI: 10.1103/PhysRev.140.A1133](https://doi.org/10.1103/PhysRev.140.A1133).
Source identity and the page-image inspection are recorded in `AUD-SRC-030` and `AUD-SRC-032` in
[`source-literature.md`](../audit/source-literature.md).

**Status: partial formalization, not completion of the paper.** This tranche makes Section II.A's
local potential and one-particle equations concrete, proves their listed calculus/operator/matrix
consequences, and states the remaining analytic conditions explicitly. Definitions of equations
and predicates are not existence or variational-equivalence theorems.

## Architectural role

The [scientific layer cake and worked KS map](../architecture/scientific-layers.md#kohnsham-worked-example) separate the reusable `DensityFunctionalTheory/KohnSham/` model family from the particular 1965 paper, exact finite representations, analytical approximation results and numerical execution. The prospective [`ProjectKoios/Papers/KohnSham1965/` role](../../ProjectKoios/Papers/README.md#examples-and-existing-paths) is work-specific attribution and actual source instantiation, not a relocation performed by this document. Current paths, namespaces, IDs, proof status and the remaining obligations below are unchanged; finite-basis, spinor, later variational or SCF results do not automatically become claims printed in 1965.

Current [`LocalDensity` source documentation](../architecture/lean/ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md) mirrors the actual Lean file. The separate [local-XC declaration/import draft](../tasks/dft/kohn-sham/local-xc/index.md) is deferred future DFT work, not the current operator-reduction pilot. It records six existing declarations and their exact assumptions around source (2.3)/(2.7); it changes no theorem status or source path and does not complete the full constrained-Euler argument.

## 1. Scientific model and working units

The paper replaces the interacting electronic problem by noninteracting scalar orbitals coupled
through their electron density. The local approximation supplies a real function
\(\epsilon_{\mathrm{xc}}(n)\), the uniform-gas XC energy per electron. Its choice and physical
accuracy are not proved by this formalization. In particular, this choice is **not** identified
with the exact remainder \(F-T_s-E_H\) in `FunctionalDecomposition.lean`.

Positions are in Bohr radii, potentials and eigenvalues in Hartrees, and the electron kinetic
coefficient is \(-1/2\). The mathematical position carrier is Physlib `Space 3`. Continuum
wavefunctions and densities reuse its complex \(L^2\) and the existing real \(L^1\) classes;
pointwise statements about these classes are almost-everywhere statements. No calibrated
Hartree/Bohr constant catalog, SI-value conversion, or rounded physical constant is introduced.

## 2. Source equations and concrete mathematical objects

### Local energy and chemical potential — source (2.3), (2.7)

The paper's local approximation and chemical potential are
\[
 E_{\mathrm{xc}}^{\mathrm{LDA}}[n]
   =\int n(\mathbf r)\epsilon_{\mathrm{xc}}(n(\mathbf r))\,\mathrm d\mathbf r,
 \qquad
 \mu_{\mathrm{xc}}(n)=\frac{\mathrm d}{\mathrm dn}
       [n\epsilon_{\mathrm{xc}}(n)].
\]
The product rule proves
\(\mu_{\mathrm{xc}}(n)=\epsilon_{\mathrm{xc}}(n)+n\epsilon'_{\mathrm{xc}}(n)\)
when the supplied real function is differentiable at that density. Its real extension and any
regularity at vacuum density zero are not inferred from a uniform-gas interpretation. For the path
\(n_t=n+t\eta\), the checked dominated parametric-integral theorem gives
\[
 \left.\frac{\mathrm d}{\mathrm dt}E_{\mathrm{xc}}^{\mathrm{LDA}}[n_t]\right|_{t=0}
   =\int \mu_{\mathrm{xc}}(n(\mathbf r))\eta(\mathbf r)\,\mathrm d\mathbf r.
\]
The theorem states the neighborhood, a.e. differentiability, path measurability, initial
integrability, and integrable derivative domination hypotheses explicitly. It is not general
Fréchet differentiability on \(L^1\).

The paper's particle-number variation constraint, source (2.4), is
\[
 \int \delta n(\mathbf r)\,\mathrm d\mathbf r=0.
\]
An integrable zero-integral direction \(\eta\) preserves the particle-number integral along the
linear path. This does not ensure nonnegative density along the path.

### Electrostatic and effective potentials — source (2.6), (2.8)

The source's definitions become
\[
 v_H[n](\mathbf r)=\int\frac{n(\mathbf r')}{\|\mathbf r-\mathbf r'\|}
                              \,\mathrm d\mathbf r',\qquad
 \varphi[n]=v+v_H[n],\qquad
 v_{\mathrm{eff}}[n]=v+v_H[n]+\mu_{\mathrm{xc}}(n).
\]
These are actual functions, not uninterpreted potential inputs. The external field and local
uniform-gas function remain supplied. Real integrals are totalized in Lean, so their definition
alone does not prove Coulomb finiteness or the physical admissibility of a density. The kernel's
chosen value at coincidence is zero under the real-inverse convention; this is not a physical
pointwise value assigned to the singularity.

A.e.-equal input profiles produce equal Hartree potentials, a.e.-equal effective potentials,
and **equal partial operators**. Thus using the representative carried by an \(L^1\) class does
not introduce a representative-dependent Hamiltonian.

### One-particle equation and selected closure — source (2.8)

The atomic-unit differential expression is
\[
 \left[-\tfrac12\Delta+v_{\mathrm{eff}}[n]\right]\psi_i
       =\varepsilon_i\psi_i.
\]
The concrete core operator reuses Physlib momentum square and maximal multiplication:
\[
 H_0[n]=\frac{1}{2\hbar_{\mathrm{native}}^2}\,\mathbf p^2
                 +M_{v_{\mathrm{eff}}[n]},\qquad
 \operatorname{Dom}H_0[n]
      =\mathcal S\cap\operatorname{Dom}M_{v_{\mathrm{eff}}[n]}.
\]
The native factor in \(\mathbf p_i=-i\hbar_{\mathrm{native}}\partial_i\) cancels exactly;
`Constants.ℏ` is never changed to one. The checked actual core action is
\(H_0[n]f=-\Delta f/2+v_{\mathrm{eff}}[n]f\) a.e. for each Schwartz function in that
intersection domain. The proof specializes the existing general scalar-coefficient action
identity; its auxiliary scalar mass parameter is not a physical electron-mass assignment.

A real a.e.-measurable effective potential gives **symmetry**, not automatic dense definition or
essential self-adjointness. If essential self-adjointness is supplied as an explicit theorem
hypothesis, Physlib `QuantumSystem.mkESA` packages exactly \(\overline{H_0[n]}\). No alternative
extension, new operator carrier, or separate quantum-system framework is introduced. This
tranche does not discharge that analytic hypothesis for a general density or nuclear potential.

### Density coupling — source (2.9)

The paper's density reconstruction, source (2.9), is
\[
 n(\mathbf r)=\sum_{i=1}^N|\psi_i(\mathbf r)|^2.
\]
`IsLdaKohnShamSolution` couples the existing representative-safe occupied density to
eigen-equations for the selected closure. The formalization uses an explicit supplied scalar
orbital index, not a derived spin-occupation convention. It requires
supplied normalized orthogonal orbitals, closure-domain membership, and the explicit ESA proof.
The density integral is then proved equal to \(N\). No hidden factor of two is added. This
predicate does not establish a solution, select the lowest occupied levels, or imply minimum
energy or convergence of a self-consistency iteration.

### Total energy — source (2.10)

Writing \(E_H[n]=\tfrac12\int n v_H[n]\), the displayed source formula is
\[
 E=\sum_i\varepsilon_i-E_H[n]
       +\int n\,[\epsilon_{\mathrm{xc}}(n)-\mu_{\mathrm{xc}}(n)]\,\mathrm d\mathbf r.
\]
`ldaTotalEnergy_eq_eigenvalueSum` proves the exact double-counting algebra **conditional on**
\[
 \sum_i\varepsilon_i
     =T_s+\int vn+2E_H+\int n\mu_{\mathrm{xc}}(n).
\]
That spectral band-sum identity is an explicit input, not a theorem here deduced from the
solution predicate. The subtraction requires the two local integrands to be integrable. The
algebra does not establish finiteness of the external or Coulomb energies, construction of the
physical \(T_s\), or applicability of the local approximation.

## 3. Derived finite representation — not a source discretization claim

For supplied trial vectors \(b_j\in\operatorname{Dom}H_0[n]\), define
\[
 Jc=\sum_j c_jb_j,\qquad S_{ij}=\langle b_i,b_j\rangle,\qquad
 A_{ij}=\langle b_i,H_0[n]b_j\rangle.
\]
Coefficients use Mathlib `EuclideanSpace ℂ ι`. Reconstruction remains in the domain. The overlap
is Hermitian; the Hamiltonian matrix is Hermitian under the potential-measurability hypothesis.
The checked equivalence is exactly
\[
 Ac=\varepsilon Sc
 \quad\Longleftrightarrow\quad
 \langle b_i,(H_0[n]-\varepsilon)Jc\rangle=0\quad\text{for every }i.
\]
A true reconstructed eigenvector satisfies this equation. The lemma named
`finiteKohnSham_matrixEquation_of_eigenpair` only needs the strong operator equation; it does not
prove nonzero reconstruction. Zero coefficients or a dependent trial family can give a zero state,
so claiming an actual eigenvector requires a separate nonzero condition. The converse is only a
weak residual condition. Independence, invertibility of \(S\), invariant span, basis completeness, omitted-space
coupling bounds, continuum spectral approximation, and solver correctness are not inferred.
These matrices use the **core** operator on core-admissible trial functions; no unrestricted
closure-domain compression or core/closure spectral approximation theorem is asserted.

## 4. Lean ownership and result map

All names below lie in `ProjectKoios.DensityFunctionalTheory.KohnSham`.

| Module | Declaration families | Checked or implemented surface |
|---|---|---|
| [`LocalDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean) | `DFT-KS-LDA-DEF-001`–`010`, `LEM-001`–`008` | explicit source expressions, ordinary/local directional derivatives, particle-preserving paths, a.e. congruence, conditional energy identity |
| [`AtomicOperator.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/AtomicOperator.lean) | `DFT-KS-OPERATOR-DEF-001`–`004`, `LEM-001`–`009` | actual partial operator, domains, symmetry, atomic differential action, conditional selected closure, supplied solution predicate and particle count |
| [`FiniteOperator.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteOperator.lean) | `DFT-KS-MATRIX-DEF-001`–`003`, `LEM-001`–`006` | actual core Hamiltonian/overlap matrices and exact weak equation bridge |

Mathlib's pinned `Analysis/Calculus/ParametricIntegral.lean`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, supplies the checked differentiation-under-integral
input. Physlib supplies momentum and maximal multiplication operators, Schwartz embeddings,
partial-operator symmetry, and `QuantumSystem.mkESA`. Existing local Schrödinger and continuum
density bridges are reused. No dependency source or pin is changed.

## 5. Remaining paper obligations

| Source location | Remaining boundary |
|---|---|
| (2.1)–(2.2) | prior exact remainder algebra exists; a concrete interacting/noninteracting constrained-search identification is not supplied |
| (2.4)–(2.5) | mass-preserving directions and the local XC first variation are checked; Coulomb and physical \(T_s\) first variations, admissible density spaces, and the full constrained Euler equation are not derived |
| (2.8)–(2.9) | general-density ESA, a concrete nuclear-potential realization, solution existence, lowest-level filling, variational equivalence, and SCF convergence remain open |
| (2.10) | derivation of the band-sum identity from analytic orbital hypotheses remains open |
| (2.11) onward in Section II | gradient expansions, limiting accuracy claims, exchange comparisons, and Section II.B's nonlocal construction are not formalized by this tranche |
| Sections III–IV and appendices | finite-temperature/spin source-specific equations and the appendices' approximation-error arguments are not newly formalized; existing reusable spin algebra does not establish them |

## 6. Reference targets for the next variational milestone

These are **planned proof targets**, not additional proved declarations. The inspected editions,
PDF identities, candidate-asset locations, and adaptation limits are recorded in
[`AUD-SRC-033`](../audit/source-literature.md#aud-src-033). Kohn–Sham (1965) remains the primary
paper being formalized; the two later papers supply mathematical detail, not replacement claims.

| Next proof obligation | Exact source target | What must be established locally |
|---|---|---|
| Hartree first variation | Kohn–Sham II.A (2.1), p. A1133, and (2.5)–(2.6), p. A1134; Anantharaman–Cancès (2009), §2.2, unnumbered Coulomb energy immediately before (15), p. 2430, and §4.1 Lemma 2, (42) and its proof, pp. 2435–2436; Cancès–Chakir–Maday (2012), isolated-space Coulomb form (1.3), p. 342 | symmetry, bilinearity, and differentiation of the Coulomb quadratic form under genuine product-integrability hypotheses; admissible-density finiteness bounds are a further proof obligation, not inferred from `L¹` alone |
| Actual orbital kinetic energy and admissible family | Kohn–Sham (2.2), (2.8)–(2.9); Anantharaman–Cancès §2.2, (13)–(17), pp. 2429–2430; Cancès–Chakir–Maday (1.4)–(1.5), p. 343 | construct the kinetic quadratic form on an orthonormal Sobolev orbital family; do not identify a supplied scalar kinetic value, Slater-restricted constrained search, and ensemble kinetic functional without a checked bridge |
| Constrained stationarity and canonical orbitals | Kohn–Sham (2.4)–(2.9), p. A1134; Cancès–Chakir–Maday §4, (4.9)–(4.11), p. 363, and (4.16)–(4.17), p. 364 | first derive weak Euler equations with a multiplier matrix; prove its Hermitian property and density/energy invariance, then diagonalize it; strong operator-domain equations require their own realization/regularity bridge |
| Band-sum and double-counting identity | Kohn–Sham (2.8)–(2.10), p. A1134 | test the actual eigen/weak equations against normalized orbitals, justify the kinetic/potential pairings and finite sums, and derive the band balance currently supplied to `ldaTotalEnergy_eq_eigenvalueSum` |

The first **local derivation target**, using \(D\) for the isolated Coulomb bilinear form of
Cancès–Chakir–Maday (1.3), is
\[
 E_H[n]=\tfrac12D(n,n),\qquad
 \left.\frac{\mathrm d}{\mathrm dt}E_H[n+t\eta]\right|_{t=0}
       =D(n,\eta)=\int \eta\,v_H[n].
\]
The derivative is a result to prove, not a separately numbered theorem quoted from those papers.

For the multiplier step, Cancès–Chakir–Maday display the source system (4.11)
\[
 H_{\rho^0}^{\mathrm{KS}}\phi_i^0=\sum_j\lambda_{ij}^0\phi_j^0,
\]
with a symmetric real multiplier matrix, followed by invariance (4.16) and diagonal canonical
orbitals (4.17). Their Section 4 uses **real periodic orbitals**, a periodic Coulomb kernel,
pseudopotentials, and paired occupations. Our complex, isolated-space local-potential target is
an adaptation to be proved, not an automatic import of their analytic or convergence theorems.

Important source distinctions:

- The later papers' closed-shell density is \(2\sum_i|\phi_i|^2\); the current scalar family uses
  explicit unit occupations. In particular, the factor four in the energy derivative just before
  (4.11) must not be copied into the unit-occupation convention. Full occupied-frame invariance
  requires equal occupations, not arbitrary unequal fixed weights.
- The cited energy derivative is initially in \((H^{-1}_{\#})^N\), not automatically an \(L^2\)
  Hamiltonian application. Neither \(L^2\) membership nor form-domain membership alone supplies an
  operator-domain witness. Orbital stationarity also does not by itself establish density-level
  differentiability of \(T_s\) in source (2.5).
- Anantharaman–Cancès use the energy density \(g(n)=n\epsilon_{\mathrm{xc}}(n)\), with its
  hypotheses in §3, (25)–(28), pp. 2432–2433. The next proof should not unnecessarily demand
  differentiability of \(\epsilon_{\mathrm{xc}}\) at vacuum when the relevant derivative is \(g'\).
- Anantharaman–Cancès Theorem 1 concerns the extended closed-shell LDA model under its stated
  charge/functional assumptions, not arbitrary KS inputs. Cancès–Chakir–Maday Remark 4.1 explicitly
  separates canonicalization from lowest-level filling. Neither source grants general SCF
  convergence to the present formalization.

The pinned Mathlib implementation targets have been checked by source inspection:
`MeasureTheory.integral_prod` and `MeasureTheory.integral_integral_swap` in
`MeasureTheory/Integral/Prod.lean` retain product-integrability hypotheses;
`HasFDerivAt.inner`/`HasDerivAt.inner` in `Analysis/InnerProductSpace/Calculus.lean` provide
real-parameter inner-product calculus; and `Matrix.IsHermitian.eigenvectorUnitary` and
`Matrix.IsHermitian.conjStarAlgAut_star_eigenvectorUnitary` in `Analysis/Matrix/Spectrum.lean`
provide finite Hermitian diagonalization. These are reuse targets at Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, not a claim that the new variational proofs have
already been implemented.

This map creates no accepted canonical References identity, numerical evidence, publication,
release, or scientific-validation claim. Build and trust evidence belongs in
[`trusted-base-audit.md`](../audit/trusted-base-audit.md), separately from source coverage.
