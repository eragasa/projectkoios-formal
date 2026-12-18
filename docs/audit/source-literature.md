# Literature and primary-source records

External literature and primary-source acquisition records, including candidate and provisional identity limits. These records identify inspected sources and limitations; they do not transfer ownership, theorem status, scientific validity, or publication authority.

<a id="aud-src-001"></a>

## `AUD-SRC-001` — External literature candidate: noncollinear spin-density matrices

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-001` |
| Status | `candidate` |
| Source class | Literature and primary-source inspection |
| Authority | Inspected identity, bytes, locators, and stated limitations only |

A read-only literature inspection on 2026-11-25 identified the following preferred statement source
for a future density-functional binding:

- Carsten A. Ullrich, “Density-functional theory for systems with noncollinear spin:
  orbital-dependent exchange-correlation functionals and their application to the Hubbard dimer,”
  *Physical Review B* **98**, 035140 (2018),
  [DOI `10.1103/PhysRevB.98.035140`](https://doi.org/10.1103/PhysRevB.98.035140);
- immutable inspected manuscript: [`arXiv:1805.06417v1`](https://arxiv.org/abs/1805.06417v1);
- inspected PDF SHA-256: `d59bd57f77549e0fd24970f3234b652c1ad0be93cac6c76e4f68a136881647f5`;
- inspected PDF size: `2481695` bytes; and
- exact locators: Section II.A, manuscript page 2, equations (3)--(9), especially
  `mᵢ(r) = tr{σᵢ n(r)}` in equation (4) and
  `n(r) = (1/2) ∑ⱼ σⱼ mⱼ(r)` in equation (5), together with the preceding paragraph distinguishing
  a fixed global spin direction from a spatially varying noncollinear magnetization.

Crossref publisher metadata confirms the journal title, author, volume, article number, publication
date, and DOI.  The inspected arXiv bytes, rather than a transient publisher rendering, supply the
exact locator evidence. Ullrich's statement concerns a pointwise Hermitian `2 × 2` spin-density
matrix. The finite Project Koios Pauli decomposition remains source-neutral supporting algebra. The
later `QuantumMechanics/SpinDensity/Continuum.lean` module records an explicit adaptation: a
matrix-valued complex `L¹` equivalence class replaces the pointwise carrier; Hermiticity and
collinearity are almost-everywhere predicates; supplied real occupation weights generalize the
unweighted occupied-orbital sum; equations (4)--(5) become trace/Pauli-trace classes and an
exact `L¹` reconstruction; and global spin rotation leaves the particle density invariant while
transforming the magnetization by the induced `SO(3)` matrix. The downstream
`DensityFunctionalTheory/KohnSham/ContinuumSpinDensity.lean` module adds the exact carrier-level
identity between the matrix particle trace and the complexification of the real scalar component
density, plus integral identities under explicit normalization and occupation-sum hypotheses.
Pointwise positive semidefiniteness is supplied by the separate finite algebra and lifted almost
everywhere under explicit nonnegative occupations. These modules do not derive occupation or
normalization hypotheses and prove no representability converse, exchange-correlation statement,
or physical applicability. The
source record remains `candidate` because References-owned canonical identity
and evidence IDs are still unresolved.

The global-spin-rotation convention was inspected separately:

- F. G. Eich and E. K. U. Gross, “Transverse Spin-Gradient Functional for Noncollinear
  Spin-Density-Functional Theory,” *Physical Review Letters* **111**, 156401 (2013),
  [DOI `10.1103/PhysRevLett.111.156401`](https://doi.org/10.1103/PhysRevLett.111.156401);
- immutable inspected manuscript: [`arXiv:1212.3658v2`](https://arxiv.org/abs/1212.3658v2);
- inspected PDF SHA-256: `3ecb788ad1c424c7dd6374a9676e420cb5eb8294c3ea1dda821276b8ead3147c`;
- inspected PDF size: `4440982` bytes; and
- exact locator: manuscript page 2, paragraph immediately preceding equation (9), which states
  the global internal-spin transformation `Φ(r) ↦ U Φ(r)` for `U ∈ SU(2)` and the corresponding
  magnetization-vector transformation `m(r) ↦ R m(r)`.

`SpinFrameRotation.lean` adopts the first transformation to fix the active matrix-conjugation
order. `SpinSO3Covariance.lean` now constructs the corresponding checked `SO(3)` matrix, and
`SpinDensity/Continuum.lean` lifts the same global action to a representative-safe spin-density
field. These modules still do not formalize exchange-correlation rotational invariance, a local
spin frame, the zero-torque theorem, or a dimensional spin--orbit Hamiltonian.

Foundational background was also inspected read-only:

- U. von Barth and L. Hedin, “A local exchange-correlation potential for the spin polarized case.
  I,” *Journal of Physics C: Solid State Physics* **5**, 1629--1642 (1972),
  [DOI `10.1088/0022-3719/5/13/012`](https://doi.org/10.1088/0022-3719/5/13/012);
- inspected PDF SHA-256: `ebaa63df16bb4189c38195d365b0fb6d95fce58c35ceae1043cd7cc0a581af50`;
- inspected PDF size: `737669` bytes; and
- exact locators: Section 2, equation (2.3) and page 1631 for the Hermitian spin-density matrix;
  Section 3, page 1632 for the local coordinate system whose `z` axis follows the local spin; and
  the Appendix, page 1641, for the Cartesian Pauli spin-vector operator.

These works do not yet have replay-derived References-owned canonical identities or evidence IDs
in the local `projectkoios-references` checkout at commit
`0fac430c715939a77c1be66c46ad0bbebb49447b`.  An operator-requested `Ullrich2018` BibLaTeX entry
and same-basename local candidate PDF have now been added there, but import and filename agreement
do not themselves establish canonical identity under that repository's authority model.
Accordingly this section records candidate identity and exact-locator evidence only.  It is not a
completed literature crosswalk, and DOI strings are not being used as cross-repository keys.

<a id="aud-src-020"></a>

## `AUD-SRC-020` — Complex-unitary right-Procrustes inspection

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-020` |
| Status | `current` |
| Source class | Literature and primary-source inspection |
| Authority | Inspected identity, bytes, locators, and stated limitations only |

The exact right-action objective and polar-witness result were selected after a bounded literature,
consumer-contract, and pinned-Mathlib inspection.

### Mathematical source

- Nicholas J. Higham, “Computing the Polar Decomposition—with Applications,” *SIAM Journal on Scientific and Statistical Computing* 7(4), 1986, DOI `10.1137/0907079`, Theorem 1.1 on printed p. 1160 / PDF p. 2, Lemma 2.1(i)–(iv) on printed p. 1161 / PDF p. 3, Theorem 2.2 equations (2.4)–(2.5) on printed pp. 1161–1162 / PDF pp. 3–4, and Corollary 2.3 on printed p. 1162 / PDF p. 4;
- inspected Manchester-distributed PDF SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`; the private local PDF was read-only and is not copied into this repository;
- Gene H. Golub and Charles F. Van Loan, *Matrix Computations*, 4th ed., Johns Hopkins University Press, 2013, §9.4.3, Theorem 9.4.1, printed p. 540 / PDF p. 564, with inspected PDF SHA-256 `dab97fc189905273799b1b5d1f204af712e835bb713adeccd2db881cd0a3387f`; this later-edition real thin-SVD proof is comparison evidence and does not verify the 1983 first-edition pages cited by Higham;
- Nicholas J. Higham, *Functions of Matrices: Theory and Computation*, SIAM, 2008, ISBN `978-0-898716-46-7`, Chapter 8, Theorem 8.6;
- chapter DOI: `10.1137/1.9780898717778.ch8`;
- author-maintained book metadata: `https://nhigham.com/functions-of-matrices-theory-and-computation/`; and
- author-maintained explanatory background, “What is the Polar Decomposition?”, 2020-07-28: `https://nhigham.com/2020/07/28/what-is-the-polar-decomposition/`.

Theorem 1.1 explicitly states existence of `A = U H`, uniqueness of the Hermitian positive-semidefinite factor, and the full-column-rank positive-definiteness and `U`-uniqueness clause. It does not print a proof beside the theorem. `MATH-MATRIX-POLAR-THM-001` uses an independent spectral/orthonormal-extension Lean derivation, consistent with the SVD formulas later printed in §2.1, and labels that proof adaptation rather than attributing it as Higham's printed proof. `MATH-MATRIX-POLAR-LEM-005` adapts Lemma 2.1(1) from square polar data to a supplied thin rectangular decomposition and identifies its positive factor with `CFC.sqrt (Aᴴ * A)`.

`MATH-MATRIX-POLAR-LEM-006` formalizes Lemma 2.1(ii) at its printed square-complex-matrix, set-equality scope: $\lambda(H)=\sigma(H)=\sigma(A)$. The 2026-12-07 continuation verifies the selected PDF's same SHA-256 and visually inspects physical page 3 / printed p. 1161. The proof uses native `LinearMap.singularValues` on the Euclidean matrix realization and continuous-functional-calculus spectral mapping; its singular-value ranges stop at the matrix dimension, retaining genuine zero modes but not native trailing padding. Higham explicitly defines these expressions as sets; no ordering, multiplicity, condition-number or original-matrix eigenvalue identity is claimed. This is bounded source inspection and an explicit proof expansion, not accepted transcript production, completed full-paper reading or canonical References promotion.

`MATH-MATRIX-POLAR-LEM-007` covers the finite, nonsingular, positive-dimensional case of Lemma 2.1(iii), using the source's displayed definition $\kappa_2(A)=\sigma_1(A)/\sigma_n(A)$. It explicitly requires nonempty matrix indices and injective `A.mulVec`, and proves both smallest singular values positive before equating the ratios. The locally expanded argument uses the already proved set equality, native decreasing singular-value order and native injectivity/positivity equivalence; multiplicity information is not needed to identify the two extrema. The inspected clause does not specify an empty-matrix convention or a value for division by a zero smallest singular value, so no extended-infinite/singular convention is inferred. A bounded name search found no suitable named condition-number API in the pinned Mathlib surface; the formal proposition uses the native singular-value ratio directly and does not create a new condition-number carrier or claim an inverse/operator-norm characterization.

`MATH-MATRIX-POLAR-LEM-008` formalizes Lemma 2.1(iv): a square complex matrix is normal exactly when its polar factors commute. The 2026-12-07 continuation rechecks the same selected PDF hash, extracts and visually inspects physical page 3 / printed p. 1161, and preserves the source's definition $A^\dagger A=AA^\dagger$. Higham refers the proof to [13], p. 276; that referenced proof is not inspected. The locally derived argument uses native square-matrix unitarity, nonnegative conjugation and square-root uniqueness, not cancellation or invertibility of $H$. Singular and empty-index matrices are included. A current read-only Git identity check of the local Notes copy's directory fails because it is not presently a Git working tree: branch, commit and dirty state are unavailable, not clean. The immutable PDF identity remains available; no owner repository or source bytes are changed, and no accepted reading or canonical identity is inferred.

Higham's Procrustes convention is adapted, not silently copied: `MATH-MATRIX-PROCRUSTES-THM-001` proves both endpoints of Theorem 2.2 equation (2.4) for a generic squared right-action Frobenius objective using an independent trace derivation. The complete proof companion is [`MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex`](../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex). The BandGauge objective is explicitly `minimize ‖candidate * gauge - reference‖_F²` with cross matrix `candidateᴴ * reference`; `BG-ALIGNMENT-THM-100` is the square-cross-matrix specialization of Theorem 1.1, and `BG-ALIGNMENT-THM-044` plus `BG-ALIGNMENT-THM-101` are application adapters of the generic endpoint theorem. `MATH-MATRIX-PROCRUSTES-LEM-009` now covers equation (2.5)'s exact two-sign endpoint values, with the subtractive residual negated to match the established right-action convention. A fresh bounded extraction/render inspection of physical PDF page 4 / printed p. 1162 retains the same source hash. `MATH-MATRIX-SINGULAR-LEM-001`–`003` supply native matrix/Gram and trace identities, summing the first column-dimension singular values with multiplicities and true zeros. Equality of spectral sets alone is not used to infer a sum. The prior private square Gram bridge is extracted into its semantic singular-value module and generalized for the actual rectangular fitting inputs; prior public polar and Procrustes propositions/proof bodies are preserved. This local proof expansion needs no nonsingularity or nonempty-index assumption and performs no numerical SVD. The real special-orthogonal determinant constraint and generalized metric/indefinite polar decompositions remain separate.

