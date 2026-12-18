# Publication-to-formalization crosswalk

Unless noted otherwise, source locations refer to `ksdft2effmass`, branch `work/paper-3-higher-rank-extension`, commit `99a46cb59d0c6f27ada7d709f194996ef9619d9f`.

- “Paper proof” means publication prose, not a Lean-checked proof.
- Metadata placeholders do not create formal statements.
- Supporting quantum, solid-state, Bloch, trace, and unitary results carry no novelty claim.
- Each row states its own implemented and unresolved boundary.

## Higham 1986 — selected polar-decomposition and Procrustes scope

This section has its own source identity: Nicholas J. Higham, “Computing the Polar Decomposition—with Applications,” *SIAM Journal on Scientific and Statistical Computing* 7(4), 1986, DOI `10.1137/0907079`. Source identity, exact locators and authority limits are recorded in [`AUD-SRC-020`](audit/source-literature.md#aud-src-020--complex-unitary-right-procrustes-inspection), and the bounded work-leaf crosswalk is [`ProjectKoios/Papers/Higham1986/`](../ProjectKoios/Papers/Higham1986/README.md).

| Publication declaration/location | Source status | Lean status |
|---|---|---|
| Theorem 1.1, printed p. 1160 / PDF p. 2 | complex thin rectangular polar existence; unique Hermitian positive-semidefinite factor; full-column-rank positive definiteness and isometric-factor uniqueness; no proof printed beside the theorem | `MATH-MATRIX-POLAR-THM-001` formalizes the proposition in reusable matrix mathematics with an independent spectral/orthonormal-extension proof; `MATH-MATRIX-POLAR-LEM-001`–`004` expose the Gram-square and uniqueness clauses; no numerical SVD, stability or computed-factor claim |
| §2.1 equations (2.1)–(2.3), printed p. 1161 / PDF p. 3 | SVD formulas for the polar factors | the proof of `MATH-MATRIX-POLAR-THM-001` reconstructs the same thin-SVD-shaped data from the spectral decomposition of `Aᴴ * A`; `MATH-INNERPRODUCT-LEM-001` owns the rank-deficient orthonormal completion; relation is proof-shape comparison, not attribution of the independent proof to Higham |
| Lemma 2.1(1), printed p. 1161 / PDF p. 3 | for a square polar decomposition, `H = (Aᴴ A)^(1/2)` | `MATH-MATRIX-POLAR-LEM-005` proves the same canonical continuous-functional-calculus square-root identity for supplied thin rectangular polar data |
| Lemma 2.1(ii), printed p. 1161 / PDF p. 3 | square polar positive-factor eigenvalue and singular-value sets: $\lambda(H)=\sigma(H)=\sigma(A)$ | `MATH-MATRIX-POLAR-LEM-006` formalizes the set equality using native singular values restricted to the first matrix-dimension entries; includes rank-deficient and empty-index cases, without an eigenvalue identity for $A$, ordering or multiplicity claim |
| Lemma 2.1(iii), finite case, printed p. 1161 / PDF p. 3 | $\kappa_2(H)=\kappa_2(A)$ under the source's largest/smallest singular-value formula | `MATH-MATRIX-POLAR-LEM-007` adapts the clause to explicit nonempty and nonsingular square-matrix hypotheses, proving positivity of both smallest singular values as well as equality of the ratios; no singular/empty convention or inverse/operator-norm characterization is claimed |
| Lemma 2.1(iv), printed p. 1161 / PDF p. 3 | square polar factors commute exactly when the input is normal; proof referred to [13], p. 276 | `MATH-MATRIX-POLAR-LEM-008` formalizes the equivalence with native `IsStarNormal` and `Commute`, including singular and empty matrices; local nonnegative-square-root-uniqueness derivation, not a transcription of the uninspected referenced proof |
| Theorem 2.2 equation (2.4), both endpoints, printed pp. 1161–1162 | complex unitary fitting lower and upper bounds from a polar factor of the cross matrix | `MATH-MATRIX-PROCRUSTES-THM-001` proves both squared-Frobenius endpoints in Mathlib-shaped matrix staging by an independent trace argument; `BG-ALIGNMENT-THM-100` constructs the exact square-cross-matrix polar witness, while `BG-ALIGNMENT-THM-044` and `BG-ALIGNMENT-THM-101` adapt the generic endpoints to the audited BandGauge objective; the separate endpoint-value lemma below covers equation (2.5), while real special-orthogonal constraints and loop closure remain separate |
| Theorem 2.2 equation (2.5), printed p. 1162 / PDF p. 4 | exact subtractive/additive Frobenius residual values as sums of fitting-matrix squared singular values and twice the cross-matrix singular values | `MATH-MATRIX-PROCRUSTES-LEM-009` adapts the subtractive sign to the existing `candidate * U - reference` convention; `MATH-MATRIX-SINGULAR-LEM-001`–`003` supply multiplicity-sensitive native matrix/Gram/trace bridges; no rank/nonempty condition, numerical SVD or physical adequacy claim |
| Corollary 2.3, printed p. 1162 / PDF p. 4 | full nearest/farthest-unitary Frobenius chain and exact distances from the sums of $(\sigma_i(A)-1)^2$ and $(\sigma_i(A)+1)^2$ | `MATH-MATRIX-PROCRUSTES-THM-002`, `ProjectKoios.Matrix.frobenius_polar_unitary_extrema`, formalizes the square-complex statement by the identity-candidate specialization of checked equations (2.4)–(2.5), then nonnegative square roots; includes singular/empty indices; no uniqueness, tall-isometry, other-norm, numerical or scientific claim |
| §2.3, Lemma 2.4(i)–(iv), Eqns. (2.6)–(2.11), printed pp. 1162–1163 / PDF pp. 4–5 | Euclidean operator-norm nearest PSD matrix from a Hermitian polar decomposition | `HIGHAM1986-HERMITIAN-LEM-001`–`003` retain the attained minimum, factor-two comparison and positive-factor absolute eigenvalues in a common eigenbasis; `MATH-MATRIX-PSD-THM-001` owns generic positive-part minimization. No uniqueness, alternative shift or unitary sign at zero. [Complete proof](../proofs/Papers/Higham1986/HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite.tex); source qualification [AUD-SRC-074](audit/source-literature.md#aud-src-074). |

The complete proofs of the earlier principal results are [`MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex`](../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex) and [`MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex`](../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex). This is selected-statement coverage, not a formalization of the complete article, a numerical reproduction, source acceptance, novelty claim or publication authority.

## SMV 2001 and Löwdin 1950 — finite coordinate adaptations

These rows have their own source identities, not the KSD default: SMV arXiv `cond-mat/0108084v1`, SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`, and the local Löwdin scan SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`, DOI `10.1063/1.1747632`. Display keys are dossier-local, not canonical References identities. Exact numbered equations are preserved in the [SMV record](../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md) and [Löwdin record](../ProjectKoios/Papers/Lowdin1950/source-equations.md); source inspection limits and adaptations are [`AUD-SRC-063`](audit/source-literature.md#aud-src-063) and [`AUD-SRC-064`](audit/source-literature.md#aud-src-064).

| Source locator | Formal relation and exact scope | Unresolved boundary |
|---|---|---|
| [SouzaMarzariVanderbilt2001, Eqn. (1)], p. 2 | `SMV2001-WANNIER-DEF-001` **adapts** the negative-phase transform to period-one torus coordinates and Haar mass one | no physical reciprocal-cell change of variables, Bloch realization, completeness/integrability or localization conclusion from a total value |
| [SouzaMarzariVanderbilt2001, Eqn. (2)] and [SouzaMarzariVanderbilt2001, Eqn. (3)], p. 2 | `SMV2001-GAUGE-DEF-001/002` record pointwise unitary scalar and right-column-frame actions | no phase lift, smoothness, sewing or physical-state correspondence inferred |
| [SouzaMarzariVanderbilt2001, Eqn. (4)], p. 2 | `SMV2001-SPREAD-DEF-001`–`003` record first/second moments and their finite spread expression with supplied measure/coordinates | normalized states, finite moments, spread positivity and identification with the abstract Wannier transform remain separate |
| [SouzaMarzariVanderbilt2001, Eqn. (5)], p. 3 | `SMV2001-OVERLAP-DEF-001` records $F(k)^\dagger F(k+b)$ in common finite coordinates | no authenticated arrays, physical mesh or cross-fiber identification |
| [SouzaMarzariVanderbilt2001, Eqn. (7)], p. 3, and [SouzaMarzariVanderbilt2001, Eqn. (8)], p. 4 | `SMV2001-SPREAD-DEF-004` records the finite weighted functional; `SMV2001-SPREAD-LEM-001` **formalizes** its naming rewrite | rewrite requires no weight sign/orthonormality; physical nonempty mesh and stencil conditions are not inferred; Eqn. (6) remains unproved |
| [SouzaMarzariVanderbilt2001, Eqn. (9)], p. 4 | `MATH-MATRIX-PROJECTOR-LEM-001` **adapts** the overlap/trace identity; `SMV2001-SPILLAGE-LEM-001` **formalizes** its source-oriented finite adapter | exact equal-rank orthonormal frames; no numerical or continuum conclusion |
| [SouzaMarzariVanderbilt2001, Eqn. (3)] and [SouzaMarzariVanderbilt2001, Eqn. (9)], with intrinsic-manifold prose on p. 3 | local/global gauge lemmas formalize the exact finite pointwise-unitary invariance; local sign and conditional weighted sign have explicit frame/weight hypotheses | global nonnegativity is an **adaptation** under supplied nonnegative weights; no source stencil sign or Eqn. (6) decomposition is inferred |
| [SouzaMarzariVanderbilt2001, Eqn. (9)] and identical-spaces-imply-zero prose, p. 4 | reusable/paper zero lemmas **adapt** this to zero iff equality of represented projector matrices | the converse is reader-derived; no separately constructed abstract submodule equality or runtime criterion |
| [SouzaMarzariVanderbilt2001, Eqn. (12)], p. 4; [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)], p. 5 | `SMV2001-DISENTANGLE-THM-001` **adapts** leading-eigenframe minimization to the common-window problem, with rank bound, exact orthonormality and explicit nonnegative weights; ties allowed | candidates and neighbors inhabit the entire same space. the current-window constraint is absent from this established theorem; the separate extension is below; no coupled minimum, convergence or uniqueness claim |
| [SouzaMarzariVanderbilt2001, Eqn. (21)] with [SouzaMarzariVanderbilt2001, Eqn. (20)], p. 5; [SouzaMarzariVanderbilt2001, Eqn. (12)], p. 4; [SouzaMarzariVanderbilt2001, Eqn. (18)], p. 5 | `SMV2001-OUTERWINDOW-THM-001` **adapts** the constrained frozen-neighbor minimum through $Z=B^\dagger K B$ and output $BC$; supporting lemmas prove source entries, orthonormality, containment and the compressed-spectrum value | finite ambient/current-window coordinates, exact outer and neighbor Gram identities, nonnegative source-facing weights, rank fitting current window and contained competitors; source mixed input is specialized to $\alpha=1$, with no recurrence, ambient eigenvector or convergence claim |
| [SouzaMarzariVanderbilt2001, Eqns. (19)–(21)], p. 5 | `SMV2001-MIXING-THM-001/002` formalize the supplied-history recurrence and adapt diagonalization to a frozen current-window trace maximum | positive-contraction preservation is derived; no idempotence, coupled descent/convergence or full ambient eigenvector equation |
| [SouzaMarzariVanderbilt2001, Eqns. (22)–(23)], p. 5, construction only | `SMV2001-INITIALIZATION-THM-001/002` give reader-derived exact- and approximate-root residual bounds to the specific trial-selected frame | exact outer Gram, positive root floor, common coordinates and column order; approximate-root bound independently assumes positive overlap; no estimate attributed to the authors or runtime acceptance |
| [SouzaMarzariVanderbilt2001, Eqn. (22)], p. 5 | initialization definitions record $A=B^\dagger G$ and projected frame $BA$ | supplied common ambient coordinates and exact outer-frame orthonormality for Gram consequences; no physical trial/energy-window construction |
| [SouzaMarzariVanderbilt2001, Eqn. (23)], p. 5 | initialization lemmas prove the full-Gram inverse-square-root frame is orthonormal and reconstructs the projected trials | positive-definite overlap is explicit; no singular pseudoinverse, floating rank, SVD certification or subsequent iteration result |
| [Lowdin1950NonOrthogonality, Eqn. (1)], p. 365 | source adapter records the correction $S=F^\dagger F-I$ and $I+S=F^\dagger F$ | individual normalization is not built into the total definition; this $S$ is not SMV's full Gram matrix |
| [Lowdin1950NonOrthogonality, Eqn. (15)] and [Lowdin1950NonOrthogonality, Eqn. (17)], p. 367 | source construction and orthonormality are formalized in finite complex coordinates through generic inverse-square-root mathematics | reconstruction is reader-derived from Eqn. (15), not a second relation printed there; series Eqns. (16)/(21) and MO/Hamiltonian Eqns. (18)–(20) are context only |

The generic Ky Fan comparison is a local finite proof using the pinned native spectral basis, Bessel and Parseval; The preserved bounded Fan inspection identifies Theorem 1, printed p. 653, and footnote 3, p. 655; [AUD-SRC-076](audit/source-literature.md#aud-src-076) separates its maximum from the unformalized minimum, rank-zero adaptation and separate range reduction. This integration does not claim fresh whole-reading or canonical References identity. All source/proposition corrections preserve the supplied public IDs and proof bodies. Agent review and [`AUD-VAL-190`](audit/trusted-base-audit.md#aud-val-190) supply bounded integrated evidence, not independent expert, human source, scientific, publication or redistribution acceptance.

The new mixing and initialization bounds have fresh affected/Audit evidence in [AUD-VAL-229](audit/trusted-base-audit.md#aud-val-229), distinct from the earlier source observations and isolated numerical pilot. The logical-word [initialization certificates](certificates.md) concern supplied decoded data only; the separate Python/policy/source-reader migration and runtime-capture wrapper are not adopted here.

## Corrected Garrigue v7 — selected centered scalar implication

This row has its own source identity, not the owner-manuscript default above: Garrigue,
arXiv:1804.07564v7 (29 January 2019), DOI `10.1007/s11040-018-9287-z`, selected PDF SHA-256
`c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.

| Publication declaration/location | Source status | Lean status |
|---|---|---|
| §2 Step 1, Proposition 2.1, p. 5; cited de Figueiredo–Gossez Prop. 3 proof pp. 344–345, (10)–(12); direct energy Lemma 2.2(i), proof p. 6 | source fixes a density point before finite iteration; origin convention follows Proposition 2.1; geometric small complement is not an arbitrarily small replacement for fixed energy a<1 | principal `GARRIGUE2018-UCP-THM-001` proves the selected real-V scalar n>2 positive-measure-to-all-real-mass-orders implication under the explicit first-order complex compact-smooth equation and actual local derivative representatives; eight new supporting LEMs and five generic LEMs discharge window/testing/energy, centered estimates, q construction, actual monotonicity and finite iteration; not all printed dimensions/weak encodings, Carleman/UCP/nonvanishing, Pauli/SOC or electronic HK |

Exact declaration/native/source delta is [`AUD-SRC-053`](audit/source-library-provenance.md#aud-src-053)
and the [centered API map](api-maps/garrigue-2018-scalar-ucp.md#24-centered-norm-mass-finite-iteration-and-the-selected-scalar-reduction).
This is a qualified formalization crosswalk, not source/transcript/scientific/rights acceptance,
new publication authority or a change to historical HK1964 and its independent strict-state result.

## Ragasa2026A ↔ `Ragasa2026a/v3`

Primary audit ledger: `claim-and-commitment-inventory.md`, especially analytic entries A01–A12 and numerical entries N01–N23. Aggregate formal status: `ProjectKoios.BandGauge.Papers.Ragasa2026A.summary`. Six modules under `ProjectKoios.BandGauge.Papers.Ragasa2026A` record twenty-nine proved conditional statements and eight exact source-specific construction statements. The latter establish three analytic conclusions and one exact checked analytic certificate for the two-observation false positive; they do not establish a calculated four-state-parent result, runtime evidence, material validation, or publication completion. The proposed scientific plan is [`BandGauge/Papers/Ragasa2026A/paper-and-proof-plan.md`](BandGauge/Papers/Ragasa2026A/paper-and-proof-plan.md), and the prospective mathematical and computational study of every diagnostic family is [`BandGauge/Papers/Ragasa2026A/diagnostic-usefulness-study-plan.md`](BandGauge/Papers/Ragasa2026A/diagnostic-usefulness-study-plan.md), with proposed exact formulas in [`BandGauge/Papers/Ragasa2026A/diagnostic-mathematical-specification.md`](BandGauge/Papers/Ragasa2026A/diagnostic-mathematical-specification.md) and owner-side naming/signature recommendations in [`BandGauge/Papers/Ragasa2026A/diagnostic-python-interface-recommendation.md`](BandGauge/Papers/Ragasa2026A/diagnostic-python-interface-recommendation.md). The corrected unnormalized rank-two Frobenius band bound and exhaustive first-pass semantics are reusable supporting results `BG-FOUNDATION-THM-012` and `BG-DECISION-THM-014--016`; they do not bind or repair the immutable owner producer. These plans do not change source-specific declaration status.

| Publication declaration/location | Source status | Lean status |
|---|---|---|
| Weighted Frobenius operator loss, `manuscript.tex:575` and `manuscript.tex:599` | finite weighted sum of retained-matrix Frobenius residuals | generic residual-ball geometry is `BG-HILBERT-DEF-001/002` and `BG-HILBERT-THM-001` through `BG-HILBERT-THM-004`; the rank-two coefficient, entrywise residual, real correlation, Cauchy–Schwarz, unitary invariance, polarization, traceless-identity orthogonality, operator residual expansion, and scalar aligned-loss bridge are `BG-HILBERT-DEF-003` through `BG-HILBERT-DEF-008` and `BG-HILBERT-THM-005` through `BG-HILBERT-THM-013`; `BG-BLOCH-DEF-006` through `BG-BLOCH-DEF-011` and `BG-BLOCH-THM-003` through `BG-BLOCH-THM-011` supply abstract supporting infrastructure; `BG-RAGASA2026A-DEF-001` through `BG-RAGASA2026A-DEF-004` and `BG-RAGASA2026A-THM-001` through `BG-RAGASA2026A-THM-004` instantiate the source's strict-positive weights, global real rotation, momentum-dependent comparison field, correlation, and operator-loss bridge conditionally; construction from a periodic potential and concrete publication data remain open |
| Weighted spectral loss, `manuscript.tex:568` | finite weighted sum of two retained-state residuals | the generic finite spectral layer is `BG-HILBERT-DEF-009` through `BG-HILBERT-DEF-012` and `BG-HILBERT-THM-014/015`; `BG-RAGASA2026A-DEF-005/006` define the exact witness interface and splitting field, while `BG-RAGASA2026A-THM-005` through `BG-RAGASA2026A-THM-007` prove its bridges; `BG-RAGASA2026A-DEF-015` and `BG-RAGASA2026A-THM-018` through `BG-RAGASA2026A-THM-020` construct and instantiate the witness canonically using the finite-dimensional Hermitian spectral theorem; no floating-point eigensolver, numerical eigenvalue certificate, ordering claim, continuity, periodic-potential construction, or concrete data are supplied |
| Correlation harmonic and continuous maximum, `manuscript.tex:626–659` | exact Pauli-coordinate formula, value `bmax = b₀ + √(c²+d²)`, and canonical angle reduced to `[-π/2,π/2)` | standard supporting algebra/analysis is `BG-FOUNDATION-DEF-002` through `BG-FOUNDATION-DEF-009` and `BG-FOUNDATION-THM-001` through `BG-FOUNDATION-THM-007`; exact paper coefficients and conditional results are `BG-RAGASA2026A-DEF-007` through `BG-RAGASA2026A-DEF-014` and `BG-RAGASA2026A-THM-008` through `BG-RAGASA2026A-THM-017`, including canonical Pauli extraction and the matrix-loss bridge centered at `μmax`; no concrete matrix data or uniqueness in the degenerate case is claimed |
| “Exact loss geometry,” `manuscript.tex:663` | theorem with paper proof; rank-two/strict-positive-weight/global-real-rotation assumptions | operator and spectral field bridges are `BG-RAGASA2026A-DEF-001` through `BG-RAGASA2026A-DEF-015` and `BG-RAGASA2026A-THM-001` through `BG-RAGASA2026A-THM-020`; canonical real losses and their optimized full-plane and candidate-rectangle admissible-set geometry are `BG-RAGASA2026A-DEF-016` through `BG-RAGASA2026A-DEF-021` and `BG-RAGASA2026A-THM-021` through `BG-RAGASA2026A-THM-026`; rectangle conclusions retain explicit full-ellipse containment; “optimized” denotes evaluation at the correlation-maximizing angle and does not assert all-real-`λ` angle minimization outside the source's positive candidate domain; periodic-potential construction, concrete data, and scientific hypotheses remain open |
| Reduced scalar loss formulas and irreducible operator floor, `manuscript.tex:663` | consequences of the exact-loss quadratic; operator-set negative-radicand condition follows in the next subsection | `BG-DEF-005` through `BG-DEF-014` and `BG-THM-009` through `BG-THM-030` cover scalar geometry; `BG-HILBERT-THM-011` through `BG-HILBERT-THM-015` derive both scalar losses from abstract finite residuals; `BG-RAGASA2026A-THM-004/007` supply conditional exact operator and spectral field bridges, and `BG-RAGASA2026A-THM-008` through `BG-RAGASA2026A-THM-017` supply canonical Pauli extraction, conditional continuous correlation optimization, and the matrix-loss bridge centered at `μmax`; concrete matrix/eigenvalue data, numerical certificates, and periodic-potential construction remain open |
| “Compatibility and exact full-ellipse distance,” `manuscript.tex:737` | corollary with containment and real-radius premises | reusable full-plane geometry is `BG-THM-025` and `BG-THM-029`; `BG-DEF-015` through `BG-DEF-017` and `BG-THM-031` through `BG-THM-034` provide containment-based rectangle transfer; `BG-RAGASA2026A-DEF-016` through `BG-RAGASA2026A-DEF-021` and `BG-RAGASA2026A-THM-021` through `BG-RAGASA2026A-THM-026` instantiate the actual canonical Paper A loss sets, intersection criteria, and distances; concrete thresholds and numerical containment verification remain external |
| “Exact spectral pass with certified operator incompatibility,” `manuscript.tex:851–889` | constructed proposition for two equally weighted observations, fixed matrices/rotations, box, and thresholds | `BG-CERT-DEF-001` through `BG-CERT-DEF-013`, `BG-CERT-DEF-017` through `BG-CERT-DEF-022`, `BG-CERT-THM-001` through `BG-CERT-THM-009`, and `BG-CERT-THM-013` through `BG-CERT-THM-016` provide exact rational-center, correlation-interval, and joint `(κ, μ)` enclosure checkers; `BG-RAGASA2026A-THM-027/028/035` provide conditional field bridges; `BG-RAGASA2026A-DEF-022` through `BG-RAGASA2026A-DEF-025`, `BG-RAGASA2026A-THM-029` through `BG-RAGASA2026A-THM-034`, and `BG-RAGASA2026A-THM-036/037` encode the equal weights, centered `σ_z` parent, `R(0)` and `R(π/4)` comparison alignments, exact power and `μmax`, accepted rational enclosure certificate, zero-loss witness `(0,1)`, disjoint pass sets, the exact positive closed-form distance, separation-resolution corollary, and degenerate-`κ` joint-checker regression. It is not runtime output, a parser result, a calculated four-state-parent claim, material validation, or a continuum claim. |
| “Smooth monotone threshold continuum,” `manuscript.tex:925` | corollary for the stated flat rank-two Bessel family and amplitude interval | placeholder; no statement |
| “Operator residual equals induced nonlocal hopping weight,” `manuscript.tex:1024` | theorem under flat traceless parent and matched real-rotation-family assumptions | placeholder; no statement |
| “Attainment, transported-frame covariance, and excess,” `supplementary.tex:202` | limited paper proposition; explicitly not the MLWF spread decomposition | placeholder; no statement |

The ledger labels dispersive homotopy, finite-mesh hopping, truncation, and range-inflation outputs as development calculations, not continuum certificates or retained evidence. The separate scalar retained precursor does not transfer status to the active rank-two experiment. Open gates, tolerances, provenance freeze, retained execution, and verification remain external obligations.

## Ragasa2026B ↔ `Ragasa2026b/v2`

Primary source: `manuscript.tex`; v2 says it preserves v1 mathematics and scope. The Paper B namespace target remains `ProjectKoios.BandGauge.Papers.Ragasa2026B.placeholder`; the first source proposition is instead proved in the reusable projection module. The proposed scientific, evidence, and semantic proof-dependency plan is [`BandGauge/Papers/Ragasa2026B/paper-and-proof-plan.md`](BandGauge/Papers/Ragasa2026B/paper-and-proof-plan.md). Neither the reusable theorem nor the plan instantiates the paper placeholder or completes later Paper B claims.

| Publication declaration/location | Source status | Lean status |
|---|---|---|
| “Spectral projection can destroy finite hopping support,” `manuscript.tex:316–340`; proof `appendix_proofs.tex:11–28` | proposition with paper proof in Appendix A | proved exactly by `BG-PROJECTION-THM-008` under the source assumption `Δt ≠ 0`. `BG-PROJECTION-THM-001/002` prove the parent-square and Laurent non-square core; `003/004` prove unit-circle Laurent uniqueness and non-finiteness of the positive dispersion; `005/006` verify the lower-band projector specification and `P₋HP₋=(H-dI)/2`; and `007` proves the matrix-valued non-finite-Fourier conclusion. The reusable projection module owns the result, so the Paper B namespace remains metadata-only and later paper results remain open. |
| “Multidimensional flat-parent residual--locality identity,” `manuscript.tex:410` | theorem for stated `d ∈ {2,3}`, flat-parent, rotation, and amplitude assumptions | placeholder; no statement |
| “Shell-resolved coefficients and factorial Fourier-tail bound,” `manuscript.tex:450` | theorem with explicit shell-cap premise and paper proof | placeholder; no statement |
| “Monotonicity and the small-amplitude dimension law,” `manuscript.tex:507` | corollary under the orthogonal flat-parent assumptions | placeholder; no statement |
| “Bond-orbit flat-parent comparator,” `manuscript.tex:625` | theorem for a declared finite bond inventory and fixed symmetry weights | placeholder; no statement |
| “Constrained-series complete-shell tail certificate,” `manuscript.tex:677` | analytic conditional theorem; later binary64 evaluations are numerical applications, not exact formal certificates | placeholder; no statement |

Finite meshes and strain samples do not establish continuum extrema. Graphene-/silicon-inspired controls are not material parametrizations. The source explicitly separates its exact analytic comparators from replaceable development calculations and unexecuted hierarchy designs.

## Ragasa2026C ↔ `Ragasa2026c/v1`

Primary source: `manuscript.md`; boundary detail in `appendices/`. Formal target: `ProjectKoios.BandGauge.Papers.Ragasa2026C.placeholder`.

A later read-only planning inspection used branch `work/paper-3-d1-calculator`, immutable
commit `8bafdeeb6b0c75bcd7a2984d0c283a8e64fb0fd8`, and the committed higher-rank D1 protocol.
That protocol supports the source-audited planning documents
[`BandGauge/higher-rank-composite-band-formalization-plan.md`](BandGauge/higher-rank-composite-band-formalization-plan.md)
and
[`BandGauge/Papers/Ragasa2026C/paper-and-proof-plan.md`](BandGauge/Papers/Ragasa2026C/paper-and-proof-plan.md).
It does not replace the publication-source revision, instantiate the Paper C Lean
namespace, or promote schema-free development output to retained evidence.

| Publication declaration/location | Source status | Lean status |
|---|---|---|
| “Witnesses and certified separation,” `manuscript.md:132` | proposition with elementary paper proof; failed search proves nothing; compactness is required for the stated attainment conclusion | generic mathematical clauses and representation bridge formalized: `BG-DEF-001/002` and `BG-THM-001` through `BG-THM-006`; no paper-namespace instantiation |
| Spectral and aligned-operator admissible-set definitions, `manuscript.md:117` | two loss sublevel sets in one candidate parameter domain | threshold form implemented as `BG-DEF-003/004`; `BG-THM-007/008` prove the joint-witness and certified-separation consequences; concrete loss formulas and certificates remain external |
| Periodic frames, aligned operator fields, and reciprocal-boundary sewing, `manuscript.md:27` and `manuscript.md:87` | equal-rank periodic-frame and alignment contract; sewing diagnostics are not topology claims | abstract pointwise group-action adaptation implemented as `BG-BLOCH-DEF-001` through `BG-BLOCH-DEF-005`; `BG-BLOCH-THM-001/002` prove preservation of section and operator sewing; the finite rank-two sample structure in `BG-BLOCH-DEF-008` composes with this contract but does not construct a Bloch family from a potential; quotient-torus, regularity, and integration layers remain open |
| “Exact D1 representation certificates,” `manuscript.md:547` | proposition with paper proof for the selected continuum Fourier/P0 construction | placeholder; no statement |
| D1 exterior-isolation and attack-angle derivations, `appendices/A-2-d1-p0-g0-isolation-gap-certificate.tex` | analytic formulas; accompanying finite grid is explicitly only a sanity check | placeholder; no checked certificate |
| M2/M3, rank-three, and Wannier90 records, `appendices/A-1-extracted-evidence-boundary.md` | bounded historical/extracted numerical evidence with listed nonclaims | outside Lean; external numerical obligations |

Paper 3 remains pre-results for the new higher-rank campaign: the selected D1 P0/G0 protocol has no implementation, run, result, retained evidence package, submission, or publication asserted by the source. Its exact prose certificates do not establish numerical convergence, locality, or scientific acceptance.

## Research monograph Chapter 9 — provisional conjugate-linear coordinate crosswalk

A read-only inspection of untracked Chapter 9 bytes provisionally motivates
`ProjectKoios.BandGauge.Alignment.ConjugateLinearCoordinates`. The exact source path, SHA-256,
line locators, 73-entry dirty-worktree limitation, and absence of an immutable Git blob are recorded
in [`audit/source-audit.md`](audit/source-audit.md). The detailed correspondence is
[`BandGauge/ksdft2effmass/conjugate-linear-coordinate-algebra-crosswalk.md`](BandGauge/ksdft2effmass/conjugate-linear-coordinate-algebra-crosswalk.md).

| Chapter 9 declaration/location | Source status | Lean status |
|---|---|---|
| `lem:symmetry-antiunitary-basis-change` and `eq:symmetry-antiunitary-basis-change`, lines 239–251 | lemma in untracked monograph bytes: `M'=A_t⁻¹M conjugate(A_s)` for invertible source and target bases | `BG-ALIGNMENT-DEF-050` through `BG-ALIGNMENT-DEF-054` and `BG-ALIGNMENT-LEM-012` through `BG-ALIGNMENT-LEM-017` formalize the exact finite coordinate algebra, including distinct source and target dimensions |
| `eq:symmetry-antiunitary-metric` and `eq:symmetry-antiunitary-metric-basis-change`, lines 223–267 | algebraic metric equation and its coordinate invariance; source prose separately requires bijectivity for antiunitarity | `BG-ALIGNMENT-DEF-055/056` separate metric compatibility from bijectivity; `BG-ALIGNMENT-LEM-018` proves preservation without Hermitian, positive-definite, bijective, isometric, or antiunitary premises |
| composition warning, lines 231–236 | `(M K)(N K)=M conjugate(N)` with conjugation retained in the compatible middle space | `BG-ALIGNMENT-LEM-019` proves the identity for distinct finite source, middle, and target types |
| analytical `2 × 2` check, lines 270–279 | diagnostic prose distinguishing the correct conjugate-linear formula from the ordinary linear formula | not a separate named Lean declaration; the generic basis-change lemma subsumes the algebra, and no runtime or source-immutability claim follows |

These declarations are supporting exact algebra, not a novelty, physical-symmetry, antiunitary-sector,
source-publication-completion, runtime, or scientific-validation claim.

## Controlled model systems — not publication claims

The QHO1D and PIAB1D modules are exact, source-neutral controlled-model mathematics motivated by
the owner repository's calculation packages. They are not mapped to a Ragasa2026 publication
claim. For PIAB1D, the formalized tranche covers compression algebra, additive decomposition
nonuniqueness, finite Frobenius model-class fits, the centered Dirichlet stencil, cyclic corner
support, scalar-twisted and PBC matrices, unit-circle Hermiticity, doubled-cycle odd extension,
periodic-to-Dirichlet operator restriction and exact Dirichlet/PBC mode identification, complex translation characters, antisymmetric/sine-normalized
Dirichlet modes, canonical phases `exp(i kπ/(N+1))`, real representability, and the exact finite-matrix eigenvalue
`2-2 cos(kπ/(N+1))`. The source-neutral finite-difference layer also contains symbolic
constant-potential characters, determinant-one transfer matrices, finite left/barrier/right
piecewise-constant recurrence, and exact character-amplitude/interface-state matching results. These barrier declarations are
methodology infrastructure, not an adopted PIAB1D or Ragasa-series claim. See
`docs/audit/source-audit.md` for the dirty-worktree crosswalk limitation. No retained numerical result,
observed convergence order, runtime eigensolver claim, continuum spectral completeness claim,
constrained scattering-amplitude solution, flux probability, scattering coefficient,
infinite-barrier limit, novelty claim, or publication status follows.

### Unit-aware finite box — derived model binding

The owner Appendix D finite Dirichlet realization, observed at the immutable source identity in [`AUD-SRC-066`](audit/source-owner-repositories.md#aud-src-066), motivates the unit-aware binding in `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean`. `PIAB1D-UNITS-DEF-001` through `DEF-004` construct $E_0=a^2/(mL^2)$ and an energy-valued finite Hamiltonian using Physlib quantities. Supporting `LEM-001` through `LEM-005` give numerical extraction, positivity, consistent energy conversion and the old-API identity at spacing $L/(N+1)$ with coefficient $-a^2/(2m)$. This factorization and its unit-covariance proof are derived here, not a verbatim publication theorem. The supplied action is not identified with a stored SI constant. The new [companion](../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex) gives all five proofs and both coherent-quantity arguments; native API provenance is [`AUD-SRC-067`](audit/source-library-provenance.md#aud-src-067). No normalized sine basis, continuum realization, physical constant authentication, error-tolerance conversion or scientific acceptance follows.

### Explicit finite sine basis — complex coefficient adaptation

The working quantum chapter's lines 738–797 prescribe $\sqrt{2/(N+1)}\sin(jn\pi/(N+1))$, the finite Dirichlet eigen-equation and a real orthonormal-basis assertion. The new observation [`AUD-SRC-068`](audit/source-library-provenance.md#aud-src-068) identifies owner commit `678aa63193ca3292eeba5a39c10257f1cfa29fbc` and the unchanged chapter bytes, without rewriting `AUD-SRC-066`. `MATH-TRIG-FINITE-LEM-001/002` prove the actual finite normalization sum using native Mathlib. `PIAB1D-SINE-THM-001` proves orthonormality and full span after explicit complex embedding of those real-valued columns; `DEF-003` constructs the native basis from the proved fields. Supporting `LEM-001`–`018` preserve the old exponential convention, exclude zero aliases through admissible finite labels, prove explicit norm/nonzero/order facts and bind the basis to unit-aware energy levels and the actual finite Hamiltonian. The [complete companion](../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex) states the scalar, counting-measure, indexing and complexification adaptations and supplies the proofs. This is not an assertion of source-argument fidelity, native decreasing eigenvalue-list identity, selected-state/runtime correspondence or continuum completeness.

### Concrete first-three-state box retention

The same working source's Appendix D, lines 158–223 and 258–272, specifies the first-$M$ retained columns, $P=JJ^\dagger$, $J^\dagger HJ=D$, $PHP=JDJ^\dagger$ and parent commutation. [`AUD-SRC-069`](audit/source-library-provenance.md#aud-src-069) records the unchanged committed appendix/chapter bytes at owner `678aa63193ca3292eeba5a39c10257f1cfa29fbc`. The new `RetainedControl.lean` fixes the selected $D=8,M=3$ case, constructs the actual complex span and native basis/frame from the proved sine states, binds their coordinate matrix and native synthesis, and derives actual projector range, Hermitian idempotence, commutation, diagonal retained/embedded compression and intrinsic state/operator pairings. `PIAB1D-RETAINED-THM-001` is the exact-range commuting orthogonal-projector result; eighteen supporting lemmas and eight constructions retain their separate presentation kinds. The [complete companion](../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex) distinguishes the positive-scale spectral oracle from general algebraic invariant-mode retention: at zero scale commutation is not a native spectral-measure-projector identity, and Hamiltonian rank is not inferred from frame rank. No source-real residual API, runtime sorting/columns, continuum projection or numerical/scientific acceptance is silently added.

### Derived finite rectangular PiabNd extension

The operator-authorized rectangular extension uses the already proved finite 1D Dirichlet model and native finite products, not a transcription of a printed general-$d$ continuum theorem. [`AUD-SRC-070`](audit/source-library-provenance.md#aud-src-070) records the clean read-only PhysKit design snapshot `173ba998a0cf9ce2731182893d0e2118da9b35d8`: the oblique finite solver's diagonal-metric specialization motivates independent axis stencils, while the 2D/3D analytical evaluators explicitly give continuum energies and energy-correlated tuple ordering. Those continuum squared-quantum-number values are not substituted for the exact finite sine-dispersion levels. `MATH-PI-PRODUCT-DEF-001`/`LEM-001`–`003` prove actual finite product geometry; `PIABND-RECT-THM-001` proves a complete prescribed product eigenbasis of the independently defined coordinate-update stencil sum, with thirteen supporting lemmas and seven separately classified constructions. The [complete companion](../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex) states physical/algebraic assumptions, unit conversion, normalization, empty cases, degeneracy and tuple-order limitations. No native sorted spectrum, retained cutoff, runtime correspondence, oblique mixed derivatives, continuum transport or scientific acceptance is added.

## Zwiebach — located candidate textbook comparison

This section refers to Barton Zwiebach, *Mastering Quantum Mechanics: Essentials, Theory, and
Applications* (The MIT Press, 2022), not the default `ksdft2effmass` source revision above.
The exact operator-supplied DLSU book and dated errata, local PDF page indices, hashes, source
revision, and authority limits are recorded in [`AUD-SRC-031`](audit/source-literature.md#aud-src-031).
Canonical References identity and authority/evidence IDs remain unresolved: these are located
`compares-with` candidates, not completed governed literature crosswalks or publication claims.

| Formal declaration | Inspected textbook locator | Exact comparison and excluded inference |
|---|---|---|
| `QHO-HERMITE-THM-001`; evaluated `QHO-HERMITE-LEM-006` | §9.2, (9.2.31)--(9.2.32), local PDF page 200 | real-polynomial Hermite identity versus the physicists'-convention evaluated ODE; the formal construction is preserved and separately identified with pinned Physlib by `QHO-HERMITE-LEM-012` |
| `QHO-HERMITE-THM-002` | §9.1, (9.1.18)--(9.1.21), and §9.2, (9.2.28), (9.2.30), (9.2.32), (9.2.35)--(9.2.37), local PDF pages 197, 200--201 | local coordinate is the book's dimensionless `u`, local eigenvalue is `ℰ/2 = n+1/2`, and the local function omits the book's normalization factor `Nₙ`; no physical-coordinate normalized eigenstate, operator-domain, or spectrum-exhaustion identification follows |

The source equations were visually checked because the local PDF text layer omits many equation
images. Neither the filename's 2023 nor the 810-page local pagination is taken as a publication year,
edition claim, or print-page locator. The complete dossier derivations remain independent mathematical
arguments; citing this textbook does not replace their Lean proofs or promote their scientific scope.

## Kohn–Sham 1965 — partial local-equation formalization

Source: Kohn and Sham, Physical Review 140, A1133–A1138 (1965),
DOI `10.1103/PhysRev.140.A1133`; exact scan identity and visual source limits are in
`AUD-SRC-030/032` in [`source-literature.md`](audit/source-literature.md).
This is not a completed-paper or accepted References-authority claim. The full API and open
obligations are in [`kohn-sham-1965.md`](api-maps/kohn-sham-1965.md).

| Source location | Implemented/proved relation | Explicit remaining boundary |
|---|---|---|
| II.A (2.3), (2.7) | chosen local XC energy/chemical potential; product rule and dominated local integral directional derivative, `DFT-KS-LDA-DEF-001/002/005`, `LEM-001/002/007` | ordinary differentiability and analytic domination supplied; not the exact general XC remainder |
| (2.4) | integrable zero-mass density directions preserve the integral, `DFT-KS-LDA-LEM-008` | nonnegative-path admissibility and the full constrained Euler equation (2.5) remain open |
| (2.6)–(2.8) | explicit potentials, actual atomic Schwartz-core operator, exact domain, a.e. differential action, symmetry and representative invariance, `DFT-KS-LDA-DEF-003/004/006/007/008` and `DFT-KS-OPERATOR` families | general Coulomb finiteness and essential self-adjointness are not derived; upstream packaging selects exactly the closure under a supplied ESA proof |
| (2.8)–(2.9) | supplied selected-closure self-consistency equations and their normalized particle count | no existence, lowest-level occupation, ground-state minimality, or SCF convergence theorem |
| (2.10) | conditional exact double-counting energy formula, `DFT-KS-LDA-LEM-006` | band-sum identity is an explicit spectral input; no claim of deriving it or physical finiteness |
| locally derived from the source operator | actual core Hamiltonian/overlap matrices and exact weak generalized eigen-equations, `DFT-KS-MATRIX` family | no basis prescription attributed to the paper, no overlap invertibility or continuum eigenstate/error conclusion from a matrix solution |

The exact-remainder and occupied-density families retain their earlier propositions and source
boundaries. Later gradient/nonlocal/finite-temperature/spin sections and appendix approximation
claims are not established by this tranche, nor are scientific or numerical applicability claims.

## Hohenberg–Kohn 1964 — conditional shared-eigenstate reduction

This section uses Hohenberg and Kohn, Physical Review 136, B864–B871 (1964),
DOI `10.1103/PhysRev.136.B864`, not the default source repository at the top of this document.
The candidate scan and owner limits are in [`AUD-SRC-034`](audit/source-literature.md#aud-src-034);
canonical reference/authority/evidence identity remains unresolved.

| Source location or mathematical role | Implemented relation | Remaining boundary |
|---|---|---|
| Part I §1, B865/PDF2, shared-state argument immediately before the strict variational inequalities | `DFT-HK-SHARED-LEM-001/002` conditionally reduce one-body potential uniqueness to an actual common-domain shared eigenstate, explicit a.e. nonvanishing, coordinate a.e. transfer, and separated potential action; conclude one shift a.e. and `E₁ - E₂ = N c` | no concrete many-electron/Coulomb Hamiltonian, phase quotient, density-energy pairing, ground-state existence, or unique-continuation proof; not a discharge of the older pointwise model-wide premise |
| source-neutral support, not a separately numbered publication claim | `MEASURE-SEPARATED-LEM-001`–`003` and `QM-SHARED-EIGENSTATE-LEM-001`–`003` supply finite-product a.e. rigidity and actual partial-map/multiplication cancellation | no integral finiteness inferred from totalization, no pointwise conclusion from an a.e. equality, and no identification of a partial sum with a closure or form sum |

The established `DFT-HK-THM-001` name, ID, proposition, proof, and explicit premise are unchanged.
These new declarations are supporting lemmas, not a claim that the complete continuum theorem or
any response-kernel/partial-summation approximation has been formalized. The
[dedicated map](api-maps/hohenberg-kohn-shared-eigenstate.md) gives the proof, exact reused APIs,
and the remaining model bindings.

## Hohenberg–Kohn 1964 — original proof-method leaves

This linkage uses the same 1964 publication, not the default repository source at the top of this
file. [`AUD-SRC-035`](audit/source-literature.md#aud-src-035) binds its inspected version and exact
locators. The relations below are provisional `adapts` links: canonical References identity,
authority, evidence and statement-revision acceptance remain unresolved.

| Source locator | Implemented declaration | Exact adaptation boundary |
|---|---|---|
| Part I §1, B865/PDF2, shared-state assertion followed by (5)–(8) | `DFT-HK1964-THM-001`, with `LEM-001` state determination and existing operator/measure helpers | original reductio with actual partial-sum eigenvalue equations, eigenvalues equal to model energies, explicit domains, nonvanishing, coordinate/action bindings and positive count; one-body potential equality is a.e.; no old model-wide uniqueness premise, concrete Coulomb realization or pointwise upgrade |
| Part I §2, B865/PDF2, (9)–(13), footnote 12 | `DFT-HK1964-DEF-001`–`006`, `LEM-002`–`009`, `THM-002` | original associated-ground-state functional on the nondegenerate v-representable subtype; trial-state Rayleigh–Ritz comparison, value and equality case; supplied abstract finite energies and state/density carrier, not a proved particle-number/physical-ray/energy-pairing realization or extension to arbitrary densities |

The [source-method map](api-maps/hohenberg-kohn-1964.md) and two standalone proof companions
separate the paper's own arguments from the additional formalization obligations. Kernel proof,
source fidelity, scientific applicability and publication acceptance are not identified. The older
`DFT-HK-THM-001` proposition and all established foundation declarations remain unchanged.

## Garrigue corrected v7 — selected second-order derivative-mass step

These are provisional `adapts` links to the existing 2018 work, DOI
`10.1007/s11040-018-9287-z`, corrected arXiv:1804.07564v7 (29 January 2019), not a new
work identity, canonical References assertion, UCP/HK claim or publication authorization.
[`AUD-SRC-054`](audit/source-library-provenance.md#aud-src-054) records the exact PDF identity,
three-library candidates and both disclosed source deltas.

| Exact source locator | Formal surface | Adaptation and authority boundary |
|---|---|---|
| §2 Step 2, Lemma 2.2(ii), statement pp. 5–6; gradient implication, proof p. 6 | `GARRIGUE2018-UCP-LEM-028`–`031`, actual Bessel/local/L²/profile prerequisites | selected actual ordinary weak-H² interface, arbitrary fixed center and compact closed unit ball inside Ω; proved Green/Young interpolation replaces reliance on an unproved unbounded form-order bridge; no potential/PDE needed for this gradient transfer |
| Same lemma, squared-potential cutoff/product and absorption, p. 6 | `GARRIGUE2018-UCP-LEM-032`–`036`, `ANALYSIS-FORM-LEM-007`, native norm/product prerequisites | actual same-state H² approximation/weighted integrability, guarded trace=Vψ a.e. and strictly positive signed-a absorption; proved cross-error coefficient eight, not printed four; all real orders and 0<r≤1; no added original global regularity/outside measurability, pointwise zero or dimension restriction |

The [API/proof map](api-maps/garrigue-2018-scalar-ucp.md#25-actual-weak-local-h2-derivative-mass-transfer)
and [complete nine-proof companion](../proofs/Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex)
keep those adaptations visible. The exact scalar four-coefficient diagnostic is not a PDE
counterexample or rejection of the source lemma. Native spinor-ready prerequisites do not prove
coupled SOC continuation or matrix-potential recovery. Full printed dimensions/alternate weak
encodings, fractional/configuration bindings, corrected Carleman/Hardy/cutoff limits,
UCP/nonvanishing and electronic HK remain separate. Historical HK1964 and both reusable
conditional HK interfaces are unchanged; proof compilation is not scientific validation.

## Adopted scalar Bloch/chain curvature

KSD working-source `chapters/isolated-band-fourier-reduction.tex:581–599`, labels `eq:training-isolated-reduced-curvature` / `eq:training-isolated-physical-curvature`, maps to the [adopted scalar Bloch/chain extension](api-maps/tight-binding-curvature.md). `CM-BLOCH-SCALAR-THM-001` proves the finite one-orbital zone-center formula for the supplied exact Alpha hopping carrier; its supporting lemmas give first/second derivatives, separate real projection/exact Hermitian reality and one-dimensional reciprocal scaling. `CM-TB-DISP-THM-001` proves $2ta^2$ for the existing core chain, with supporting actual Alpha finite hopping/quantized-eigenstate action. These are a local exact-model extension and an existing-model benchmark, not a newly attributed published theorem or a completed KSD runtime/physical-mass claim. The particular coefficient/lift/data binding, omitted tail, multidimensional band Hessian, scales/conditioning and scientific acceptance remain open. Existing publication IDs and propositions are unchanged.

The finite-model extension `CM-BLOCH-SCALAR-THM-002` derives the nested-mask omitted-coefficient curvature bound from the displayed derivative formula and finite triangle inequality; it is a local corollary, not a quoted monograph error theorem. `BG-KSD-SCALAR-THM-001` binds it to the inspected ordered source inventory and actual `|m| ≤ R` truncation predicate, with separate real-projection and fixed 64-label/range-one lemmas. Current KSD `solid_state/hopping_transforms.py:118–160,279–315,399–499` and `analysis/hopping_diagnostics.py:312–328` are source-contract locators, not historical runtime authentication. The existing scalar dossier is extended. Its source display author is corrected to Eugene Joseph M. Ragasa as instructed by the operator; this is not canonical References promotion. Actual coefficient bytes/results, coefficient perturbations and infinite/continuum tails remain open.

## Source-neutral checked numerical results

The [binary64 word-level dot-product slice](tasks/numerics/dot-product.md), `NUMERICS-DOT-CERT-LEM-001`–`004` and `NUMERICS-BLAS-DOT-LEM-001`–`004`, is a local certificate/API binding with software provenance, not an attributed theorem from a source publication. It proves acceptance soundness for supplied finite words, exact Mathlib dot products and checked strided arithmetic views. No source publication statement is marked complete, no KSD runtime output is certified, and no physical mass, numerical convergence, backend correctness or scientific acceptance follows. Its complete [proof companion](../proofs/Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex) keeps those boundaries explicit.

## Series planning beyond the current crosswalk

The proposed division of Ragasa2026A–D is recorded in
[`BandGauge/Papers/ragasa-series-research-plan.md`](BandGauge/Papers/ragasa-series-research-plan.md).
The possible first-principles continuation is described separately in
[`BandGauge/Papers/Ragasa2026D/paper-and-proof-plan.md`](BandGauge/Papers/Ragasa2026D/paper-and-proof-plan.md).
These documents are planning only. In particular, Ragasa2026D has no audited publication
source, canonical source key, Lean namespace, or paper-specific claim in this repository.

## Residual assumptions and unresolved work

The proved declarations include abstract finite operator and spectral residual-loss derivations, but do not identify their fields with scientific source data or encode concrete thresholds, admissible alignment construction, or numerical claims. Any later statement must preserve the source's rank, dimension, positivity, compactness, support, gauge/alignment family, Fourier convention, parameter-domain, and numerical-boundary premises exactly. Later clauses remain separate statement and source-fidelity tasks.

## Derived same-operator finite-well reconstruction

These are local mathematical derivatives of the adopted finite construction, not printed publication theorems newly attributed to the working TeX. The subsequent bounded proof-structure pass preserves every prior attached proposition and publication locator: `MATH-EIGENBASIS-LEM-001`–`003` are generic native-basis representation derivatives, and `FM-ISW-SPECTRAL-LEM-006`/`FM-ISW-RECT-LEM-008` expose actual intrinsic finite mode equations before those coordinates. They are not newly attributed printed claims. [AUD-SRC-072](audit/source-library-provenance.md#aud-src-072) records the API/local-source delta; `AUD-VAL-199` is separate targeted descendant evidence, not a relabeling of the earlier whole build. [AUD-SRC-071](audit/source-library-provenance.md#aud-src-071) records the two exact dirty source candidates, native immutable APIs and bounded relocation; [the consolidation crosswalk](audit/finite-well-consolidation.md) separates construction, complete spectrum and retained reduction of the same parent. Prior source locators and attached propositions remain intact.

| Local declaration | Mathematical correspondence | Source/adaptation limit |
|---|---|---|
| `FM-ISW-SPECTRAL-THM-001` | existing actual 1D Hamiltonian equals its prescribed full unitary mode reconstruction | explicit width/mass/existing SI scalar action and old-mode normalization; derived finite result, no continuum realization |
| `FM-ISW-RECT-THM-001` | actual adopted rectangular parent matrix equals its full product-mode unitary reconstruction | independent actual-axis construction and canonical matrix readout; degeneracy allowed, no sorted/cutoff/runtime claim |
| `PIAB1D-RETAINED-DEF-009`, `LEM-019`–`021` | adopted eight-node parent, actual selected columns of that same full U, and same-parent retained compression | original fixed D=8/M=3 control and its attached invariant-projector theorem unchanged; no new selection algorithm |

The explicit legacy-scalar SI specialization is not coherent-constant or runtime word authentication. Kernel proof, source inspection, AI author rereview, independent/human acceptance, numerical/scientific validation and publication authority remain distinct; no runtime scientific certificate is added.
