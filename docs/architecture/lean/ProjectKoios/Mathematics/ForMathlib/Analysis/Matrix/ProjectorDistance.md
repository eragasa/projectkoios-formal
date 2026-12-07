# Equal-rank frame spillage and projector trace

Source: [`ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean`](../../../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean). Namespace: `ProjectKoios.Matrix`. The intended upstream-shaped home is Mathlib `Analysis/Matrix/ProjectorDistance.lean`, namespace `Matrix`; no external port or upstream-readiness claim is made.

This page mirrors the integrated implementation. Its real consumer is the [SMV paper adapter](../../../../Papers/SouzaMarzariVanderbilt2001/Spillage.md). The [source leaf](../../../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) links declaration IDs, authoritative source-mirrored manifests and integrated-tree evidence; this page is not another status ledger.

Source anchor for the finite coordinate adaptation: [SouzaMarzariVanderbilt2001, Eqn. (9)]. The identity, nonnegative mismatch interpretation and reader-derived converse have different source relations, as recorded by the source leaf.

## Objects and exact proposition

Let $L,R\in\mathbb C^{D\times N}$ share finite ambient and retained label types. `frameSpillage L R` defines

$$
N-\sum_{i,j}\left|(L^\dagger R)_{ij}\right|^2.
$$

The definition accepts raw matrices. The lemma `frameSpillage_eq_re_trace_projector_mul_complement` assumes $L^\dagger L=I$ and $R^\dagger R=I$ and proves

$$
\operatorname{frameSpillage}(L,R)=\operatorname{Re}\operatorname{tr}\left((LL^\dagger)(I-RR^\dagger)\right).
$$

There is no determinant constraint or nonsingularity hypothesis on the cross-overlap. The result is complex, finite and exact. The retained column count becomes an actual rank under the orthonormality hypotheses; merely sharing the label type does not establish rank for arbitrary matrices. `frameSpillage_nonneg` proves that this scalar is nonnegative, and `frameSpillage_eq_zero_iff_projector_eq` proves that it vanishes exactly when the two represented ambient projectors are equal.

## Mathematical proof dependencies

Cyclic trace and the left Gram identity give $\operatorname{Re}\operatorname{tr}(LL^\dagger)=N$. A second cyclic rearrangement identifies the cross term with the real trace of $(L^\dagger R)^\dagger(L^\dagger R)$. Expanding its diagonal gives the sum of squared complex overlap entries, with a finite-sum interchange fixing the index order. Expanding the complement and subtracting proves the displayed identity.

Only the left Gram identity is used in the algebraic trace calculation. The supplied right orthonormality hypothesis makes $Q_R=I-RR^\dagger$ Hermitian and idempotent. The nonnegativity proof rewrites $Q_R$ as $Q_R^\dagger Q_R$, obtains positive semidefiniteness, sandwiches by the left frame, and uses trace cyclicity to recover the projector-complement expression. For the zero case, vanishing Gram trace gives $Q_RL=0$, so $L=R(R^\dagger L)$; equal retained type makes the square overlap unitary and yields projector equality. All public propositions retain the source's two orthonormal-frame hypotheses.

The owning Lean module contains its mathematical Mermaid schematic. Complete companions cover the [projector identity](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-001-frame-spillage.tex), [nonnegativity](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-002-frame-spillage-nonnegative.tex), and [zero characterization](../../../../../../../../proofs/Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-003-frame-spillage-zero-iff-projector-equality.tex); they are not replaced by this dependency summary.

## Placement and consumers

Imports are native Mathlib complex norms, matrix traces, positive-semidefinite matrix algebra and the matrix unitary group, with native complex algebra as a proof dependency. The module imports no BandGauge, paper, audit or application code and introduces no matrix, projector or norm carrier. The source-specific momentum/displacement convention is applied by the paper's projector, nonnegativity and zero-characterization adapters. The paper-level projector formula is also combined with the established right-unitary projector invariance to prove local and global finite-spillage gauge invariance; no gauge-specific dependency is added to this generic module.

The current module does not construct separate abstract submodule objects, prove a Frobenius projector-distance formula, establish an upper bound or supply a minimization algorithm. Its filename denotes the semantic subject, not coverage of every distance theorem. Earlier BandGauge identities and stable IDs remain untouched. Numerical frames, approximate orthonormality, backend trace evaluation and physical adequacy are outside the propositions.
