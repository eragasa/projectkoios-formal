# SMV source equations and formal adaptation boundaries

These mathematical transcriptions preserve the inspected source numbering. They are a source-to-formalization record, not a source transcript, a new theorem manifest or accepted external reading. Display key `SouzaMarzariVanderbilt2001` identifies the dossier bibliography entry, not a References-owned canonical citekey. The selected source is arXiv `cond-mat/0108084v1`, SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`; physical/printed pages 2–5 were inspected for this integration.

## Wannier states, gauges and moments

[SouzaMarzariVanderbilt2001, Eqn. (1)], p. 2:

$$
w_{n\mathbf R}(\mathbf r)=\frac{v}{8\pi^3}\int_{\mathrm{BZ}}e^{-i\mathbf k\cdot\mathbf R}\psi_{n\mathbf k}(\mathbf r)\,d\mathbf k.
$$

`wannierState` instead uses period-one reciprocal coordinates, Haar mass one and the native negative integer-frequency character, which includes $2\pi$ on real representatives. The physical change of variables, cell geometry, Bloch-state realization and analytical existence are not proved by that definition.

[SouzaMarzariVanderbilt2001, Eqn. (2)], p. 2:

$$
u_{n\mathbf k}\longmapsto e^{i\varphi_n(\mathbf k)}u_{n\mathbf k}.
$$

`scalarGaugeAction` uses a supplied unitary complex scalar without choosing a real phase lift or establishing regularity.

[SouzaMarzariVanderbilt2001, Eqn. (3)], p. 2:

$$
u_{n\mathbf k}\longmapsto\sum_{m=1}^{N}U_{mn}^{(\mathbf k)}u_{m\mathbf k}.
$$

`compositeGaugeAction` is the same right coefficient order on supplied column frames. It does not construct the physical states or choose their retained subspaces.

[SouzaMarzariVanderbilt2001, Eqn. (4)], p. 2:

$$
\Omega=\sum_{n=1}^{N}\left(\langle r^2\rangle_n-\langle\mathbf r\rangle_n^2\right).
$$

The source specifies $\langle\mathbf r\rangle_n=\int\mathbf r|w_n(\mathbf r)|^2\,d\mathbf r$. The Lean position-moment definitions supply an explicit measure and three-dimensional coordinate map. Their physical variance interpretation requires normalized states and finite moments; the generic Wannier-state output has not been identified with those scalar amplitudes.

[SouzaMarzariVanderbilt2001, Eqn. (5)], p. 3:

$$
M_{mn}^{(\mathbf k,\mathbf b)}=\langle u_{m\mathbf k}\mid u_{n,\mathbf k+\mathbf b}\rangle.
$$

`neighborOverlap` uses $F(k)^\dagger F(k+b)$ in a supplied common finite Euclidean representation. No physical-state-to-coordinate correspondence or reciprocal sewing is inferred.

## Spread decomposition and finite overlap loss

[SouzaMarzariVanderbilt2001, Eqn. (6)], p. 3:

$$
\Omega=\Omega_{\mathrm I}+\widetilde\Omega.
$$

This decomposition is not a current declaration. Defining the moment expression and a finite overlap functional does not prove their relation.

[SouzaMarzariVanderbilt2001, Eqn. (7)], p. 3:

$$
\Omega_{\mathrm I}=\frac1{N_{\mathrm{kp}}}\sum_{\mathbf k,\mathbf b}w_b\sum_{m=1}^{N}\left[1-\sum_{n=1}^{N}|M_{mn}^{(\mathbf k,\mathbf b)}|^2\right].
$$

`finiteGaugeInvariantSpread` distributes the outer band sum to write $N-\sum_{m,n}|M_{mn}|^2$. Its exact finite input keeps the mesh cardinality, displacement `Finset` and weight function explicit. Nonempty physical data and stencil correspondence are not implied by totalized arithmetic.

[SouzaMarzariVanderbilt2001, Eqn. (8)], p. 4:

$$
\Omega_{\mathrm I}=\frac1{N_{\mathrm{kp}}}\sum_{\mathbf k,\mathbf b}w_bT_{\mathbf k,\mathbf b}.
$$

The named-local-spillage rewrite is definitional in Lean, without orthonormality or weight-sign assumptions. Gauge invariance and conditional nonnegativity are separate proved finite statements with their own hypotheses; this rewrite is not their proof.

[SouzaMarzariVanderbilt2001, Eqn. (9)], p. 4:

$$
T_{\mathbf k,\mathbf b}=N-\sum_{m,n}|M_{mn}^{(\mathbf k,\mathbf b)}|^2=\operatorname{tr}\!\left[\hat P_{\mathbf k}\hat Q_{\mathbf k+\mathbf b}\right],\qquad \hat Q=I-\hat P.
$$

The paper adapter proves the real part of the trace identity for exact equal-rank orthonormal finite frames. Zero iff equal projector matrices is a reader-derived converse extension of the source's stated identical-subspaces-imply-zero direction. No numerical rank or trace result is authenticated.

## Frozen-neighbor stationarity and current-window compression

[SouzaMarzariVanderbilt2001, Eqn. (12)], p. 4:

$$
\omega_{\mathrm I}^{(i)}(\mathbf k)=\sum_{\mathbf b}w_bT_{\mathbf k,\mathbf b}^{(i)}=\sum_{\mathbf b}w_b\sum_{m=1}^{N}\left[1-\sum_{n=1}^{N}\left|\langle u_{m\mathbf k}^{(i)}\mid u_{n,\mathbf k+\mathbf b}^{(i-1)}\rangle\right|^2\right].
$$

[SouzaMarzariVanderbilt2001, Eqn. (16)], p. 5:

$$
\left[\sum_{\mathbf b}w_b\hat P_{\mathbf k+\mathbf b}^{(i-1)}\right]|u_{m\mathbf k}^{(i)}\rangle=\sum_{n=1}^{N}\widetilde\Lambda_{nm,\mathbf k}^{(i)}|u_{n\mathbf k}^{(i)}\rangle.
$$

[SouzaMarzariVanderbilt2001, Eqn. (17)], p. 5:

$$
\left[\sum_{\mathbf b}w_b\hat P_{\mathbf k+\mathbf b}^{(i-1)}\right]|u_{m\mathbf k}^{(i)}\rangle=\lambda_{m\mathbf k}^{(i)}|u_{m\mathbf k}^{(i)}\rangle.
$$

[SouzaMarzariVanderbilt2001, Eqn. (18)], p. 5:

$$
\omega_{\mathrm I}^{(i)}(\mathbf k)=N\sum_{\mathbf b}w_b-\sum_{m=1}^{N}\lambda_{m\mathbf k}^{(i)}.
$$

The current `Disentanglement.lean` theorem is a common-window **adaptation**, not the full varying-outer-window source problem: its orthonormal neighbors and unrestricted candidate frames all live in the same entire $D$-dimensional space. Ky Fan gives the largest-eigenvalue minimum there, including ties and zero-rank/empty-inventory cases. Nonnegative source-facing weights are explicit; no coupled iteration, stationarity differentiation or convergence is proved.

[SouzaMarzariVanderbilt2001, Eqn. (20)], p. 5, defines the mixed input used by the practical implementation:

$$
[\hat P_{\mathbf k+\mathbf b}^{(i)}]_{\mathrm{in}}=\alpha\hat P_{\mathbf k+\mathbf b}^{(i-1)}+(1-\alpha)[\hat P_{\mathbf k+\mathbf b}^{(i-1)}]_{\mathrm{in}},\qquad 0<\alpha\leq1.
$$

The original `OuterWindow.lean` adapter specializes this input to $\alpha=1$. The separate [`MixedOuterWindow.lean`](MixedOuterWindow.lean) formalizes the recurrence with explicit initial input and output history. It proves $0\le Q_i\le I$ when the supplied seed and outputs satisfy these bounds, including the disclosed constant-input endpoint $\alpha=0$. It does not assert idempotence, stability or convergence of the coupled algorithm.

The source also requires $\mathcal S^{(i)}(\mathbf k)\subseteq\mathcal F(\mathbf k)$, the current outer window. Its practical compression is explicit in [SouzaMarzariVanderbilt2001, Eqn. (21)], p. 5:

$$
Z_{mn}^{(i)}(\mathbf k)=\left\langle u_{m\mathbf k}\left|\sum_{\mathbf b}w_b[\hat P_{\mathbf k+\mathbf b}^{(i)}]_{\mathrm{in}}\right|u_{n\mathbf k}\right\rangle.
$$

A faithful varying-window bridge needs a current outer frame $B_k$, ambient neighbor projectors, $B_k^\dagger(\sum_bw_bP_{k+b})B_k$, a leading coefficient frame $C$, and output $B_kC$. It is not supplied by identifying all frames with one coordinate type. Individually compressed neighboring frames need not remain orthonormal. Mixing in the source's equations (19)–(20) is also outside that established common-window result. The separate `OuterWindow.lean` now constructs the finite constrained bridge: its coefficient extraction lemma covers every admissible ambient competitor, and its lifted frame is orthonormal, contained and minimizing. The value uses the compressed spectrum. Its equation (21) binding specializes the source input in [SouzaMarzariVanderbilt2001, Eqn. (20)] to the allowed unmixed choice $\alpha=1$, not a proof of the mixed recurrence or convergence. The separate mixed-input result maximizes a frozen current-window trace score after compression, not the original coupled projector-spillage objective. A compressed eigenvector is not asserted to be an eigenvector of the full ambient operator.

## Projected trial orbitals and initialization

[SouzaMarzariVanderbilt2001, Eqn. (22)], p. 5:

$$
|\phi_{n\mathbf k}\rangle=\sum_{m=1}^{N_{\mathbf k}}A_{mn}|\psi_{m\mathbf k}\rangle,\qquad A_{mn}=\langle\psi_{m\mathbf k}\mid g_n\rangle.
$$

[SouzaMarzariVanderbilt2001, Eqn. (23)], p. 5:

$$
|\psi_{n\mathbf k}^{(0)}\rangle=\sum_{m=1}^{N}(S^{-1/2})_{mn}|\phi_{m\mathbf k}\rangle=\sum_{m=1}^{N_{\mathbf k}}(AS^{-1/2})_{mn}|\psi_{m\mathbf k}\rangle,\qquad S_{mn}=\langle\phi_{m\mathbf k}\mid\phi_{n\mathbf k}\rangle=(A^\dagger A)_{mn}.
$$

`Initialization.lean` records $A=B^\dagger G$, projected trials $BA$, the full Gram matrix $S=A^\dagger A$ and $BA(\sqrt S)^{-1}$. Exact outer-frame orthonormality identifies the projected Gram matrix with $S$; positive definiteness supplies full projected rank. The initialization is linked to [Lowdin1950NonOrthogonality, Eqn. (15)] by an explicit reader-derived finite-coordinate equality. Löwdin's $S$ is a Gram **correction**, not the full $S$ used here. A numerical SVD, pseudoinverse rule, singular-trial fallback and physical Bloch-to-cell-periodic conversion are not formalized.
