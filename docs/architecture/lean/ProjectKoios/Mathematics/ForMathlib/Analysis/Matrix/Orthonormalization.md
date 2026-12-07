# `ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.Orthonormalization`

## Role

This source-neutral staging module defines finite complex inverse-square-root matrix orthonormalization and proves exact orthonormality and reconstruction under positive definiteness of the Gram matrix. It targets a proposed Mathlib subject file `Analysis/Matrix/Orthonormalization.lean` in namespace `ProjectKoios.Matrix` and imports Mathlib only.

The source-facing consumer records [Lowdin1950NonOrthogonality, Eqn. (15)]'s construction and [Lowdin1950NonOrthogonality, Eqn. (17)]'s orthonormality. Reconstruction is a reader-derived consequence, while the series [Lowdin1950NonOrthogonality, Eqn. (16)] is not a convergence theorem here. The generic module does not itself supply physical orbital coordinates.

## API

- `ProjectKoios.Matrix.inverseSqrtOrthonormalization` forms $F\sqrt{F^{\dagger}F}^{-1}$.
- `ProjectKoios.Matrix.inverseSqrtOrthonormalization_isOrthonormal` proves $Q^{\dagger}Q=I$ when $F^{\dagger}F$ is positive definite.
- `ProjectKoios.Matrix.inverseSqrtOrthonormalization_mul_sqrt_gram` proves $Q\sqrt{F^{\dagger}F}=F$ under the same premise.

## Dependency schematic

```mermaid
flowchart TD
    frame["Rectangular matrix F"]
    gram["Gram matrix FᴴF"]
    pos["Positive definiteness"]
    root["CFC square root and exact inverse laws"]
    value["Inverse-square-root orthonormalization"]
    ortho["Exact Gram identity QᴴQ = I"]
    factor["Exact reconstruction Q sqrt(FᴴF) = F"]
    frame --> gram
    gram --> root
    pos --> root
    frame --> value
    root --> value
    value --> ortho
    root --> ortho
    value --> factor
    root --> factor
```

## Boundaries

The matrix inverse is total at definition level; the proved identities require positive definiteness. The module does not define a pseudoinverse, certify full rank from runtime data, authenticate an SVD or inverse square root, prove a nearest-frame variational property, or bind the matrices to physical states. The real outside consumer is the Löwdin 1950 paper leaf.
