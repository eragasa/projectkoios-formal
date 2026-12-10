# Operator-reduction foundations: reuse before new proofs

**Scope:** bounded inspection of the actual pinned Mathlib APIs for orthogonal projection, matrix norms, adjoints, coordinate compression and Rayleigh variational theory. This is Formal-owned library/API qualification, not a replacement for reading notes in `projectkoios-notes` or a claim that a cited book is formalized. Operator reduction is current; DFT remains deferred.

## 1. Identity and checked scope

Mathlib is pinned to `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, with Lean 4.36.0. The installed checkout matches that commit; the eight inspected source paths have no tracked modifications in the bounded observation. Ignored build state is excluded, and this is not a whole-library cleanliness or API-completeness audit. Source hashes and direct reuse are recorded in [`AUD-SRC-060`](../audit/source-library-provenance.md#aud-src-060); validation is [`AUD-VAL-180`](../audit/trusted-base-audit.md#aud-val-180).

A private Mathlib-only Lean harness checks 21 existing declarations and proves the matrix representation of $J^*HJ$ using native composition and adjoint rules. It imports no ProjectKoios modules. A separate control checks the two existing frame API propositions, preserving the absence of an orthonormality premise. These are integration checks, not new production theorems or literature-fidelity proofs.

## 2. Native foundations already present

| Subject | Actual pinned API | Source / decision |
|---|---|---|
| Projection into a subspace | `Submodule.orthogonalProjectionOnto` | `Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`; reuse the native map into the subtype, under its `HasOrthogonalProjection` hypothesis |
| Projection as an ambient endomorphism | `Submodule.starProjection`, `isIdempotentElem_starProjection`, `starProjection_isSymmetric`, `norm_starProjection_apply_le` | same file; no second abstract projection framework is needed |
| Frobenius norm | `Matrix.frobeniusNormedAddCommGroup`, `Matrix.frobenius_norm_def` | `Mathlib/Analysis/Matrix/Normed.lean`; reuse the existing norm instance and entrywise formula |
| Euclidean matrix operator norm | `Matrix.l2_opNorm_mul`, `Matrix.l2_opNorm_conjTranspose` | `Mathlib/Analysis/CStarAlgebra/Matrix.lean`; its norm is not the Frobenius norm or the default entrywise norm |
| Matrix representation of composition | `LinearMap.toMatrix_comp` | `Mathlib/LinearAlgebra/Matrix/ToLin.lean`; composition becomes matrix multiplication in the stated intermediate basis |
| Matrix representation of an adjoint | `LinearMap.toMatrix_adjoint`, `Matrix.toEuclideanLin_conjTranspose_eq_adjoint` | `Mathlib/Analysis/InnerProductSpace/Adjoint.lean`; the conjugate-transpose formula requires the orthonormal-basis/Euclidean setup |
| Isometric embedding | `LinearIsometry.adjoint_comp_self'` | same file; reuse the native adjoint/isometry API rather than inventing a competing Hilbert-space carrier |
| Projector-product Hermiticity | `Matrix.isHermitian_mul_conjTranspose_self` | `Mathlib/LinearAlgebra/Matrix/Hermitian.lean`; directly reused by established `BG-ALIGNMENT-THM-001` |
| Compression Hermiticity | `Matrix.isHermitian_conjTranspose_mul_mul` | same file; directly reused by established `BG-ALIGNMENT-THM-006`; no orthonormality assumption is needed |
| Rayleigh quotient and norm estimate | `ContinuousLinearMap.rayleighQuotient`, `rayleighQuotient_le_norm` | `Mathlib/Analysis/InnerProductSpace/Rayleigh.lean`; reuse the existing real-valued quotient and explicit norm bound |
| Variational extremum gives an eigenvector | `IsSelfAdjoint.hasEigenvector_of_isMaxOn` | same file; completeness, nonzero vector and sphere-extremum conditions remain explicit |
| Finite-dimensional extremal eigenvalue | `LinearMap.IsSymmetric.hasEigenvalue_iInf_of_finiteDimensional` | same file; finite-dimensional and nontrivial-space hypotheses remain explicit |
| Hermitian ordered eigenvalues and eigenbasis | `Matrix.IsHermitian.eigenvalues₀`, `eigenvectorBasis` | `Mathlib/Analysis/Matrix/Spectrum.lean`; use the native spectral carriers rather than a supplied replacement spectrum |

The plain matrix expression $F^\dagger H F$ is not missing foundational mathematics. For finite-dimensional inner-product spaces, orthonormal bases $v,w$, a map $J:E\to F$ and an operator $H:F\to F$, the checked native composition is

$$
[J^* H J]_v=[J]_{v,w}^\dagger[H]_w[J]_{v,w}.
$$

The private proof uses `LinearMap.toMatrix_comp`, `LinearMap.toMatrix_adjoint` and matrix reassociation. This algebraic identity does not require $J$ to be isometric. Interpreting it as orthonormal retained-subspace compression requires that additional condition and the actual source/model binding. The native Rayleigh results do not, by themselves, establish every Rayleigh–Ritz approximation, residual, eigenvalue-ordering or convergence theorem in a textbook.

## 3. Existing local API: keep the role honest