`MATH-MATRIX-PROCRUSTES-THM-002`, `ProjectKoios.Matrix.frobenius_polar_unitary_extrema`, now formalizes Corollary 2.3's full square-complex Frobenius chain on the same physical PDF page 4 / printed p. 1162. The source PDF hash is freshly checked; the existing bounded page rendering/text is reused and the corollary is visually inspected, not reclassified as whole-paper reading. The proof takes the identity-candidate specialization of the checked Theorem 2.2 bounds/values, uses the native Gram trace to sum the identity's squared singular values, and takes nonnegative real square roots. It includes singular and empty cases and asserts neither uniqueness nor the following tall-matrix/all-unitarily-invariant-norm remarks. The Fan–Hoffman original remains unacquired, so no claim about its exact original theorem is added. These are local proof expansions, not independent expert or human source acceptance.

### Consumer contracts

The `projectkoios-optimization` contract was inspected read-only at immutable commit
`ef608716ae9f515f56406dd517c1a8b7487d3391`. Its current exact source locators were:

| SHA-256 | Owner-repository path |
|---|---|
| `7f76acfef497f4b8e0f012705c1da4861458c7b6625c95463e496ee61c5e5dc5` | `src/python/projectkoios/optimization/alignment/procrustes.py` |
| `355681584b1bf81088dd664e17b4a2e039c1d96acb22d1740f3588c3e6d01411` | `src/python/projectkoios/optimization/alignment/numpy/procrustes.py` |

The KSD immutable dependency pin was
`7ac5376bcb97e29f6927dda4d4ef714ed2e32140`; the pinned optimization contract source had SHA-256
`ad08a703628d3742fb3ee8086acf2720a48fe8c94b58b0a2e4a1cb0c5dd118e7`. KSD was inspected
read-only at local commit `4835e7bf9161729cc8f0537bcc13db083896a6ae`, three commits ahead of remote
`5aaff25b784c7d1bc079a3030a73be387dc11a0f`, in an otherwise dirty worktree. The cited paths were
unmodified and were read from immutable `HEAD` blobs:

| SHA-256 | Owner-repository path |
|---|---|
| `e0deceebb75d84304eb02f80d1734afc0cd36be611dbd741d63298e96de33240` | `python/src/ksdft2effmass/solid_state/band_frames.py` |
| `3e5124fe785cfc75d5a2bb80030e6bccf9c4bcb82ed540de9c2a4e32b57400ea` | `python/src/ksdft2effmass/solid_state/frame_alignment.py` |

These consumers use ordinary complex-unitary right action and cross matrix
`candidate_frame.magnitude.conj().T @ reference_frame.magnitude`. No overlap metric, Gram metric,
metric-unitary constraint, or complex-oblique gauge contract was found in the audited paths.
Rank-deficient runtime policy deliberately withholds an arbitrary null-space unitary completion.

### Mathlib feasibility and authority boundary

The original API search used Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`; the migrated implementation compiles against selected Mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. It uses matrix spectral decomposition, positive-semidefinite/positive-definite eigenvalue signs, cyclic trace identities, the finite unitary group, and the scoped Frobenius norm. No ready-made polar-decomposition declaration was found in the original search. Formal now constructs an exact factorization witness abstractly from every exact cross matrix through `MATH-MATRIX-POLAR-THM-001` and `BG-ALIGNMENT-THM-100`; this does not authenticate, reconstruct or certify a factorization supplied by an external numerical matrix pipeline.

The Lean result authenticates no NumPy SVD, binary64 matrix, floating numerical rank, tolerance, runtime orthonormality check, optimizer branch, null-space completion, serialization, retained artifact, or certificate. A positive-semidefinite witness proves mathematical global minimality and maximality at the negative polar minimizer. Uniqueness requires an explicit positive-definite factor and is not inferred in the rank-deficient case. The checked runtime-certificate count remains zero.

### Finite-mesh extension

`ProjectKoios/BandGauge/Alignment/FiniteMeshProcrustes.lean` is a source-neutral exact extension of
the same selected objective, not a new external scientific claim. It sums the local squared
objectives with equal weight, accepts one exact polar witness at every finite mesh point, and proves
pointwise and summed minimality. Equality with the summed minimum forces field equality only when
every local positive factor is positive definite. The exact known-inverse theorem is conditional on
pointwise frame equality and is labeled as a control rather than universal ground truth.

The matrix-unitary bridge does not assume a direct matrix-to-isometry coercion. It maps the matrix
to a Euclidean continuous linear map, proves the two unitary identities using conjugate-transpose/
adjoint compatibility, and then applies Mathlib's unitary linear-isometry equivalence. The bridge
places identity, constant, and arbitrary matrix-unitary fields into the already declared identity,
global, and complete alignment families. It authenticates no external mesh, runtime polar factor,
SVD, numerical rank, tolerance, optimizer, or serialized evidence.

### Later typed gauge-identity inspection

A later KSD handoff was inspected read-only at immutable local commit
`b47e455ba92a4b3a3b21e24cc087f7d9b7e088ee`, tree
`d3ab5b5c38bd36fdeb9bf8169c32a81a2c130d37`, on branch
`work/periodic23-rank2-ragasa-metric-extension`. The checkout was twelve commits ahead of its
configured `origin/main` and dirty in unrelated 2-D/3-D calculation, documentation, and analysis
paths. The cited paths below were unmodified and were read from immutable commit blobs:

| SHA-256 | Owner-repository path |
|---|---|
| `ccebe25afba837f40b91c7c4c9006be49fcd24a2f355e2db63edd1886233e662` | `python/src/ksdft2effmass/gauge_alignment/base.py` |
| `77f7400da43f6cd59e4b97e63a50700b7a1f7f08895c156c92d3e29ed28a451b` | `docs/architecture/v3/ksdft2effmass/scientific-operation-taxonomy.md` |
| `929b0388236cf3ad56bdbdb3ca9e3b034ee511656a9e63de5209fb00dab327ea` | `docs/architecture/v3/ksdft2effmass/periodic1d/rank2/gauge_alignment/index.md` |
| `254f8e2f54d1c8a7cb11322d742597053dbf550f12d6cc672c665235e6b12a4d` | `docs/architecture/v3/ksdft2effmass/periodic1d/rank2/gauge_alignment/scientifics.md` |
| `1fa5f00f3826d6c9d6a1a8abefa10d5d477d67564724638f1b83c9db67929c0b` | `docs/architecture/v3/ksdft2effmass/periodic1d/rank2/gauge_alignment/numerics.md` |
| `1c35738d7963f366f11fe2065ce494ef71202a0aae4e55bfc8903670d9f8e1e5` | `docs/architecture/v3/ksdft2effmass/periodic1d/rankN/band_alignment/composite/index.md` |
| `3ae8ade99c1ee47f0d203121996041307ae3446017918f197a16ca3c9de89845` | `docs/architecture/v3/ksdft2effmass/periodic1d/rankN/band_alignment/composite/scientifics.md` |
| `848835dfb799d3338b226fe4f910022094462b5283b3e03b5272401224e7fc35` | `docs/architecture/v3/ksdft2effmass/periodic1d/rankN/band_alignment/composite/numerics.md` |
| `319385f51815c6c7c949be734ef1cc823acc29798dff044f6ae80f5d59bd8927` | `docs/research/proofs/formal/theorem-catalog/PRF-05.md` |

A follow-up rank-one specialization was inspected at child commit
`b07897216f6d28aa77d4615e9e20ca812701e223`, tree
`b943efc9ab42cc0eaa5db312611997ade50209db`. The same unrelated dirty-state limitation applied;
the cited paths were again read from immutable commit blobs:

| SHA-256 | Owner-repository path |
|---|---|
| `c56aaf43e2ba0738acde6444141e653eea0257140ecc208cf32c34a8c171a94f` | `doc/sphinx/api/gauge-alignment.rst` |
| `63b44e09ff112e4986e7740f2fea4f8d7ebc7e94a3154bb5e4831f8b5ceb4fa7` | `docs/architecture/v3/ksdft2effmass/periodic1d/fourier_locality/index.md` |
| `18fc04099ca947745cc643554aeba23f6db6368e33a9eb64fabb86caf6b6d6fd` | `docs/architecture/v3/ksdft2effmass/scientific-operation-taxonomy.md` |
| `9f36c799d700369576e8eee1a9877ecfc877d4f9aa6cdb8d234f54cce09163d9` | `python/src/ksdft2effmass/periodic1d/rank1/alignment/analysis.py` |
| `871677b2b1c9b40d9ebfa4a730d8b02104c5fa39f5ea8b152fab22a0ac6b3903` | `python/src/ksdft2effmass/periodic1d/rank1/alignment/result.py` |
| `03e6382cae653df7b81717cd59781a457860abe35bd49f15c0ad5656a05423c6` | `python/tests/ksdft2effmass/periodic1d/rank1/test__rank1_capabilities.py` |

The follow-up derives the rank-one label `U(1)` from the same typed unitary-family identity while
retaining operator-trivial applicability. This agrees with the existing exact scalar boundary
`BG-FOURIER-THM-049`: unitary phase membership exists, but conjugation of a scalar represented
operator is trivial and does not create duplicate operator-locality channels.

The convention correction was then inspected at child commit
`9e1629a5656816c5e9b36b399c8691ca038e12c2`, tree
`25c4f9e739c67e5c8014ccbbcb7e7251eb9c2b4a`. The checkout was fourteen commits ahead of its
configured `origin/main` and remained dirty in unrelated calculation and model-adequacy paths; all
cited bytes were read from the immutable commit rather than the working tree:

| SHA-256 | Owner-repository path |
|---|---|
| `d16399f1b2003c27570312dc573fd01d412bcd0b48eba0fd007d61bd9c033d0d` | `doc/sphinx/api/gauge-alignment.rst` |
| `66ced572c5b921ea6923454614926f2445c68741e1905548f659aab4d6f195e6` | `docs/architecture/v3/ksdft2effmass/periodic1d/rank2/gauge_alignment/index.md` |
| `adb13c507f25e6e946a6e6661f70c261084e34deaad9204be8ad365433cb4db7` | `docs/architecture/v3/ksdft2effmass/periodic1d/rank2/gauge_alignment/scientifics.md` |
| `de8af777830306ff436f272c1de93fdc58654157120cdd48406bd47856362a38` | `docs/architecture/v3/ksdft2effmass/periodic1d/rankN/band_alignment/composite/index.md` |
| `7996734eb2288f837233f7963fd4a47631cd589fd32b047b6997b2bff52cce37` | `docs/architecture/v3/ksdft2effmass/periodic1d/rankN/band_alignment/composite/scientifics.md` |
| `84f89678dd50b23a01cec6cf30044520c8dc5d185dbf1b690f9456bedd7e3031` | `docs/architecture/v3/ksdft2effmass/scientific-operation-taxonomy.md` |
| `58978f7d9cc6befeba106e5fe249404cf85636cd40258b2ab5b8f4ec56c92a83` | `python/src/ksdft2effmass/gauge_alignment/base.py` |
| `266db3fa86a20074e6e8271c3c019e815859672809b82bd2e2ab6e4fe711f313` | `python/src/ksdft2effmass/periodic1d/rank2/gauge_alignment/analysis.py` |
| `3f5a2b7b791e9dbfe3bf2b139df564f93775725d5d2343127135ead14198f054` | `python/src/ksdft2effmass/periodic1d/rank2/gauge_alignment/result.py` |
| `f8f699a0c1d98f820f3b516a35b1f08bf74070581ac1918703f43cb673768c70` | `python/src/ksdft2effmass/periodic1d/rankN/band_alignment/composite/result/gauge_alignment.py` |
| `60d64f5147902ad77e5dd37ce99aaddcc39d4e4227bed67aa1242d9ed82029ff` | `python/src/ksdft2effmass/periodic1d/rankN/gauge_alignment/request.py` |
| `3e0bd8aebe06908b8841ddef327fc1d6b9bf36a1ed4a269c5ecb906106effaea` | `python/tests/ksdft2effmass/periodic1d/rank2/gauge_alignment/test__Periodic1DRank2GaugeAlignmentAnalyzer.py` |
| `6c7eabc9879f8062921cdb211792968b9fb0f1ce9d423fa545321122a59e1e54` | `python/tests/ksdft2effmass/periodic1d/rankN/band_alignment/composite/test__Periodic1DRankNAlignmentAnalyzer.py` |
| `f4d07deffb2e41eb8348371fc24c2f11959437020cf52e196604efeaf644e63d` | `python/tests/ksdft2effmass/test__GaugeAlignment__ownership.py` |

This correction freezes `GaugeAlignmentInnerProductConvention.EUCLIDEAN` without embedding frame
orthonormality in the label. Concrete frame and request contracts retain frame-validity ownership.
It also records that the current `Ambient × Retained` column frames admit retained-space right
actions, and that future metric-aware work must distinguish the coordinate-endomorphism law
`U⁻¹ H U` from the compressed sesquilinear-form law `Uᴴ H U` before defining an operator
transformation or objective. These owner boundaries agree with the bounded Formal layer.

The initial handoff separates the unitary group family, finite represented dimension, left/right
action label, a then-named Euclidean-orthonormal inner-product convention, ordered sample domain,
and global-versus-pointwise constraint. Formal maps these to a closed family vocabulary, a
type-derived finite cardinality, a separate action-side vocabulary, an explicit Euclidean-metric
convention that does not assert frame orthonormality, the existing sample type, and the existing
global/complete alignment families. The current column-frame equation
is already `F ↦ F U`, and `BG-ALIGNMENT-THM-005` proves the resulting compression law
`H ↦ Uᴴ H U`.

Two boundaries remain explicit. First, a retained-space left action is not conformable with the
current `Ambient × Retained` column-frame carrier without a separately typed row-frame convention;
an ambient left action would be a different operation. Second, for a nonorthonormal basis,
`Uᴴ M U = M` defines metric isometry, but a coordinate endomorphism generally transforms by
`U⁻¹ H U`, whereas a compressed sesquilinear-form matrix transforms by `Uᴴ H U`. The inspected
KSD sources now require that future contract to choose its represented object and adjoint, but they
do not choose one or define a metric-aware objective. Formal therefore records only the exact
metric-isometry predicate and does not claim a metric-aware alignment implementation, optimizer,
certificate, locality result, or scientific acceptance.

<a id="aud-src-030"></a>

## `AUD-SRC-030` — Scalar DFT and PAW primary-source acquisition

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-030` |
| Status | `provisional` |
| Source class | Literature and primary-source inspection |
| Authority | Inspected identity, bytes, locators, and stated limitations only |

