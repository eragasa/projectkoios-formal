# Matrix scalar floors

This Mathlib staging module proves two order lemmas from $Q=R-\rho I\succeq0$. When $\rho>0$, the sum $Q+\rho I$ is positive definite. When $\rho\ge0$, the shifted square is $R^2-\rho^2 I=Q^2+2\rho Q\succeq0$. Only comparison to a scalar identity is used; squaring is not asserted to be operator monotone.

```mermaid
flowchart TD
    floor[Positive semidefinite shift]
    pd[Positive identity term gives positive definiteness]
    square[Square and nonnegative multiple of the shift give the squared floor]
    floor --> pd
    floor --> square
```
