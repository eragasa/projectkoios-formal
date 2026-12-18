# Residual bounds for projected-trial initialization

Let $X=B(B^\dagger T)$ be the projected trials, $S=(B^\dagger T)^\dagger(B^\dagger T)$ the overlap matrix, and $F_0$ the exact initialization in SMV Eq. (23). Supply an exact isometry $B$, and a root $R$ with $R^2=S$ and $R\succeq\rho I$ for $\rho>0$. The floor makes $R$ positive definite and yields $S\succeq\rho^2 I$; uniqueness of the positive square root and the existing reconstruction lemma give $F_0R=X$. The generic right-action estimate applied to the difference then gives

$$
\rho^2\|\widehat F-F_0\|_F^2\le\|\widehat F R-X\|_F^2.
$$

```mermaid
flowchart TD
    exact[Exact square and strict floor] --> root[Identified positive Gram square root]
    root --> reconstruct[Exact reconstruction]
    exact --> floor[Squared row Gram floor]
    floor --> bound[Right-action Frobenius estimate]
    reconstruct --> residual[Error bound from supplied frame residual]
    bound --> residual
```

For an approximate root, retain $R\succeq\rho I$ and instead supply $S\succ0$ independently. Writing $H=\sqrt{S}$ and $D_R=R-H$ gives the Sylvester identity $RD_R+D_RH=R^2-S$, which does not require the roots to commute. The scalar floor and positivity of $H$ bound $\rho\|D_R\|_F$ by $\|R^2-S\|_F$. The reference frame has orthonormal columns, so $\|F_0D_R\|_F=\|D_R\|_F$. This gives the unsquared bound

$$
\rho^2\|\widehat F-F_0\|_F\le\rho\|\widehat F R-X\|_F+\|R^2-S\|_F.
$$

```mermaid
flowchart TD
    rank[Independent positive definite Gram] --> root[Exact reference and its positive root]
    floor[Positive floor on supplied root] --> sylvester[Sylvester bound for the root difference]
    root --> sylvester
    root --> isometry[Reference frame preserves norm under left multiplication]
    sylvester --> both[Frame error from reconstruction and square residuals]
    isometry --> both
    floor --> action[Lower bound for right multiplication]
    action --> both
```

Both bounds are reader-derived for the same coordinates and trial column order, not statements printed in SMV. Neither requires the candidate to be orthonormal. The approximate-root theorem permits nonzero square residual as an exact matrix quantity; it is not a numerical checker, parser or provenance claim. See the [exact-root dossier](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-001-exact-root-residual.tex) and the [approximate-root dossier](../../../../../../proofs/Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-002-approximate-root-residual.tex).