The initial scalar DFT authority set was acquired on `2026-11-25` for the planned
Hohenberg--Kohn, Levy--Lieb, Kohn--Sham, orbital, and PAW sequence.  The inspected References
checkout was `/Users/eugene/repos/projectkoios-references`, branch `master`, commit
`0fac430c715939a77c1be66c46ad0bbebb49447b`; `bibliography/references.bib` was modified during
this acquisition.  The PDF files below are ignored local candidate assets.  Their matching
`AuthorYYYY.pdf` names, PDF headers, sizes, and hashes are observations only: they are not replay-
derived canonical References identities or asset authorizations.

**Working-key migration:** the operator subsequently requested `KohnSham1965` in place of
`Kohn1965`. The active bibliography entry, reading note, candidate PDF basename, and inbound
citations now use `KohnSham1965`. Historical observations below retain `Kohn1965` and
`Kohn1965.pdf` as recorded; the renamed PDF has the same SHA-256. This candidate-key change
is not a canonical References identity promotion or rights clearance.

The operator also requested `HohenbergKohn1964` in place of `Hohenberg1964`. Active bibliography,
reading-note, candidate-PDF, and citation names use `HohenbergKohn1964`; the observations below
retain the original `Hohenberg1964` spelling and filename. The PDF bytes and SHA-256 are unchanged.

| Proposed citekey | Source and acquisition locator | Local candidate observation | Formal use status |
|---|---|---|---|
| `Hohenberg1964` | P. Hohenberg and W. Kohn, “Inhomogeneous Electron Gas,” DOI `10.1103/PhysRev.136.B864`; institutional copy retrieved from `http://metal.elte.hu/~groma/mater_phys/PhysRev.136.B864.pdf` | `Hohenberg1964.pdf`; 838879 bytes; SHA-256 `d241218df9578242dd461101f369c4a7d3ed58388567897a53f2e885a1be8a97`; PDF 1.4, 8 pages | Part I §1, equations (5)--(8), is cited directly in the relevant `.lean` module and declaration docstrings for the abstract nondegenerate variational core; the adaptation does not formalize the paper's continuum hypotheses |
| `Kohn1965` | W. Kohn and L. J. Sham, “Self-Consistent Equations Including Exchange and Correlation Effects,” DOI `10.1103/PhysRev.140.A1133`; institutional copy retrieved from `http://www.lptms.universite-paris-saclay.fr/nicolas_pavloff/files/2010/03/PhysRev.140.A11331.pdf` | `Kohn1965.pdf`; 989990 bytes; SHA-256 `71df6859ee7cb1619b34d6ab87d82516735ae48a6213cc1a6f608eb81810b779`; PDF 1.3, 6 pages; image-scan equations checked against rendered page images rather than accepted from OCR alone | Section II.A, equations (2.1)--(2.2), are cited directly in `FunctionalDecomposition.lean` for the exact remainder identity; equation (2.3) is recorded only as an excluded LDA boundary; equation (2.9) is cited directly in `OccupiedOrbitals.lean` for finite pointwise density reconstruction and in `FiniteBasisDensity.lean` only for the density sum after substitution of a separately source-neutral finite basis expansion; no basis-discretization authority, functional derivative, orbital existence, effective-operator, self-consistency, or approximation claim is imported |
| `Levy1979` | M. Levy, “Universal Variational Functionals of Electron Densities, First-Order Density Matrices, and Natural Spin-Orbitals and Solution of the V-Representability Problem,” DOI `10.1073/pnas.76.12.6062`; open full text retrieved through Europe PMC, PMCID `PMC411802` | `Levy1979.pdf`; 731350 bytes; SHA-256 `996fbf157f4aefe65e946e87c21135b58d6d60903733d155a673461efb806cf4`; PDF 1.3, 4 pages | equation (5), Theorems I/II, equations (6)--(7), and proofs (8)--(21) are cited directly in `ConstrainedSearch.lean` for the abstract representable-density infimum and outer variational results; continuum state-space and attainment claims are not imported |
| `Blochl1994` | P. E. Blöchl, “Projector Augmented-Wave Method,” DOI `10.1103/PhysRevB.50.17953`; institutional copy retrieved from `https://users.wfu.edu/natalie/s11phy752/lecturenote/BlochlPhysRevB.50.17953.pdf` | `Blochl1994.pdf`; 5118150 bytes; SHA-256 `a74d1f7c884153880c8c98b36a354b0d3af1c20777231e33d6b7965ad86589f6`; PDF 1.3, 27 pages; central image-scan equations checked against rendered page images rather than accepted from OCR alone | Section II.A equations (8)--(9), Section II.B equation (11), and Section IV.A equation (30) are cited in `PAW/FiniteTransformation.lean` for supplied finite state reconstruction, operator congruence, and overlap; Section II.A equations (6)--(9) are cited in `PAW/ProjectorAugmentation.lean` for projector amplitudes, duality, the finite-rank transformation, and its reconstructed-state action; completeness and the explicit overlap expansion remain separate obligations |
| `Lieb1983` | E. H. Lieb, “Density Functionals for Coulomb Systems,” DOI `10.1002/qua.560240302`; operator-supplied publisher PDF copied read-only from `$HOME/Downloads/Lieb1983` after title and embedded DOI verification | `Lieb1983.pdf`; 1650444 bytes; SHA-256 `962140e96a0a7d189f9c1f72e37231d9457500b67b6f62e7c08322aedb1d5563`; PDF 1.3, 35 pages | Section 3, equations (3.14)--(3.15), is cited directly in `ConstrainedSearch.lean` for the infimum/domain distinction and ground-energy identity; Theorem 3.3 is named only as a separate continuum attainment result not proved by the abstract module |
| `Kresse1999` | G. Kresse and D. Joubert, “From Ultrasoft Pseudopotentials to the Projector Augmented-Wave Method,” DOI `10.1103/PhysRevB.59.1758`; operator-supplied publisher article copied read-only from `$HOME/Downloads/kresse1999.pdf` after title, author, abstract, and article-page verification | `Kresse1999.pdf`; 289506 bytes; SHA-256 `e4cd6772b96ab2318904aeaa99a0f9ac253f5d4c29719bc78be3505ed1621b28`; PDF 1.1, 18 extracted article pages | Section III.A equations (38)--(40) and the generalized Kohn--Sham equation displayed in Section III.D immediately after equation (51) are cited directly in `PAW/FiniteTransformation.lean`; the Lean theorem supplies and explicitly assumes finite transformation invertibility, and imports no ultrasoft linearization, force, dataset, numerical, or scientific-equivalence claim |

The earlier APS and Wiley access failures were not used as source substitutes.  Search results that
only cited these works, non-authoritative document-sharing pages, later reviews, and unrelated
theses were not retained.  Bibliography entries were added for all six works, but those entries and
the six local candidate files do not
establish accepted References identities, canonical citekeys, rights clearance, or publication
authority.

<a id="aud-src-031"></a>

## `AUD-SRC-031` — Located Zwiebach textbook candidate and Hermite comparison