| Existing surface | Role after inspection | Action |
|---|---|---|
| `Alignment/FiniteFrame.lean`: six constructions and ten established theorem IDs | Matrix notation and application-facing exact algebra over native Mathlib operations; not a new abstract projection theory | Preserve all existing statements, kinds, namespaces and IDs. Replace the two exactly matching Hermiticity proof bodies with direct native invocations; do not add alias declarations or migrate files |
| `Projection/MixedNormCompression.lean`: explicit Frobenius/operator norm definitions | Explicit instance boundaries over Mathlib norms, not a second norm implementation | Retain the boundaries; do not introduce another arithmetic or matrix-norm carrier |
| Mixed multiplication, frame/projector mismatch and leakage estimates | Existing checked compositions using native norm facts and finite sums | Review exact statements and assumptions before calling anything a missing upstream theorem; this inspection does not prove global API absence or novelty |
| Ordered maximum/Weyl and RMS/Hoffman–Wielandt transfer | Existing local endpoints over native Hermitian eigenvalues | Preserve their distinct norms and dimension normalization; no full upstream endpoint-coverage claim follows from the bounded foundation search |
| Physical and numerical bindings | Independent application obligations | Native algebra does not authenticate arrays, an eigensolver, subspace selection, units, runtime orthonormality or physical adequacy |

The two direct proof reuses retain the historically established `THM` presentation and IDs; they are not promoted or renamed. Local copyright/authorship records implementation and exposition, not mathematical discovery. Neither “source-neutral” nor absence of a located citation establishes originality.

## 4. Citation-to-proof work proceeds through the reading owners

The [operator/frame task](../tasks/ksdft2effmass/theory/operator-alignment/index.md#source-reading-sequence) fixes the sequence: References-managed PDF acquisition; Ingestion transcript with mathematical proofreading provenance; reading notes in `projectkoios-notes`; then exact source-to-Lean obligations. References reports Saad PDF custody, but no transcript, reading notes or completed literature crosswalk is inferred. Edition/year observations remain unresolved and redistribution is not cleared.

For each relevant source statement, first identify an adequate native Mathlib theorem and its hypotheses. Reuse it directly, or prove only the concrete missing representation/adaptation step with a genuine consumer. Existing adequate local results should also be reused rather than re-proved for a citation. Record partial coverage and alternative proof routes; do not advertise a whole cited work as formalized. Remaining source-reading and library-qualification gaps are not license to attribute standard mathematics to this project.

## 5. Semantic frame versus coordinate matrix

The operator-selected `ProjectKoios/OperatorReduction/` domain now owns two actual modules: [FiniteFrame](../architecture/lean/ProjectKoios/OperatorReduction/FiniteFrame.md) and [FrameRepresentation](../architecture/lean/ProjectKoios/OperatorReduction/FrameRepresentation.md). The first is model-bound state data, not another matrix alias: a native linear isometry from finitely labelled retained coordinates into the supplied ambient state space, with exact range equal to the independently selected retained subspace. The state family is proved orthonormal, normalized and spanning that subspace. `FiniteRealFrame` and `FiniteComplexFrame` are scalar specializations of this one semantic interface.

The second consumes that object and a separately supplied finite ambient orthonormal basis, constructs its coordinates and proves native synthesis recovers the original state embedding. In its explicitly finite-dimensional, everywhere-defined operator scope, the represented retained matrix has entries $\langle\psi_i,T\psi_j\rangle$ and equals the compatible coordinate compression. These are concrete representation/model-binding steps over existing native data and laws, not reimplementations of generic matrix/projection mathematics. Their source/adaptation record is [`AUD-SRC-061`](../audit/source-owner-repositories.md#aud-src-061); exact validation is [`AUD-VAL-181`](../audit/trusted-base-audit.md#aud-val-181).

Finite retained inventory does not require finite ambient state space. `operatorMatrixElements` gives the intrinsic entries in any ambient dimension for a supplied total linear operator; ambient finite-dimensionality belongs only to the preserved adjoint specialization and compatible finite coordinate representation. The retained gauge extension likewise stays matrix-free in the semantic layer: Mathlib's native `LinearIsometryEquiv` acts by precomposition, and equivalences to the common declared subspace construct the unique gauge between two frames without an ambient dimension or completeness assumption. Native `ofOrthonormalBasis` / `toOrthonormalBasis` conversions preserve states and round-trip, while `finiteDimensional_retainedSpace` supplies usable native evidence. No existing definition, theorem statement or stable ID is removed. The finite basis already supplies the original Gram theorem's dimension instance, demonstrated by a client without a separately assumed ambient dimension class. Actual controls use Physlib's existing finite-target Hilbert-space carrier, demonstrate different matrices for the same semantic frame under different ambient bases, exercise a proper rank-one complex subspace of a two-dimensional parent, and check a nontrivial negative retained gauge. In finite ambient coordinates, native `toMatrix_comp` proves $V\mapsto VG$, native unitary-matrix representation proves $G$ is unitary, and $V^\dagger V=I$ identifies the unique common-subspace gauge as $V^\dagger W$. The existing BandGauge module consumes the semantic representation in `compressOperator_coordinateMatrix_eq_matrixElements`, binding its old matrix compression to intrinsic state entries. Its established `BG-ALIGNMENT-THM-004` remains the matrix projector-invariance theorem; the semantic gauge extension does not duplicate it. The prior additive source and validation are [`AUD-SRC-062`](../audit/source-library-provenance.md#aud-src-062) / [`AUD-VAL-182`](../audit/trusted-base-audit.md#aud-val-182). Retained-gauge provenance and isolated author validation are [`AUD-SRC-065`](../audit/source-owner-repositories.md#aud-src-065) / [`AUD-VAL-192`](../audit/trusted-base-audit.md#aud-val-192); the separate integrated-main replay is [`AUD-VAL-193`](../audit/trusted-base-audit.md#aud-val-193). A raw or approximate matrix does not become a semantic frame without its isometry and selected-range contract. The old `ComplexFrame` alias is preserved rather than renamed into this object. Imports alone do not classify a concept as mathematical or physical; the model role and explicit bindings do.
