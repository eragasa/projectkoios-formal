# Frobenius estimates for matrix multiplication

For finite rectangular matrices $D,R$ of compatible shapes, $RR^\dagger-qI\succeq0$ gives $q\|D\|_F^2\le\|DR\|_F^2$. The positive semidefinite congruence by $D$ has nonnegative trace; linearity and the row-Gram trace formula turn that trace into the difference of the two sides. Left multiplication by a column isometry preserves the Frobenius norm, by cyclic trace and the column Gram identity. For the Sylvester sum $LE+ER$ with $L\succeq qI$ and $R\succeq0$, its real trace pairing with $E$ is at least $q\|E\|_F^2$ by two positive congruences; Cauchy–Schwarz gives $q\|E\|_F\le\|LE+ER\|_F$. All three estimates use Mathlib's scoped Frobenius norm.

```mermaid
flowchart TD
    gram[Row Gram floor] --> cong[Semidefinite congruence by D]
    cong --> trace[Nonnegative trace]
    frob[Row Gram trace formula] --> bound[Squared Frobenius lower bound]
    trace --> bound
    gramId[Column Gram identity] --> iso[Left multiplication preserves norm]
    frob --> iso
    psd[Positive congruences from both coefficients] --> syl[Sylvester sum lower bound]
    cs[Entrywise Cauchy–Schwarz] --> syl
    frob --> syl
```