| Field | Value |
|---|---|
| Record ID | `AUD-SRC-031` (Formal inspection record, not a literature identity) |
| Status | `candidate`; exact source bytes and equation locators inspected |
| Display metadata | Barton Zwiebach, *Mastering Quantum Mechanics: Essentials, Theory, and Applications*, The MIT Press, 2022; hardcover ISBN `9780262046138` |
| Metadata check | local title/copyright page and [official publisher record](https://mitpress.mit.edu/9780262046138/mastering-quantum-mechanics/) agree on author, title, publisher, year, and ISBN; no edition number is asserted |
| Source class | operator-supplied DLSU textbook and dated errata; read-only source inspection |
| `canonical_reference_id` | unresolved; none supplied or promoted by this pass |
| `reference_authority_id` | unresolved |
| `evidence_ids` | References/Ingestion authority IDs unresolved; local SHA-256 observations below are not substitutes |
| References inspection | repository `projectkoios-references`, branch `master`, commit `0fac430c715939a77c1be66c46ad0bbebb49447b`; `bibliography/references.bib` already dirty and left untouched; no catalog or asset promotion |
| Formal revision | development tree based at `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; Hermite source SHA-256 `136c5f1c277e26eb53242cf9d99d71df360d326ee6edab7dfeab1326d845c8ad` |

### Exact inspected assets and access boundary

| Private root alias and relative path | Exact observation |
|---|---|
| `dlsu-textbooks:ZwiebachQM2023.pdf` | 31,551,862 bytes; SHA-256 `15cc23203651b0e44d30178a7b67319c2e266e58581485dd746eded82174286e`; 810 local PDF pages; title/copyright identifies the 2022 work, not a 2023 publication |
| `dlsu-textbooks:zwiebach_errata.pdf` | 53,561 bytes; SHA-256 `dacb453718ea0b528c680e8a2382f089be583c54743208029a36b807b972dbe8`; four PDF pages; the document states last updated May 27, 2022 |

Both files were metadata-observed cloud placeholders. The operator separately authorized exporting
exactly these two files to ordinary local temporary storage before byte inspection. Source content
was not edited; provider hydration/cache metadata can change as part of that authorized operation.
No book PDF, page image, extracted source prose, private absolute root, or provider credential is
stored in Formal. Temporary exports and review images remain outside the repository. These
observations establish the inspected bytes, not canonical identity, completeness, publisher-byte
authenticity, redistribution rights, or acquisition from a public download site. The local 810-page
pagination is not equated to the publisher's 1,104-page print listing.

### Exact locators and convention delta

Equations were checked against rendered local PDF pages because text extraction omits many equation
images. Page indices below are one-based positions in the exact inspected 810-page file.

| Source locator | Local PDF page | Mathematical content and Formal comparison |
|---|---|---|
| §9.1, (9.1.1)--(9.1.7) | 195 | restoring-force oscillator and near-minimum Taylor motivation; the exposition explicitly assumes `C³` regularity, `V'(q₀)=0`, and positive curvature `V''(q₀)>0` rather than inferring positive curvature from an arbitrary minimum; this is model background, not a new formal hypothesis or model-error theorem |
| §9.1, (9.1.10)--(9.1.14) | 196 | stationary phase `Ψ(x,t) = φ(x) exp(-iEt/ℏ)` and physical-coordinate oscillator equation; `u = x_phys/L₀`, `L₀ = sqrt(ℏ/(mω))`; the dossier's real coordinate is `u`, not `x_phys` |
| §9.1, (9.1.18)--(9.1.21) | 197 | `-φ'' + u²φ = ℰφ`, with `ℰ = 2E/(ℏω)`; dividing by two gives the local dimensionless expression and eigenvalue `λ = ℰ/2` |
| §9.2, (9.2.5)--(9.2.6) | 197--198 | Gaussian-product substitution and `h'' - 2u h' + (ℰ - 1)h = 0`; at `ℰ = 2n+1`, this is the evaluated Hermite equation |
| §9.2, (9.2.26), (9.2.28)--(9.2.32) | 200 | nonnegative integer indexing; polynomial-Gaussian shape; `Eₙ = ℏω(n+1/2)`; leading polynomial coefficient `2ⁿ`; `Hₙ'' - 2uHₙ' + 2nHₙ = 0` |
| §9.2, (9.2.35)--(9.2.37) | 201 | normalized shape `Nₙ Hₙ(u) exp(-u²/2)`, restored physical coordinate, and unit physical-coordinate integral norm; the legacy function omits `Nₙ` and proves no such normalization |
| §9.2, (9.2.39)--(9.2.40) | 201 | ground-state Gaussian and its physical normalization; used as textbook context for a finite-width probability density, not as a newly exported Legacy-module normalization theorem |
| local dated errata, correction entry for print p.248, (9.4.17) | errata PDF page 2, repeated in date ordering on page 3 | adds an intermediate commutator step for exposition; outside the two present calculus proofs; no correction to the cited §9.1/§9.2 equations is listed in this particular dated file, without claiming the file is current or exhaustive |

The energy factor is substantive: the local eigenvalue `n+1/2` is **half** the book's `ℰ = 2n+1`.
The polynomial leading-coefficient convention is not wavefunction unit-norm normalization. The
legacy real pointwise function is not thereby identified with Physlib's normalized physical
`Q.eigenstate` or with a selected-closure-domain vector.

### Candidate declaration links

| `formal_statement_id` | `source_locator` | `relation` | Boundary |
|---|---|---|---|
| `QHO-HERMITE-THM-001` and evaluated `QHO-HERMITE-LEM-006` | §9.2, (9.2.31)--(9.2.32), PDF page 200 of the hashed book | `compares-with` | the formal principal result is a real-polynomial identity; the book displays its evaluated ODE in the physicists' convention; no complete governed crosswalk is asserted |
| `QHO-HERMITE-THM-002` | §9.1, (9.1.18)--(9.1.21), and §9.2, (9.2.28)--(9.2.37), PDF pages 197 and 200--201 | `compares-with` | coordinate rename and factor-of-two energy translation are explicit; no normalization, physical-scale eigenstate identification, spectrum-exhaustion, operator-domain, or scientific-applicability claim is imported |

The independently checked `QHO-HERMITE-LEM-012` remains an identity with the pinned Physlib
polynomial, not a machine-level identification with a textbook object. The source and dossiers now
provide a located textbook comparison instead of an unverified locator placeholder. References-owned
canonical identity and authority/evidence binding remain open, so this is not a completed external
literature crosswalk or a publication/scientific-validation claim.

The science-first dossier revision uses those model-background passages to explain why the exact
quadratic potential is selected, what its length/energy scales and spatial probabilities mean, and
why it is a controlled reference for finite-basis work. It states a nondegenerate minimum explicitly,
keeps the neglected anharmonic remainder separate from the exact oscillator model, and distinguishes
polynomial leading-coefficient normalization from wavefunction probability normalization. Textbook
level spacings do not establish probe coupling or transition selection rules, and no experimental,
material-model, numerical-solver, or Kohn--Sham-basis validation follows. The principal statements
and complete mathematical proof blocks are unchanged by this presentation revision.

The two `.tex` dossiers now obtain their bibliographic citations from
`proofs/QuantumMechanics/HarmonicOscillator/harmonic-oscillator-sources.bib` and use point-of-use
`biblatex` source footnotes. That file is a non-authoritative display projection of the verified
book metadata, dated errata observation, and pinned public software/source records. Its local
LaTeX labels are not accepted References citekeys or cross-repository work IDs. The private
textbook, source prose, and absolute asset roots are not embedded in it; the References catalog
and its pre-existing dirty bibliography are not modified. Exact observations and closed crosswalk
relations remain in this owning audit record rather than being replaced by a citation key.

The later equation-attribution correction explicitly displays the central textbook equations in the
scientific narrative with `Z`-prefixed source numbers, distinct from local derivation numbering.
These include the physical/unit-free Schrödinger equations, length and energy conventions,
Gaussian substitution, reduced Hermite equation, integer indexing, physical energies,
Hermite--Gaussian shape, stationary phase, physical-coordinate norm condition, and the normalization
part of the ground-state formula. Ordinary derivatives are typeset with upright differential symbols.
The dossiers mark their own residual factorization, factor-of-two rewrite, combined time-dependent
mode, probability density, and change-of-variables calculation as local derivations. The formal
polynomial recurrence is sourced to the preserved construction/pinned Physlib bridge, not relabeled
as a quoted Zwiebach equation. This presentation correction does not change the governed relation
or supply missing canonical authority.

## `AUD-SRC-032` — Kohn–Sham local equations and actual operator binding

This extends the **formal coverage**, not the source identity, of `AUD-SRC-030`.
The source remains Kohn and Sham, Physical Review 140, A1133–A1138 (1965),
DOI `10.1103/PhysRev.140.A1133`, the six-page institutional scan whose SHA-256 is
`71df6859ee7cb1619b34d6ab87d82516735ae48a6213cc1a6f608eb81810b779`.
No new PDF acquisition, publisher-byte authentication, asset export, or owner-repository mutation
was performed. The cached image of PDF page 2, printed A1134, was visually rechecked for
(2.4)–(2.10), rather than trusting its OCR equations. The inspected image's SHA-256 is
`a39989c52bd3a73c371ef686a915529d9d795e345eeaadc4d59db572ce90ec67`.
The earlier inspection remains the locator evidence for (2.1)–(2.3).

| Source location | Formal relation and exact limit |
|---|---|
| II.A (2.3), p. A1133, and (2.7), p. A1134 | `DFT-KS-LDA-DEF-001/002/005` implement the chosen local energy and ordinary chemical-potential derivative; `LEM-001/002/007` prove the product rule and local integral directional derivative under explicit differentiability, measurability, and domination hypotheses; the approximation is not equated with the existing exact XC remainder |
| (2.4), p. A1134 | `DFT-KS-LDA-LEM-008` proves particle-number integral preservation along integrable zero-mass directions; nonnegative-path admissibility is not inferred |
| (2.6)–(2.8), p. A1134 | explicit inverse-distance Hartree/effective potentials, a.e. congruence, actual Schwartz-core partial operator, intersection domain, measurable-real-potential symmetry, and a.e. atomic differential action; no general-density Coulomb finiteness or ESA theorem |
| (2.8)–(2.9), p. A1134 | conditional Physlib `QuantumSystem.mkESA` selects exactly the closure; the supplied solution predicate states normalized orthogonal closure-domain orbitals and the existing occupied density; particle count is proved, not solution existence, lowest-level filling, variational equivalence, or SCF convergence |
| (2.10), p. A1134 | exact double-counting algebra under a separately supplied spectral band-sum identity and the stated local-integrand integrability conditions; no derivation of that spectral identity or physical energy finiteness is asserted |
| local consequence of the core operator, not a paper formula | `DFT-KS-MATRIX-DEF-001`–`003` and `LEM-001`–`006` construct actual Hamiltonian/overlap matrices on domain-admissible trial functions and prove the generalized matrix/weak equation equivalence; the source is not credited with a basis-discretization prescription or convergence theorem |

The working convention is Hartree atomic units for electronic coordinates and energies. The code
cancels the native upstream momentum factor explicitly, without redefining `Constants.ℏ`,
introducing a competing units catalog, or making a calibrated SI-to-atomic conversion claim.
The real-function choice of the local gas input and its ordinary differentiability are explicit;
no vacuum-point regularity or physical validity follows from the function type.

The complete coverage and remaining obligations are in
[`kohn-sham-1965.md`](../api-maps/kohn-sham-1965.md). In particular, the full constrained Euler
equation (2.5), the physical noninteracting kinetic functional, later gradient/nonlocal/thermal/spin
sections, and appendix accuracy claims are not completed. These source-specific additions do not
alter the narrower scope of the earlier exact-remainder and density families. DOI/display metadata
does not supply unresolved References-owned canonical identity or authority/evidence bindings.

<a id="aud-src-033"></a>

## `AUD-SRC-033` — Located references for the KS variational proof targets

This is a **Formal source-inspection/planning record**, not a canonical literature identity or a
new theorem-status record. The next targets are Hartree first variation, actual orbital kinetic
energy, orthonormal-constrained stationarity/canonicalization, and the orbital band-sum identity.
Their exact obligation map is in
[`kohn-sham-1965.md`, §6](../api-maps/kohn-sham-1965.md#6-reference-targets-for-the-next-variational-milestone).

The primary target remains Kohn–Sham (1965), II.A (2.1)–(2.10), printed pp. A1133–A1134,
PDF pages 1–2 of the six-page scan identified in `AUD-SRC-030/032`. Its existing candidate
`Kohn1965.pdf` was checked against the recorded SHA-256 and left unchanged. Two supporting
journal PDFs were downloaded from Numdam and, under the operator's explicit instruction, copied
without overwrite into the References repository's existing ignored `.koios/candidate-assets/`
folder. Their observed basenames are **noncanonical candidate filenames**, not accepted citekeys.

| Display source | Retrieval locator and exact local observation | Target locators |
|---|---|---|
| Arnaud Anantharaman and Eric Cancès, *Existence of minimizers for Kohn–Sham models in quantum chemistry*, Ann. Inst. H. Poincaré Anal. Non Linéaire 26(6), 2425–2455 (2009), DOI `10.1016/j.anihpc.2009.06.003` | [Numdam article](https://www.numdam.org/item/AIHPC_2009__26_6_2425_0/), [PDF](https://www.numdam.org/item/10.1016/j.anihpc.2009.06.003.pdf); `AnantharamanCances2009.pdf`, 394236 bytes, 31 PDF pages; SHA-256 `0fd44223e0b699f933db4a6a2fb543f0168e7afd3a4d6626bee0a9d5322a8c7b` | §2.2 (13)–(17), pp. 2429–2430 (PDF 5–6); unnumbered Coulomb energy immediately before (15), p. 2430; §3 (25)–(28), pp. 2432–2433 (PDF 8–9); §4.1 Lemma 2, (41)–(42) and proof, pp. 2435–2436 (PDF 11–12) |
| Eric Cancès, Rachida Chakir and Yvon Maday, *Numerical analysis of the planewave discretization of some orbital-free and Kohn-Sham models*, ESAIM: M2AN 46(2), 341–388 (2012), DOI `10.1051/m2an/2011038` | [Numdam article](https://www.numdam.org/item/M2AN_2012__46_2_341_0/), [PDF](https://www.numdam.org/item/10.1051/m2an/2011038.pdf); `CancesChakirMaday2012.pdf`, 1150960 bytes, 48 PDF pages; SHA-256 `1eb1bd248ba42a591d063b0d2beab32df20c66cf7be12af3e79bc003126cae78` | isolated-space (1.3), p. 342 (PDF 2), and (1.4)–(1.5), p. 343 (PDF 3); periodic model (4.1)–(4.8), pp. 361–362 (PDF 21–22); weak energy derivative and multiplier equations (4.9)–(4.11), p. 363 (PDF 23); invariance/canonicalization (4.16)–(4.17) and Remark 4.1, p. 364 (PDF 24) |

PDF title/author/DOI/volume metadata agree with the Numdam records; the Anantharaman–Cancès
metadata also agrees with the [journal record](https://ems.press/journals/aihpc/articles/4077957).
The second article's volume year is 2012; its 2011 online/copyright dates are not substituted for
that year. Central Coulomb/kinetic and multiplier/canonicalization formulas were checked against
rendered PDF pages, including Anantharaman–Cancès PDF pages 6 and 11 and Cancès–Chakir–Maday
PDF pages 23–24, rather than relying only on extraction. These are observations of the downloaded
journal reproductions, not publisher-byte authentication or redistribution clearance.

### Planned relations and assumption deltas

- Kohn–Sham (2.1), (2.5)–(2.6) and the isolated-space Coulomb form motivate a **local derivation**
  of the Hartree derivative, not a claim that those sources state our proposed Lean lemma verbatim.
  Fubini/product-integrability and any admissible-density finiteness bounds must be proved or
  retained explicitly. The later Coulomb estimate is not automatically a local Lean result.
- Anantharaman–Cancès provide mathematical support for the Sobolev/orbital formulation. Their
  pure, Slater-restricted, and ensemble kinetic functionals are distinguished in §2.2. Their later
  closed-shell model has a factor two in the density. Theorem 1's extended-LDA existence result
  has specific charge/functional hypotheses; it is not adopted for arbitrary supplied KS data.
- The multiplier/canonicalization target **adapts** the real periodic argument of
  Cancès–Chakir–Maday to the intended complex isolated-space local model. Their real orthogonal
  rotations, paired occupations, periodic Coulomb kernel, pseudopotential/core terms, weak
  `H⁻¹` derivative, and stronger regularity assumptions cannot be silently transferred. Hermitian
  multipliers, fixed complex unitary rotations, occupation factors, and the form-to-operator-domain
  bridge remain local proof obligations. Remark 4.1 does not grant lowest-level filling merely
  from canonicalization, and numerical convergence theorems are outside this target.
- The band-sum target is a local derivation from the primary paper's (2.8)–(2.10), with actual
  orbital/form/domain/integrability hypotheses. It is not inferred from a citation or from the
  existing scalar band-balance premise.

Pinned Mathlib source inspection confirmed `MeasureTheory.integral_prod` and
`MeasureTheory.integral_integral_swap`, real-parameter inner-product differentiation, and the
finite Hermitian matrix diagonalization APIs named in the target map. This changes no dependency,
Lean declaration, proof status, or axiom claim and requires no new Lean compilation.

The inspected References checkout remains branch `master` at
`0fac430c715939a77c1be66c46ad0bbebb49447b`. Only the explicitly requested ignored candidate
PDF assets were added there; the pre-existing modified `bibliography/references.bib` was
byte-preserved, tracked status was unchanged, and no catalog, identity/asset-acceptance decision,
canonical bibliography, commit, or push was performed. Canonical reference and authority/evidence
IDs are **unresolved in this Formal linkage**. No completed governed crosswalk or scientific
validation follows from these located targets.

<a id="aud-src-034"></a>

## `AUD-SRC-034` — Hohenberg–Kohn shared-eigenstate support

This is a bounded conditional reduction of the shared-state argument in Hohenberg and Kohn,
*Inhomogeneous Electron Gas*, Physical Review 136(3B), B864–B871 (1964),
DOI `10.1103/PhysRev.136.B864`. The exact locator is Part I, §1, B865/PDF2: the assertion that
one ground-state wavefunction cannot solve two scalar-potential Schrödinger problems unless
the potentials differ by a constant, immediately before the strict variational inequalities.
The response-kernel/partial-summation expressions are not inputs to this milestone.

The References-owned candidate now has the working basename `HohenbergKohn1964.pdf`, 838879
bytes, SHA-256 `d241218df9578242dd461101f369c4a7d3ed58388567897a53f2e885a1be8a97`, unchanged
from the historical `Hohenberg1964.pdf` observation in `AUD-SRC-030`. The relevant rendered source
page was inspected, and the current candidate's local/non-symlink/non-placeholder metadata and
hash were checked before this linkage. No source PDF, image, private asset root, or copied prose
was added to Formal.

| Layer | Formal role | Exact boundary |
|---|---|---|
| `MEASURE-SEPARATED-LEM-001`–`003` | source-neutral finite-product a.e. rigidity and count-times-shift identity | Mathlib product measures and a.e. sections; positive coordinate count in rigidity; no integral of the summand |
| `QM-SHARED-EIGENSTATE-LEM-001`–`003` | common-domain partial-sum cancellation and a.e. potential-difference recovery | actual Physlib maximal multiplication, supplied real eigenvalue equations, and explicit a.e. nonvanishing; no concrete differential, closure, self-adjointness or unique-continuation theorem |
| `DFT-HK-SHARED-LEM-001/002` | conditional adaptation of the source's shared-state step to separated one-body potentials | supplied quasi-measure-preserving coordinates and a.e. separated-potential action; one-body equality is a.e.; exact energy shift is coordinate count times the same witness |

These are eight supporting lemmas, not a new principal HK theorem. The old
`DFT-HK-THM-001` and its model-wide pointwise shared-ground-state hypothesis are unchanged.
The new lemmas concern supplied eigenstates, so ground-state existence/nondegeneracy, a physical
phase quotient, density-energy pairing, a concrete many-electron/Coulomb realization, canonical
configuration coordinates, nonvanishing from unique continuation, and any a.e.-to-pointwise
upgrade remain separate obligations. See the
[proof and API map](../api-maps/hohenberg-kohn-shared-eigenstate.md).

Read-only source owner: References branch `master`, commit
`0fac430c715939a77c1be66c46ad0bbebb49447b`; the pre-existing modified
`bibliography/references.bib` and ignored candidate assets were not mutated. The dirty-state
observation covers ordinary tracked/untracked status, not an exhaustive ignored-file audit.
Canonical reference, authority, evidence, and statement-revision bindings remain unresolved;
this record is not References acceptance, a completed governed publication crosswalk, or a
scientific-validation claim.

<a id="aud-src-035"></a>

## `AUD-SRC-035` — original HK1964 proof-method implementation

The operator selected `DensityFunctionalTheory/HohenbergKohn1964/` for the paper-specific leaves
and authorized using the original paper's proof techniques. The exact source is Hohenberg and Kohn,
*Inhomogeneous Electron Gas*, Physical Review 136(3B), B864–B871 (1964),
DOI `10.1103/PhysRev.136.B864`. Part I §§1–2, B865/PDF2, is the bounded mathematical scope:

- the shared-state assertion immediately before the strict inequalities, and equations (5)–(8);
- the associated-ground-state internal functional and density energy, equations (9)–(10);
- fixed particle number and trial-state variational comparison, equations (11)–(13);
- footnote 12's unresolved general potential-representability question.

The source page, the private agent-proofread transcript and the source-account note were read.
The candidate scan remains 838879 bytes, SHA-256
`d241218df9578242dd461101f369c4a7d3ed58388567897a53f2e885a1be8a97`. Metadata/file-type and
hash checks were local and bounded; no publisher-page verification, human transcript acceptance
or canonical reference acceptance is inferred. The operator separately requested ignored private
reading snapshots inside Formal. They are not tracked assets or publication inputs, and no PDF,
source image or full-transcript asset was added to the tracked module/dossier surface.

| Source role | Formal declarations | Deliberate assumption/presentation delta |
|---|---|---|
| shared-state assertion and reductio, Part I §1 | `DFT-HK1964-THM-001`, `LEM-001`, with existing shared-state and strict-variational helpers | actual partial-map eigenstates with eigenvalues bound to model energies; explicit domains, coordinate/action binding, positive coordinate count and a.e. nonvanishing; a.e. potential conclusion, not a full pointwise Coulomb theorem |
| density's associated ground state and universal functional, Part I §2 | `DFT-HK1964-DEF-001`–`006`, `LEM-002`–`006` | strict ground states in the supplied carrier define the nondegenerate v-representable subtype; witness independence is proved; no infimum or arbitrary-density representability |
| trial-state comparison and minimum, Part I §2 | `DFT-HK1964-LEM-007`–`009`, `THM-002` | Rayleigh–Ritz is supplied as a state minimum; strictness explicitly requires different density; physical ray, fixed-number, density and finite energy-pairing realization remain external |

The analytic realization obligations are not additional results proved in the paper. The article
states its physical setting and formal energy/density expressions but does not develop the detailed
function-space/domain/phase construction or a unique-continuation proof. This implementation
exposes those inputs while retaining the source reductio and associated-state construction. The
older `DFT-HK-THM-001`, its pointwise model-wide premise and the separate Levy–Lieb construction
are preserved, not relabeled or silently substituted.

The [source-method map](../api-maps/hohenberg-kohn-1964.md) gives proofs, adopted APIs, complete
conditional proof companions and remaining gates. References was inspected read-only on `master`
at `0fac430c715939a77c1be66c46ad0bbebb49447b`; the existing modified bibliography and ignored
candidate assets were not changed. Ordinary tracked/untracked status was observed; ignored owner
state was not exhaustively audited. Canonical reference, authority, evidence and statement-revision
bindings remain unresolved, so the proposed `adapts` relations are not completed governed
crosswalks. No publication, redistribution or scientific-validation claim follows from this record.

<a id="aud-src-036"></a>

## `AUD-SRC-036` — Garrigue corrected scalar-UCP assumption and library map

| Field | Observation and authority boundary |
|---|---|
| Status | `provisional`: operator-authorized target selection and library inspection, not a theorem implementation |
| Source class | Corrected primary literature, private owner-projected reading aids, and pinned library source |
| Mathematical source | Louis Garrigue, *Unique continuation for many-body Schrödinger operators and the Hohenberg-Kohn theorem*, Mathematical Physics, Analysis and Geometry 21, 27 (2018), DOI `10.1007/s11040-018-9287-z`; selected corrected `arXiv:1804.07564v7`, submitted 29 January 2019 |
| Selected bytes | `Garrigue2018-arxiv-v7-corrected.pdf`, 179967 bytes, SHA-256 `c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`; explicit local regular-file/symlink/placeholder and hash checks; no publisher-typeset identity inferred |
| Exact source locators | Theorem 1.1 and equations (1)–(2), pp. 2–3; Corollary 1.2 and equations (3)–(5), p. 3; Theorem 1.3 and proof, p. 4; Proposition 2.1 and Lemma 2.2, pp. 5–6; equations (7)–(8) and correction footnote 1, pp. 6–7; absorption/propagation, pp. 7–8; §3 and equation (9), pp. 8–9 |
| First selected target | Scalar photon-free `d = 3`, positive particle count, fixed repulsive Coulomb interaction, external `L^(5/2) + L∞` potential, nonzero `L²` distributional eigenfunction with `H²loc` regularity; intended a.e. nonvanishing; no declaration exists yet |
| Source delta | Fixed dimension, interaction and exponent, with global potential/state conditions narrower than the source's local theorem; source kinetic convention `−Δ`; local Sobolev/weak-equation encoding and physical eigenstate transfer remain to be proved |
| Source ambiguity | Printed `p > max(2d/3)` versus `p > max(2d/3, 2)` preserved; both give `p > 2` in dimension three. The strict truncation partition in §3 needs an explicitly complete partition in an independent proof, not silent alteration of the source account |
| Imported mathematical dependency | Corrected equation (8) is attributed by the paper to its sequel [8, Corollary 1.2], `arXiv:1901.03207`; this pass did not inspect the sequel's proof or establish its reuse as a checked theorem |
| Pinned libraries | Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`; Lean 4.36.0; detached tracked-clean library checkouts; no dependency change |
| Formal use | [Assumption-to-library map](../api-maps/garrigue-2018-scalar-ucp.md): actual distributional/Sobolev/cutoff/measure APIs, five compiler-checked scratch contracts, and explicit remaining fractional/Carleman/domain obligations |

The source-projected note and agent-proofread draft transcript are References/Obsidian-owned
reading aids, not canonical mathematical or bibliography authority. References was inspected
read-only on `master` at `0fac430c715939a77c1be66c46ad0bbebb49447b`, with its pre-existing
modified `bibliography/references.bib` retained. Notes has no Git identity; exact selected PDF
bytes and version, rather than an invented Notes commit, identify the primary source. Ordinary
tracked/untracked owner state was compared; ignored owner state was not exhaustively audited.
Human transcript acceptance, canonical reference/authority/evidence identifiers and a bound formal
statement revision remain unresolved. This is not a completed `formalizes` or `adapts` crosswalk.

The separate inspection reference is Csirik2026b, *Unique continuation for the Pauli–Fierz
Hamiltonian*, `arXiv:2611.23062v1`, PDF SHA-256
`11f1881fbee5e417e6db820439c1633a9a70acc09beaeea8700c526041c6906c`, and its linked public code
`xyzw/pf_ucp` at commit `410eddcde2c9d2ca326649be46898f53dd4ebba1`. The public pinned source was
previously read in an isolated temporary snapshot; unpublished upstream state is unobservable.
Relevant inspected paths include `lean/PfHk/PhysicalGroundStateUCP.lean`,
`lean/PfHk/PhysicalUCPBackgrounds.lean`, and
`lean/GptLean/PhysicalElectronicVacuumGraph.lean`. They contain a genuine source proof chain and
vacuum-embedding ingredients, but explicit analytic backgrounds remain and a scalar specialization
onto the adopted carriers was not checked. No applicable license or permission covering both PF
and GptLean has been established. No such code is copied into Formal, translated, imported or
compiled by this pass, and no author contact occurred.

The scratch importer compiled against only the existing adopted dependencies and the Koios
shared-eigenstate neighborhood; no dependency build was requested. Its five scratch contracts
reported only the standard Lean axioms; no public Lean
module, stable declaration ID, proof dossier or theorem status was introduced. The map explicitly
retains the distinction between an available classical Sobolev inequality and the missing
fractional estimate, between a distribution constructor and its local-integrability prerequisites,
and between the existing strict HK1964 theorem and Garrigue's non-strict common-ground-state step.
No full UCP/HK, upstream verification, source correction, publication, redistribution, canonical
promotion or scientific-validation claim follows from this inspection record.

<a id="aud-src-046"></a>
## `AUD-SRC-046` — Garrigue's cited UCP sources: bounded intake and version crosswalk

| Field | Observation and authority boundary |
|---|---|
| Status | `candidate`: operator-selected mathematical proof sources; partial source inspection, not closed source audit, theorem adoption or source acceptance |
| Scope | Georgescu [9], de Figueiredo–Gossez [3, Proposition 3], Garrigue's distinct sequel [8, Corollary 1.2], Reed–Simon IV [26], as cited in corrected Garrigue2018 v7 |
| Formal identity | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; 756-file baseline; all owned Lean bytes remain at tree `6b9dd679bed9bb8a5ffa685aee7aa17e2d8d1ec5757d0122e5af6fb54b3d1e3b` |
| Private workspace | `/private/tmp/projectkoios-ucp-source-chain.RX9GqWOb/`; only this local root receives reading bytes and evidence; source-owner repositories are read-only |
| Governing choice | follow the corrected paper's cited argument, not an alternative UCP route, an assumed endpoint package, a PF specialization or a new Sobolev/operator framework |
| Source authority | References still owns identity, asset selection and rights; Ingestion owns processing; no canonical citekey/year, accepted CleanTranscript, manuscript-use or redistribution authority is established |

### Acquired sequel variants and exact numbering

L. Garrigue, *Unique continuation for many-body Schrödinger operators and the Hohenberg-Kohn
theorem. II. The Pauli Hamiltonian*, arXiv:1901.03207, is **not** a revision of the 2018 work.
The published identity is Documenta Mathematica 25 (2020), 869–898, DOI `10.4171/DM/765`.
The historical v1 and later v3 are compared rather than silently attributing a 2024 revision to
the corrected main paper of January 2019. No formal source-selection or canonical identity
promotion follows merely from downloading the later variant.

| Candidate bytes | Size | SHA-256 | Observed statement/proof locator |
|---|---:|---|---|
| `GarriguePauli-arxiv-v1.pdf`, explicit arXiv:1901.03207v1, 10 January 2019 | 271382 | `f57376fcc08ea16145a6edc9ccb5a63d117a044663f3c7bab72345a45d2cf97c` | 21 pages; Theorem 1.1 p. 3, Corollary 1.2 p. 4, §§2.1–2.2 pp. 10–13 |
| `GarriguePauli-published.pdf`, EMS Press public article PDF | 314650 | `e0e4d7df30c4620213af7f4932c97d11bf34e38b87ab762e359c2bf2c013c8a7` | 30 pages; Theorem **2.1** p. 872, Corollary **2.2** p. 873, §§3.1–3.2 pp. 880–884 |
| `GarriguePauli-arxiv-v3.pdf`, explicit arXiv:1901.03207v3, 5 July 2024 | 317298 | `c5d312ea7a2a26057e21635cdbab01a96acfabbb6fbba67e67182e0088ec410e` | 26 pages; Theorem 1.1 p. 3, Corollary 1.2 p. 5, §§2.1–2.2 pp. 10–14 |

Public locators are `https://arxiv.org/pdf/1901.03207v1`,
`https://arxiv.org/pdf/1901.03207v3`, and
`https://ems.press/content/serial-article-files/26545`. DOI/URL identity alone does not pin bytes;
the private size/hash observations do. The EMS landing page labels the article open access;
arXiv v3 links its nonexclusive distribution licence. Neither observation is treated as a broad
redistribution licence or permission to copy source pages into Formal.

The References-owned acquisition API was used read-only with one explicitly local private root.
Three schema-4 manifests are parsed, canonically replayed and verified against the source bytes.
`GarriguePauliPending` is a proposed **noncanonical** label, not an accepted work key; rights remain
`not-assessed`, identity remains `unaccepted-candidate`, and manuscript status remains `not-assessed`.
The verified manifest identities are respectively:

- v1: `acquisition-manifest:sha256:9ad28494af9ef45c6dd438ff45fbe84012da61f50041b937e3c08455de789ed6`;
- published: `acquisition-manifest:sha256:aafbd03e4455a1e319d095b45d29f391de8f3e10938c503938c97a3d19653420`;
- v3: `acquisition-manifest:sha256:a5be24119baf779b5021a34d7c1ac125db41fad99fa1c408a383bb8af37684a5`.

Native PDF text and page images are private machine reading aids, not accepted transcripts.
Selected statement/proof pages were visually inspected; this is not a full 21/30/26-page proofread
or independent expert validation. v1 allows δ > 0 with an unspecified κ_(δ,n); the published/v3
statements use 0 < δ ≤ 1 with squared-norm coefficient κ_n δ^(-5/2). The v1 corollary proof fixes
α = 1 despite its theorem's 0 < α ≤ 1/2; the published/v3 proofs instead fix α = 1/2. The theorem's
B_(1/2) weight/test domain versus the corollary's printed B1 also remains an explicit check.
No silent correction, proved scaling equivalence or full unrestricted-parameter Carleman claim is made.

The inspected proof supplies a concrete dependency list: log-spherical Laplacian and measure
transport, conjugation and symmetric/skew commutator calculations, actual guarded integration by
parts, large-τ absorption, logarithmic weight estimates, fractional Hardy and Fourier/Hölder
interpolation. The exact Hardy constant/powers/range and “≤ 1” qualifier must be checked against
Herbst, Beckner and Yafaev (v3 [19], [3], [65]); those proofs were not inspected here. Printed
intermediate algebra, adjoints, coordinate measures and Cartesian substitutions are not axioms
or checked identities. The scalar specialization required by Garrigue2018 still needs the
nonnegative-gradient omission, square root, parameter map and Fourier-normalization calculations.
These source issues limit implementation readiness; this record does not adjudicate the full
source theorem or claim it false.

### Georgescu: original scans, terminology and date discrepancy

ETH E-Periodica's matching article record is
`https://www.e-periodica.ch/view/hpa-001/1979/52/661`, archive DOI `10.5169/seals-115047`.
Its public IIIF article manifest provides **sixteen scans**, printed pp. 655–670; their individual
URLs, byte sizes and SHA-256 values are recorded in private `image-observations.json`. The manifest
labels the source In Copyright and supplies ETH Library attribution. Private reading is not
redistribution permission. All sixteen pages were machine-OCRed; only selected pages were
visually checked, and no OCR transcript is accepted or copied into Formal.

The direct archive PDF endpoint returned a 6156-byte two-page crawler stub, SHA-256
`647eb223ebce259b7a61f9ee0776a89ebc3359f535eb4a8871fb47e741ad528a`. It was **rejected as the
paper**, despite its valid PDF header. The official public viewer scans—not an access-control
bypass or an invented publisher PDF—supply the actual reading asset. This illustrates why a
successful byte-acquisition check does not accept a bibliographic/content identity.

The scan prints volume 52 (1979) and 19 December 1979 on p. 655; Garrigue's bibliography says
1980. The discrepancy is retained rather than rewriting old receipts or deciding a canonical year.
Selected inspected locations: §1 pp. 655–656, Lemma 1 p. 657, and §3 Theorem 2/proof pp. 662–663.
The method passes from a weighted estimate to local vanishing and ball-boundary propagation under
actual multiplier smallness. Its Lemma 1 credits Hörmander, *Linear Partial Differential Operators*
(1963), Theorem 8.9.1. Georgescu's terminology distinguishes open-set continuation from a weaker
compact-support property. Those labels must not be equated with Garrigue's positive-measure/strong
endpoint or used to substitute Georgescu's theorem for the corrected argument.

### Still unavailable: de Figueiredo–Gossez and Reed–Simon IV

The original de Figueiredo–Gossez work is CPDE 17 (1992), 339–346, DOI
`10.1080/03605309208820844`. Crossref metadata and the publisher link were inspected; the
publisher endpoint denied access. Springer supplies a subscription reprint at DOI
`10.1007/978-3-319-02856-9_24`, *Selected Papers*, pp. 361–368, with online publication in 2014,
original copyright/citation year 1992, and a “Gossezt” display. Only preview/metadata/references
were read; no full proof was obtained. The reprint is not assigned the original page numbers.
Garrigue's adaptation of Proposition 3 to the weaker relative form bound remains to be verified
against the original proof, not inferred from a title, metadata record or secondary paraphrase.

Reed–Simon IV (Academic Press, 1978) has a bibliographic candidate at ISBN `9780125850049`,
but no verified relevant book pages. Garrigue's [26] supplies no theorem number; XIII.57 remains
only a third-party search lead, not an accepted locator or a theorem whose hypotheses were checked.
Lawful copies or explicitly authorized local source paths are needed for these remaining inspections.
No institutional login, purchase, paywall/access-control bypass or author/reviewer contact occurred.

### Formal-use and validation boundary

The [active source map, section 17](../api-maps/garrigue-2018-scalar-ucp.md#17-cited-proof-sources-and-version-sensitive-intake)
records this partial chain. The main paper's Lemma 2.2 remains the source of the existing
first-order cutoff/energy work. Its proof is not replaced by the sequel's magnetic/system theorem.
New Lean work was paused; no declaration, assumption, proof token, ID, axiom report, carrier,
package root or pin changed. Original HK1964 and both generic HK interfaces remain unchanged.
Existing `AUD-SRC-036` records the earlier uninspected-sequel boundary truthfully at its own tree;
this appended inspection does not rewrite it. All full UCP/Carleman, source acceptance, mathematical
repair and scientific-validation claims remain unmade. Source-only preservation and link/asset
checks are recorded in `AUD-VAL-153`.

<a id="aud-src-047"></a>
## `AUD-SRC-047` — Operator-supplied originals and inspected UCP proof mechanisms

| Field | Observation and authority boundary |
|---|---|
| Status | `candidate`: the two former missing-source access limits are resolved; source/assumption inspection, not theorem adoption, canonical identity or transcript acceptance |
| Scope | de Figueiredo–Gossez's original Proposition 3 and proof; Reed–Simon IV's relevant continuation statements and propagation proof, for corrected Garrigue2018's selected cited route |
| Formal identity | branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; owned Lean tree remains `6b9dd679bed9bb8a5ffa685aee7aa17e2d8d1ec5757d0122e5af6fb54b3d1e3b` |
| Private workspace | `/private/tmp/projectkoios-ucp-local-sources.EqrxejFI/`; the operator supplied the book path and identified the article in Downloads; only these two original regular local PDFs are read |
| Owner boundaries | References-owned acquisition APIs and Ingestion-owned processing APIs run read-only against their owner repositories; originals and recorded owner states are preserved; no canonical/reference/rights promotion or accepted CleanTranscript |

### Supplied bytes and bounded processing evidence

| Operator-supplied copy | Bytes/pages | SHA-256 | Inspected identity and coverage |
|---|---|---|---|
| `defigueiredo1992.pdf` | 249832 / 9 | `fc611199f634c09863ffc945023fe8fa4704485654cd80b8e82ef34ba1f3780b` | provider cover plus all eight original article pages, printed 339–346; DOI `10.1080/03605309208820844`; all nine PDF pages visually inspected |
| `analysis-of-operators_compress.pdf` | 9348680 / 404 | `fbc80fb83f5f0b2c32c7c7c2b8b912975268645a77e8fe5bf2ee1340fba1271f` | title/copyright identify Volume IV, *Analysis of Operators*, ©1978, ISBN 0-12-585004-2; selected pages only, not a full-book proofread or certified first printing |

The cover's later online/digitization date is not a new publication year for the original
1992 article. The selected-paper reprint in `AUD-SRC-046` remains a different asset/locator.
The book's copyright date likewise does not certify its exact printing. Neither copy is a
cloud placeholder. Original byte hash, size, mode, inode, device, mtime and flags are preserved.
Private staged copies are mode 0400 beneath a private local root.

A two-entry schema-4 acquisition manifest is created, round-tripped and verified through the
References-owned API, with immutable identity
`acquisition-manifest:sha256:8b56ec672ecefbd8f17b440c4a0a4c2fb65d2c894a58bd32a7e315f1f92a5e57`.
The native `acquisition-v1` profile retains tighter 20 MB file/total, two-file/two-row limits.
`DeFigueiredoGossezPending` and `ReedSimonIVPending` are proposed noncanonical labels; identity
and rights remain unaccepted/not-assessed. A first attempt with a renamed profile was rejected
by the owner API and is not accepted evidence; `stage-final.log` records the successful run.

Ingestion byte-owned native extraction and semantic artifact replay yield respectively
`pdf-extraction-artifact-bundle:sha256:7ad6ca2d5c4d2a5b015ae23c480a1a6d8e971f4fceed28dc7e7bf55e4e720f31`
and
`pdf-extraction-artifact-bundle:sha256:6c11366208d07ea52c7f9d6242cef67fa4d9b70b10062f2704e3717e3be750ed`.
The article has native text; the entire book extraction has **zero native text characters**.
Page-marker files do not turn image-only pages into extracted text. These machine bundles keep
`automated_unreviewed` status, separate from this pass's visual reading.

The native region renderer supplies nine article images and thirty selected book images.
Thirty book pages are machine-OCRed with the Ingestion Tesseract adapter; serialized OCR results
strictly replay through its deserializer with request, source/frame and processor identities.
The book's large page geometry exceeds the existing 25-million-pixel cap at 144 DPI, so rendering
uses 48 DPI without increasing the cap. Images/OCR are private reading aids, not an accepted
transcript, source-repair authority or proof. Only book PDF pages 1, 2, 8, 236, 249–254 and 403
are visually inspected; the other rendered/OCRed pages remain machine-only locator aids.

### Original Proposition 3 and Garrigue's actual adaptation slot

Original §3 begins p. 342. Proposition 3 and its assumptions are on **p. 343** (PDF p. 6),
Lemma 1 and its Caccioppoli proof on **pp. 343–344**, and Proposition 3's proof on
**pp. 344–345** (PDF pp. 7–8). The original real divergence-form setting has N ≥ 3,
symmetric bounded uniformly elliptic coefficients, V locally in L^(N/2), and H¹-local weak
solutions. It is a positive-measure-to-infinite-order reduction, not the full UCP theorem.

The potential enters the local-energy lemma through an infinitesimal form estimate cited to
Brézis–Kato, *J. Math. Pures Appl.* 58 (1979), 137–151. That supporting proof is not itself
inspected or imported. The remainder fixes a density point once, uses Hölder and the ball
Sobolev estimate with the Caccioppoli bound, and obtains a dyadic contraction of the local
squared mass for each natural order. Finite iteration gives infinite-order decay at that same
point. Garrigue's scalar A = I case must supply the energy estimate under his fixed a < 1
hypothesis, using his Lemma 2.2(i) and the actual admissible test already proved. Replacing every
arbitrarily-small ε by a without redoing absorption is not justified by this reading.

Remaining source-to-Lean bindings include actual finite local masses, double-radius balls
inside the regularity domain, complex norms/a.e. zero sets, real-order/unit-radius decay, and
any dimension 1–2 treatment beyond the original N ≥ 3 proof. In particular, local L² only on
open B1 is insufficient to conclude finite mass on the whole B1 at r = 1/2. The source's ambient
H¹-local assumption supplies bounded-ball finiteness without global L². Existing strict cutoff
support is unchanged; admissibility alone is not the missing energy estimate. The intended
physical dimension 3N for N > 0 is at least three. No strengthened global regularity is adopted.

### Reed–Simon: inspected book text, not an assumed rough-potential endpoint

Verified locators are **XIII.57 p. 226 / PDF p. 236**, Appendix to XIII.13 beginning
**p. 239 / PDF p. 249**, **XIII.63 p. 240 / PDF p. 250**, its supporting Lemmas 1–3
**pp. 240–242**, the local-enlargement and compact-path/finite-ball-chain proof
**pp. 242–243 / PDF pp. 252–253**, and the XIII.57 proof **p. 244 / PDF p. 254**.
The index p. 395 / PDF p. 403 points to pp. 226 and 239. These individual printed/PDF
observations do not certify a constant book-wide page offset. Garrigue gives no exact theorem
number; the locators are this reader's crosswalk to a relevant propagation mechanism.

XIII.57 requires an **operator-relative** −Δ bound below one and V bounded on compact subsets
off a closed null set with connected complement. XIII.63 assumes H²-local u and an a.e.
bounded-coefficient inequality on an open connected domain. The book presents the analytic
proof for dimension three and directs general dimensions to Problems 111–112; those exercise
solutions and other cross-referenced proofs are not called inspected. Neither endpoint may be
applied directly to Garrigue's rough form/fractional hypotheses or to general Lᵖ potentials.

What is reusable in the selected cited route is the **local enlargement → compact path → finite
ball chain** mechanism, after deriving its analytic input from Garrigue's corrected estimate.
Translated weak equations/fractional norms and adequate radius control remain proof obligations.
No second book-Carleman route is started. Vanishing remains a.e.; high-dimensional H²-local
regularity is not silently converted to pointwise continuity, and a global measure conclusion
needs a countable cover or equivalent checked localization rather than an uncountable union of
exceptional sets.

The earlier access request is resolved, not converted into a request for operator mathematical
certification. Complete source-chain readiness remains `REVIEW_INCONCLUSIVE` because the
sequel's version/domain/Hardy/operator calculations remain open. The bounded local-copy source
inspection has `NO_BLOCKING_FINDINGS`; operator request is `NONE`. These are agent self-review
boundaries, not independent expert/source/scientific acceptance. No Lean statement, proof,
assumption, ID, audit report, carrier, pin, configuration, companion or original HK interface
changes. Active synthesis: [source map section 18](../api-maps/garrigue-2018-scalar-ucp.md#18-operator-supplied-copies-and-inspected-proof-mechanisms).
Preservation/processing evidence: `AUD-VAL-154`. `AUD-SRC-046` remains an unchanged historical
receipt of the earlier partial intake.

<a id="aud-src-063"></a>

## `AUD-SRC-063` — SMV source equations and common-window adaptation

| Field | Recorded identity and boundary |
|---|---|
| Status | `current`: bounded source inspection, not full-paper acceptance |
| Source | I. Souza, N. Marzari and D. Vanderbilt, *Maximally Localized Wannier Functions for Entangled Energy Bands*, PRB 65, 035109 (2001), DOI `10.1103/PhysRevB.65.035109` |
| Selected version | Public arXiv `cond-mat/0108084v1`; local Notes PDF SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`, thirteen physical pages |
| Inspected source | Physical/printed pp. 2–5; actual page images and extracted text checked during integration |
| Display key | `SouzaMarzariVanderbilt2001`, dossier-local metadata, not canonical References identity |
| Owner limits | Notes Git identity unavailable; selected PDF bytes/hash known; no branch/commit/cleanliness or human acceptance inferred |
| Formal development identity | Frozen `work/smv2001-spillage`, base `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`, thirty-eight source-only handoff files with individual hashes; reconciled against dirty shared main without changing Higham mathematics |

The [preserved source equations](../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md) retain each display key together with exact `Eqn. (n)` numbering. [SouzaMarzariVanderbilt2001, Eqn. (1)] is explicitly adapted to normalized torus coordinates; [SouzaMarzariVanderbilt2001, Eqn. (2)] and [SouzaMarzariVanderbilt2001, Eqn. (3)] fix scalar and right-composite gauges; [SouzaMarzariVanderbilt2001, Eqn. (4)] supplies the moment expression; [SouzaMarzariVanderbilt2001, Eqn. (5)] fixes the neighbor overlap; [SouzaMarzariVanderbilt2001, Eqn. (7)], [SouzaMarzariVanderbilt2001, Eqn. (8)] and [SouzaMarzariVanderbilt2001, Eqn. (9)] supply the finite functional, naming rewrite and projector trace. The source-equation page expands each abbreviated locator with its full citekey. Completeness/integrability, physical state/fiber realization, normalization, moments, mesh/stencil authenticity and the [SouzaMarzariVanderbilt2001, Eqn. (6)] decomposition are not inferred from total definitions. Local/global gauge invariance, nonnegativity and the reader-derived zero iff projector equality carry their exact finite hypotheses. Signed stencil weights are not silently assumed positive.

**Integration correction:** the frozen-neighbor theorem is an `adapts` common-window specialization of [SouzaMarzariVanderbilt2001, Eqn. (12)], [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)], not the full varying-outer-window claim. Its candidates and orthonormal neighbors all lie in the same entire finite space. The source's current constraint requires an outer frame $B_k$, the compression $B_k^\dagger(\sum_bw_bP_{k+b})B_k$, a leading coefficient frame $C$, and output $B_kC$, as motivated by [SouzaMarzariVanderbilt2001, Eqn. (21)]. Merely giving common coordinates does not construct that bridge; separately projected neighbors need not remain orthonormal. The reusable Ky Fan theorem is a direct finite variational proof, not a replay of source Lagrange-multiplier differentiation or an inspected-original Fan 1949 attribution.

**Current-window follow-up (`AUD-VAL-191`):** the separate `OuterWindow.lean` now supplies the finite compression/containment bridge through $Z=B_k^\dagger K B_k$, leading coefficients and output $B_kC$. It proves native bra-ket entries, exact feasibility, the constrained spillage comparison over all contained orthonormal ambient competitors, and the value from the leading compressed eigenvalues. Fresh hash verification and bounded original-page inspection confirm that [SouzaMarzariVanderbilt2001, Eqn. (21)] prints mixed inputs from [SouzaMarzariVanderbilt2001, Eqn. (20)]. The binding is therefore **adapts: finite-coordinate unmixed specialization** with $\alpha=1$; no mixing recurrence or stability is implemented. Generic operator compression remains valid for every Hermitian input, but the paper objective uses frozen projectors. Physical Bloch/window realization, current-window invariance under the ambient operator, coupled iteration and inner-window constraints are not inferred. The original common-window propositions, IDs and bodies remain unchanged.

[SouzaMarzariVanderbilt2001, Eqn. (22)] is the projected-trial coefficient sum; [SouzaMarzariVanderbilt2001, Eqn. (23)] is full-Gram inverse-square-root initialization. Exact outer-frame orthonormality and positive-definite projected overlap are explicit. SMV's $S=A^\dagger A$ is not Löwdin's Gram correction. The source paragraph after Eqn. (23) writes $A=ZDV$ and $AS^{-1/2}=Z\mathbf1V$ in its own convention; no SVD theorem or numerical execution is claimed. The public propositions and IDs remain unchanged by these source-attribution corrections.

The agent source review resolves these correspondence questions; no operator equation inspection is requested. This does not establish human source acceptance, independent expert review, full-paper coverage, a physical realization, source algorithm convergence, inner-window selection or scientific adequacy. No private source bytes are copied, owner source modified, or redistribution right inferred. Integrated-tree evidence is separate in [`AUD-VAL-190`](trusted-base-audit.md#aud-val-190).

<a id="aud-src-064"></a>

## `AUD-SRC-064` — Löwdin overlap correction and symmetric orthonormalization

The inspected source is P.-O. Löwdin, *On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions in the Theory of Molecules and Crystals*, JCP 18(3), 365–375 (1950), DOI `10.1063/1.1747632`. Selected local AIP scan `/Users/eugene/Downloads/lowdin1950.pdf`, SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`, twelve physical pages; the publisher cover is physical p. 1. Physical pp. 2 and 4 / printed pp. 365 and 367 were visually inspected for this integration. This is bounded local-file evidence with unassessed rights, no owner-repository Git identity and no canonical-citekey, source-author or human-accepted-reading claim. `Lowdin1950NonOrthogonality` is display-only dossier metadata.

The [source equations](../../ProjectKoios/Papers/Lowdin1950/source-equations.md) distinguish [Lowdin1950NonOrthogonality, Eqn. (1)]'s correction $S=F^\dagger F-I$, [Lowdin1950NonOrthogonality, Eqn. (15)]'s forward construction $\boldsymbol\varphi=\boldsymbol\phi(I+S)^{-1/2}$, and [Lowdin1950NonOrthogonality, Eqn. (17)]'s orthonormality conclusion. The source permits complex or real orbitals and starts from individual normalization. The finite complex coordinate definition is total and does not silently require that normalization. Positive-definite Gram data make the inverse-square-root identities valid; a total inverse is not a singular pseudoinverse policy.

**Integration correction:** Eqn. (15) does not print a second inverse relation. The exact reconstruction by the positive Gram square root is reader-derived here from that construction. No direct attribution to an uninspected later equation is needed. [Lowdin1950NonOrthogonality, Eqn. (16)] and [Lowdin1950NonOrthogonality, Eqn. (21)] are component-series context, not proved convergence. [Lowdin1950NonOrthogonality, Eqn. (18)], [Lowdin1950NonOrthogonality, Eqn. (19)] and [Lowdin1950NonOrthogonality, Eqn. (20)] motivate molecular-orbital coefficients and transformed Hamiltonian entries but are not additional formalized conclusions. The SMV initialization bridge respects the distinct meanings of $S$ and is a reader-expanded finite-coordinate equality.

No nearest-frame optimality is attributed to this source, no physical orbital representation or Hamiltonian result is supplied, and no PDF/transcript bytes, algorithm output or scientific claim enter Formal. Mathlib's pinned CFC square-root, invertibility and matrix-inverse APIs supply the proof; no dependency changes or independent expert/source/scientific acceptance follow. The source record is current at the stated immutable file hash and inspection limits, not a publication/access-rights clearance. Validation: [`AUD-VAL-190`](trusted-base-audit.md#aud-val-190).

<a id="aud-src-074"></a>
## `AUD-SRC-074` — Higham's Hermitian polar factor and clipping integration

This preserves the bounded source observation originally called `AUD-SRC-066` in `/Users/eugene/repos/projectkoios-formal-higham1986`, branch `work/higham1986-completion`, committed base `e64189e15e2c2387b11350015b404b06cf20a669` plus its preserved dirty inventory. It is not the canonical box-contract `AUD-SRC-066` on main. The original record and file hashes remain in the consolidation archive; [AUD-HIST-007](validation-history.md#aud-hist-007) routes the source-qualified isolated validation. No new whole-paper reading or source-owner acceptance is claimed at integration.

Source: Nicholas J. Higham, *Computing the Polar Decomposition—with Applications* (1986), DOI `10.1137/0907079`, [Manchester deposit](https://eprints.maths.manchester.ac.uk/694/1/high86p.pdf), SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`. The isolated observation inspected printed pp. 1162–1163 / physical PDF pp. 4–5 for §2.3, Eqns. (2.6)–(2.11), and Lemma 2.4. It matches the earlier Higham file identity. PDF/extraction bytes are not placed in Formal.

The [adapter](../../ProjectKoios/Papers/Higham1986/HermitianPolarFactor.lean) retains its established names, IDs, statements and proof bodies for Lemma 2.4(i)–(iv). The norm is Euclidean operator norm, not Frobenius; the perturbation minimum is expressed over resulting PSD matrices, the lower bound uses native self-adjoint order instead of the paper's Courant–Fischer step, and the explicit value supplies the last native decreasing eigenvalue. No minimizer uniqueness, alternative uniform-shift theorem or unitary sign choice at zero is added. The three newly adopted generic modules use the current `Mathematics/Analysis/` subject layout without moving established legacy modules or changing semantic namespaces. The separate word/snapshot certificates retain exact decoded-data, Gram and squared-Frobenius budget hypotheses; they do not verify an eigensolver or scientific input. Fresh integrated checking is [AUD-VAL-228](trusted-base-audit.md#aud-val-228), separate from the preserved source inspection and isolated native/owner probes.

<a id="aud-src-075"></a>

## `AUD-SRC-075` — Preserved mixed-input and frozen-window source observation

This preserves isolated candidate `AUD-SRC-067` from the dirty Wannier-initialization checkout at HEAD `a52078ca45737fc9b71c47bee2d7d69889a0b88c`; [the qualified original](wannier-isolated-history.md#wannier-src-067) retains its exact observation and limits. It concerns arXiv `cond-mat/0108084v1`, §III.C, equations (19)–(21), printed/PDF p. 5, PDF SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`. No fresh source reading, whole-paper acceptance or source-owner operation is claimed at integration.

The recurrence distinguishes preceding output from preceding input. The formal supplied history includes the disclosed constant-input endpoint $\alpha=0$, beyond the source's $0<\alpha\le1$. Positive-contraction preservation does not give idempotence. Current-window selection compresses the frozen Hermitian neighbor sum before diagonalization and maximizes its real trace score over contained orthonormal competitors, with real weights even if signed. This is not coupled descent, convergence, uniqueness or the full ambient eigenvector equation. [AUD-VAL-229](trusted-base-audit.md#aud-val-229) owns the integrated checks.

<a id="aud-src-076"></a>

## `AUD-SRC-076` — Preserved source location for the Hermitian Ky Fan maximum

This preserves isolated candidate `AUD-SRC-068`, not canonical sine-basis `AUD-SRC-068`. [The qualified original](wannier-isolated-history.md#wannier-src-068) records Fan (1949), DOI `10.1073/pnas.35.11.652`, Theorem 1, printed p. 653/PDF p. 2, and footnote 3, printed p. 655/PDF p. 4; four-page PDF SHA-256 `e9e21ddebaf42694938f0e84389c601f30233baab75363f6a75a7eeb79486be8`. It also retains the separately identified Fan (1950) and Moslehian survey observations. Their canonical References identity remains unresolved in that observation; bibliography labels do not resolve it, establish rights or certify accepted whole-reading. No fresh external inspection is claimed here.

The local proof establishes the maximum with leading-frame attainment, not Fan's minimum or uniqueness. It includes rank zero and zero-based indices; the column-frame projector trace follows by cyclicity. Restriction to a supplied outer range is a separate proved compression/Gram argument, not a claim attributed to Fan. The established generic propositions, declaration IDs and Lean proof bodies are unchanged.

<a id="aud-src-077"></a>

## `AUD-SRC-077` — Preserved reader-derived initialization bounds

This preserves isolated candidate `AUD-SRC-069`, not canonical three-state-box `AUD-SRC-069`. [The qualified original](wannier-isolated-history.md#wannier-src-069) locates the construction in arXiv `cond-mat/0108084v1`, §III.D, equations (22)–(23), printed/PDF p. 5, with the immutable SMV PDF hash in [AUD-SRC-075](#aud-src-075). The source projects ordered trial orbitals and uses the inverse square root of their projected overlap; finite coordinates do not authenticate localized physical trials or Bloch windows.

Both residual estimates are reader-derived consequences, not bounds printed by the source authors. The exact-root theorem assumes $R^2=S$ and a strictly positive floor on $R$, deriving positive definiteness of the projected overlap. The approximate-root theorem adds the square residual and requires that overlap positivity independently; a small residual or a floor on $R$ is not substituted for full projected rank. Frobenius frame error is measured in the same coordinates and trial-column order. The separate logical-word checkers independently verify exact hypotheses and declared residual enclosures, not the accuracy of an SVD or authenticity of a runtime return. Historical KSD/capture observations remain qualified and unchanged, without a source move or provenance repair.
