# `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.MixedOuterWindow`

This source adapter keeps the previous output projector and previous mixed input distinct. With real weight $0\le\alpha\le1$, the update $Q_{i+1}=\alpha P_i+(1-\alpha)Q_i$ stays between zero and the identity if both inputs do: each positive bound is preserved by a nonnegative weighted sum. For the upper bound, apply the same argument to $I-P_i$ and $I-Q_i$. Induction gives the claim for a supplied history. Idempotence need not survive: averaging the two coordinate rank-one projectors in dimension two gives $I/2$.

```mermaid
flowchart TD
    history[Supplied previous output history] --> mixed[Bounded mixed input]
    mixed --> sum[Weighted Hermitian operator]
    sum --> compressed[Compress once into current outer frame]
    compressed --> optimal[Leading frame maximizes the frozen trace score]
    kyfan[Range-constrained Ky Fan] --> optimal
```

In the exact current outer range, write an admissible candidate as $BC$. Diagonalize the compressed Hermitian matrix in an orthonormal eigenbasis with decreasing eigenvalues $\lambda_j$. The candidate's score is a weighted sum of the $\lambda_j$ with weights between zero and one summing to the retained rank $r$; the Ky Fan bound is the sum of the $r$ largest eigenvalues and is attained by the leading frame. The theorem uses the existing generic range-constrained Ky Fan result, not a new numerical eigensolver. [Fan (1949), Theorem 1, p. 653](https://pmc.ncbi.nlm.nih.gov/articles/PMC1063101/?page=2) states the unrestricted orthonormal-vector maximum, and [footnote 3, p. 655](https://pmc.ncbi.nlm.nih.gov/articles/PMC1063101/?page=4) gives the projector-trace form. With $P=CC^\dagger$ for the coefficient frame $C$, that trace is the trace of the compressed score matrix in the frame $C$. The window restriction is the separate compression step, not an additional claim attributed to Fan.

The mixed score is not the original unmixed mesh objective. No decrease of that objective, solution of the full ambient eigenproblem, optimizer convergence, inner-window constraint, or source-data authentication is claimed. The $\alpha=1$ endpoint gives the unmixed input without replacing the existing `OuterWindow.lean` statement.

Complete proofs: [mixed input bounds](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-001-mixed-input-bounds.tex) and [frozen mixed-window score](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-002-frozen-mixed-window-score.tex).
