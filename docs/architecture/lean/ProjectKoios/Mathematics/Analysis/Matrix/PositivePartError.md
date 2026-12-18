# `ProjectKoios.Mathematics.Analysis.Matrix.PositivePartError`

Stages a finite complex matrix result for Mathlib’s `Analysis/Matrix/Order.lean`, in `Matrix`. The comparison is against the exact positive spectral part, using squared Frobenius error. It is not a replacement for the operator-norm minimum. The certificate consumer uses the right-hand side with exact finite word data.

Let $A$ be Hermitian, $P=A^+$ and $N=A^-$. For PSD candidates $B,C$, the residual $B-A-C$ is $(B-P)-(C-N)$. Using the real Frobenius pairing $\langle X,Y\rangle_F=\operatorname{Re}\operatorname{tr}(X^\dagger Y)$, polarization and $PN=0$ give

$$
\|B-A-C\|_F^2+2\operatorname{Re}\operatorname{tr}(BC)-\|B-P\|_F^2
=\|C-N\|_F^2+2\operatorname{Re}\operatorname{tr}(BN)+2\operatorname{Re}\operatorname{tr}(PC).
$$

Each summand on the right is nonnegative. In particular, for PSD $X$ and $Y$, write $X=D^\dagger D$; trace cyclicity gives $\operatorname{tr}(XY)=\operatorname{tr}(DYD^\dagger)$, which is nonnegative. This explains why exact complementarity of the supplied $B,C$ is not needed.

```mermaid
flowchart LR
    spectral[Orthogonal spectral parts] --> polarize[Polarize the signed residual]
    traces[PSD trace pairings are nonnegative] --> bound[Squared Frobenius error bound]
    polarize --> bound --> checker[Word-level clipping checker]
```
