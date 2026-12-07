# Proposed polar-conditioning extensions

[Proposal index and relative priorities](README.md) · [Execution queue](../tasks/index.md#current-priority) · [Higham 1986 coverage](../../ProjectKoios/Papers/Higham1986/README.md)

**Status: proposed; not selected for implementation.** This page records the three conditioning extensions discussed after the finite square-matrix result. It adds no declaration, stable theorem ID, numerical evidence or source-acceptance claim. Here $H$ is the positive polar factor, not a reduced Hamiltonian.

## Current support and usefulness

The existing [polar module](../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean) already provides thin rectangular polar data, existence under a row/column cardinality condition, and the canonical identity $H=(A^\dagger A)^{1/2}$. `MATH-MATRIX-POLAR-LEM-006` records the square spectral-set equality; `MATH-MATRIX-POLAR-LEM-007` records the finite condition-number identity for nonempty nonsingular square matrices, including positivity of both smallest singular values. Exact status belongs to the [source-mirrored manifest](../theorem-manifest/ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.md), not this proposal page.

A nonempty orthonormal synthesis frame already has condition number $1$. The potentially ill-conditioned alignment cross matrix is square, so the existing finite square result already addresses that mathematical shape. None of the extensions below is therefore a prerequisite for the first controlled benchmark merely because it is more general.

The useful additional case is a nonorthogonal representation map. Its metric must be correct: coefficients $C$ in a nonorthogonal ambient basis with overlap $S$ have physical Gram matrix $C^\dagger S C$, not automatically $C^\dagger C$. The proposed Euclidean matrix theorem does not by itself supply that overlap/orthonormalization bridge. See the [representation track](../tasks/operator-reduction/representations.md).

## Source and adaptation boundary

Higham 1986, DOI `10.1137/0907079`, Theorem 1.1 supplies the rectangular polar-existence context; Lemma 2.1(ii)–(iii), printed p. 1161 / inspected PDF p. 3, supplies the square spectral-set and condition-number context. Existing bounded identity/locator evidence is [`AUD-SRC-020`](../audit/source-literature.md#aud-src-020). The rectangular conditioning extension and the alternative condition-number conventions below are local proposals requiring an explicit adaptation review, not claims that Higham prints these exact generalized statements. Canonical References identity, accepted source reading and mathematical proof status remain separate.

<a id="tall-full-column-rank"></a>

## First, conditional — tall full-column-rank matrices

**Priority:** highest among these three, but only when a selected representation has a genuine nonorthogonal full-column-rank map. An isometric-frame example or an Audit-only consumer is not enough reason to promote a new reusable API.

### Candidate statement

Let $A\in\mathbb C^{m\times n}$ with $m\ge n>0$ and $\operatorname{rank}A=n$. For a supplied thin polar decomposition,

$$
A=UH,\qquad U^\dagger U=I_n,\qquad H\succeq0,
$$

propose to prove positivity of both smallest matrix singular values and

$$
\kappa_2(H)=\kappa_2(A),\qquad
\kappa_2(A)=\frac{\sigma_{\max}(A)}{\sigma_{\min}(A)}.
$$

There are $n$ matrix singular-value positions in this full-column-rank case. With the native zero-indexed sequence, the two endpoints are `0` and `n - 1`, not an index in its infinite zero padding. No value for a singular or empty matrix is included.

### Why it is useful

The positive factor isolates the stretching of a nonorthogonal trial/basis map from its isometric factor. This can support representation-conditioning and orthonormalization analysis once the physical inner product is correctly bound. It preserves conditioning; it does not improve it, prove a quantitative stability bound or show that a reduced Hamiltonian preserves the parent spectrum or observables.

### Bounded implementation and exit

- Use the existing rectangular polar carrier and native singular values. Generalize the necessary matrix/Euclidean Gram bridges without adding a competing polar or condition-number framework.
- Add a new rectangular result; preserve the square propositions and established IDs `MATH-MATRIX-POLAR-LEM-006/007` exactly.
- Name a real non-Audit representation consumer and freeze whether ambient coordinates are orthonormal or require an overlap-metric bridge.
- Prove finite-prefix singular-value/end-point correspondence and positive denominator guards. A Moore–Penrose or inverse/operator-norm characterization is a separate obligation, not a prerequisite added automatically.
- Include a genuinely rectangular $m>n$ control, an orthonormal positive control, a nonorthogonal full-rank control and a rank-deficient rejection of the finite regime. Do not use only the already covered square case.
- Supply the source/adaptation record, complete proof companion, named axiom reports and affected-module/consumer validation before changing declaration status.

<a id="positive-spectrum"></a>

## Later — conditioning on the positive spectrum

**Priority:** below the tall finite case; deferred until a rank-restricted solver, selected-support calculation or pseudoinverse consumer needs it.

### Candidate statement and conventions

For an arbitrary rectangular matrix $A$ with exact rank $r>0$, let $H=(A^\dagger A)^{1/2}$. A candidate positive-spectrum condition number is

$$
\kappa_{2,+}(A)=\frac{\sigma_1(A)}{\sigma_r(A)},
$$

where $\sigma_r(A)$ is the smallest strictly positive singular value. Propose to prove matching positive singular values, the relevant rank/denominator facts and $\kappa_{2,+}(H)=\kappa_{2,+}(A)$. This is not an ordinary full-space nonsingularity condition number. The zero-rank case needs a separate convention and is excluded from this candidate.

The canonical positive factor is available without asserting that a wide matrix has a thin isometric factor with $U^\dagger U=I_n$. If a consumer needs a full arbitrary-shape polar factorization, its partial-isometry binding is a separate obligation; do not assume that the existing thin carrier already covers it.

### Why it is useful, and dangerous

This quantity can describe inversion restricted to an explicitly selected support, but a finite value can coexist with a nontrivial null space. Dropping zero singular values must never be reported as evidence that the full map is invertible, scientifically adequate or well conditioned on every state. Exact mathematical rank is also not an authenticated floating numerical-rank decision.

### Selection and exit gates

- Identify the support/subspace, exact rank and null-space information that the consumer must retain alongside the reported number.
- Freeze the positive-spectrum convention before adding a named definition; inspect native singular-value support/rank APIs first.
- Prove equality of the positive extrema with positive denominators and specify how genuine zero modes are kept visible. Do not silently replace the ordinary condition number in existing interfaces.
- If pseudoinverse semantics are actually required, qualify the native API and cited Moore–Penrose/operator-norm relationship separately rather than assuming it from the name of the ratio.
- Include square, tall and wide cases, a nonzero rank-deficient case, and an explicit zero-rank exclusion or separately reviewed branch. Use the wide-matrix countercontrol below.

<a id="singular-extended"></a>

## Lowest — extended condition numbers for singular square matrices

**Priority:** last; mostly convention and interface work. Revisit only when a shared API needs consistent mathematical noninvertibility signaling beyond the current positive-denominator result.

### Candidate convention and statement

For square matrices of positive dimension, one possible convention is

$$
\overline\kappa_2(A)=
\begin{cases}
\sigma_1(A)/\sigma_n(A), & \sigma_n(A)>0,\\
\infty, & \sigma_n(A)=0.
\end{cases}
$$

Under this explicitly chosen extended-nonnegative convention, propose $\overline\kappa_2(H)=\overline\kappa_2(A)$ for every square polar decomposition of positive dimension. The zero matrix receives $\infty$ by the explicit singular branch, not by silently evaluating $0/0$. This convention is a proposal to review, not a convention established by the inspected source clause.

### Selection and exit gates

- Demonstrate a concrete API that needs the extended value; do not add it solely to turn an excluded case into a formally total function.
- Reuse an appropriate native extended-nonnegative type, such as `ENNReal`, after convention review. Do not equate a mathematical infinity with an authenticated floating-point infinity bit pattern.
- Specify the zero-matrix rule explicitly; leave zero-dimensional matrices excluded unless a consumer requires a separately reviewed convention.
- Prove compatibility with the existing finite result and matching singular branches. Include nonsingular, singular nonzero and zero controls that catch the totalized-division trap.
- Keep quantitative conditioning bounds, numerical rank, backend failure behavior and scientific interpretation as separate obligations. The statement $\infty=\infty$ supplies no finite error bound.

## Shared negative control — wide matrices are not a free extension

As a planned mathematical countercontrol, consider

$$
A=\begin{pmatrix}1&0\end{pmatrix},\qquad
H=(A^\dagger A)^{1/2}=\operatorname{diag}(1,0).
$$

The usual full-row-rank rectangular singular-value ratio for $A$ is $1$, while the ordinary square condition number of $H$ is infinite under the singular convention above. Thus ordinary condition-number equality cannot simply be advertised for every rectangular shape. The positive-spectrum ratios would both be $1$, but $H$ still has a null space. A native domain-dimension-padded singular-value list and a usual `min(m,n)` rectangular list must not be conflated. This is a proposed control to formalize when the relevant candidate is selected, not a newly checked Lean example or runtime result.

## Promotion and scientific boundaries

Before implementation, freeze one exact proposition, source relationship, scalar/shape/metric conventions, semantic owner and actual consumer. The existing Mathlib-shaped polar module is the natural starting point for the first candidate; the other conventions do not justify speculative new carriers, import facades or an upstream submission. Assign declaration IDs only when a bounded addition is selected and reviewed.

These are classical mathematical support proposals. They do not constitute the operator-reduction paper's novelty, certify numerical polar/SVD output, authenticate scientific runtime data or establish reduced-model accuracy. The first benchmark and the [main priority queue](../tasks/index.md#current-priority) are not gated on completing this catalog.
