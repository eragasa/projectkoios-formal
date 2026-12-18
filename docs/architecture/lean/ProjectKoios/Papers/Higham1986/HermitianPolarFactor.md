# `ProjectKoios.Papers.Higham1986.HermitianPolarFactor`

## Role

This [source adapter](../../../../../../ProjectKoios/Papers/Higham1986/HermitianPolarFactor.lean) covers `[Higham1986, Lemma 2.4(i)–(iv)]`, printed p. 1163 / PDF p. 5. The reusable [positive-part minimization](../../Mathematics/Analysis/Matrix/Order.md) supplies the norm minimum. The [dossier](../../../../../../proofs/Papers/Higham1986/HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite.tex) explains the source argument and the native order/calculus adaptation.

```mermaid
flowchart TD
    polar[Positive factor is the Gram square root]
    abs[Hermitian spectral absolute value]
    clip[Midpoint is the positive part]
    optimum[Nearest positive semidefinite matrix]
    polar --> abs --> clip --> optimum
    abs --> shared[Same eigenbasis and absolute eigenvalues]
```

The exact statement needs a Hermitian input; the error is the operator norm, not Frobenius. A last eigenvalue is supplied for the minimum value formula. No uniqueness, alternative shift construction, or numerical error result is asserted.
