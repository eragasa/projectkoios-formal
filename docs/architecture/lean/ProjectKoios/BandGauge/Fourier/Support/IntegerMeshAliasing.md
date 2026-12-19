# Uniform-mesh integer-displacement aliasing

The positive ordinary-lattice phase uses fractional reciprocal coordinates and the factor $2\pi$. For one positive common count $N$ on every axis, integer shifts $R\mapsto R+Nq$ preserve phases at all unshifted samples $j/N$. Termwise equality therefore preserves finite synthesis in an arbitrary complex module, retaining every supplied term even if representatives coincide. A one-dimensional zero/period pair agrees on the entire mesh but has opposite phases at $1/(2N)$. This proves a sampled-versus-extension distinction, not uniqueness of a chosen interpolation.

The result supplies sufficient period-shift identities, not a converse classification of every possible alias. It does not cover an offset or anisotropic mesh, select a Nyquist conversion, authenticate runtime ordering or crystal geometry, bound a material error, or provide a Hermitian matrix counterexample. The exact $N=6$ controls concern symbolic phases only. Weighted lifts and historical numerical reconstruction are not adopted.

## Dependency map

```mermaid
flowchart TD
    D[Period change of integer displacement] --> P[Integer change of paired phase at mesh samples]
    P --> E[Complex exponential periodicity]
    E --> S[Termwise equality of finite synthesis]
    D --> H[Half-step away from the mesh]
    H --> W[Distinct phases from the same samples]
```

## Authorities and complete proof

- [Lean owner](../../../../../../../ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.lean).
- [Declaration status](../../../../../../theorem-manifest/ProjectKoios/BandGauge/Fourier/Support/IntegerMeshAliasing.md).
- [Complete proof](../../../../../../../proofs/BandGauge/Fourier/BG-FOURIER-ALIAS-THM-002-uniform-mesh-aliasing.tex).
- [Integrated checks](../../../../../../audit/trusted-base-audit.md#aud-val-232).

This is scope/dependency documentation, not a competing declaration-status ledger.
