# Löwdin 1950 source leaf

This leaf records the finite matrix content of [Lowdin1950NonOrthogonality, Eqn. (1)], [Lowdin1950NonOrthogonality, Eqn. (15)] and [Lowdin1950NonOrthogonality, Eqn. (17)] from Per-Olov Löwdin, “On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions in the Theory of Molecules and Crystals,” *Journal of Chemical Physics* **18**(3), 365–375 (1950), DOI [10.1063/1.1747632](https://doi.org/10.1063/1.1747632).

## Inspected source

- Local AIP scan SHA-256: `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`.
- Article extent: printed pp. 365–375 on physical PDF pp. 2–12; physical PDF p. 1 is a publisher cover and physical PDF p. 2 begins with the preceding article’s tail.
- Covered locators: equation (1), printed p. 365 / physical PDF p. 2; equations (15)–(21), printed p. 367 / physical PDF p. 4. The Lean declarations formalize equations (15)–(17); equations (18)–(21) are contextual evidence for how Löwdin uses and interprets the transformed orbitals.
- Access boundary: the local source was inspected lawfully for reading. No PDF or transcript bytes are stored in this repository.

## Covered argument

For a finite complex column frame $F$, define the source overlap correction

$$
S=F^{\dagger}F-I.
$$

Then

$$
I+S=F^{\dagger}F.
$$

The source-shaped symmetric orthonormalization is

$$
Q=F\left(\sqrt{I+S}\right)^{-1}.
$$

Under the explicit modern hypothesis that the Gram matrix $F^{\dagger}F$ is positive definite, the formalization proves

$$
Q^{\dagger}Q=I
$$

and

$$
Q\sqrt{F^{\dagger}F}=F.
$$

The positive-definiteness premise is the finite exact full-column-rank condition. Löwdin uses the inverse square root without spelling out this assumption in modern rank language.

## Formal ownership

Reusable source-neutral mathematics is in [`Orthonormalization.lean`](../../Mathematics/ForMathlib/Analysis/Matrix/Orthonormalization.lean):

- `MATH-MATRIX-ORTHONORMALIZATION-DEF-001` — `ProjectKoios.Matrix.inverseSqrtOrthonormalization`.
- `MATH-MATRIX-ORTHONORMALIZATION-LEM-001` — `ProjectKoios.Matrix.inverseSqrtOrthonormalization_isOrthonormal`.
- `MATH-MATRIX-ORTHONORMALIZATION-LEM-002` — `ProjectKoios.Matrix.inverseSqrtOrthonormalization_mul_sqrt_gram`.

The source binding is in [`SymmetricOrthonormalization.lean`](SymmetricOrthonormalization.lean):

- `LOWDIN1950-ORTHONORMALIZATION-DEF-001` — `ProjectKoios.Papers.Lowdin1950.overlapCorrection`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-001` — `ProjectKoios.Papers.Lowdin1950.one_add_overlapCorrection`.
- `LOWDIN1950-ORTHONORMALIZATION-DEF-002` — `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-002` — `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_eq_inverseSqrtOrthonormalization`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-003` — `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_isOrthonormal`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-004` — `ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_mul_sqrt_gram`.

The complete source-facing orthonormality proof dossier is [`LOWDIN1950-ORTHONORMALIZATION-LEM-003-symmetric-orthonormalization.tex`](../../../proofs/Papers/Lowdin1950/LOWDIN1950-ORTHONORMALIZATION-LEM-003-symmetric-orthonormalization.tex). Exact identity-frame and nonorthogonal invertible-shear controls are in [`tests/lean/Lowdin1950.lean`](../../../tests/lean/Lowdin1950.lean).

## Preserved source equations

[The numbered source equations](source-equations.md) distinguish the forward construction [Lowdin1950NonOrthogonality, Eqn. (15)], the unproved series [Lowdin1950NonOrthogonality, Eqn. (16)] and the orthonormality statement [Lowdin1950NonOrthogonality, Eqn. (17)]. Reconstruction by the positive Gram square root is reader-derived here, not a second identity printed in Eqn. (15). `Lowdin1950NonOrthogonality` is dossier-local display metadata, not a References-owned accepted citekey.

## Source and proof ownership

Löwdin defines the overlap entries directly as $S_{\mu\nu}=\langle\phi_\mu,\phi_\nu\rangle-\delta_{\mu\nu}$ and writes the transformed row of orbitals as $\boldsymbol\varphi=\boldsymbol\phi(I+S)^{-1/2}$. He states that orthonormality is easily verified using equation (1), without printing the expanded matrix multiplication. Equations (18)–(21) then use the orthonormalized functions for molecular-orbital coefficients and transformed Hamiltonian matrix elements; this contextual passage is cited but not separately formalized here.

The Lean source adapter formalizes those equations in a finite coordinate model. The reusable proof is an independently checked expansion using the positive continuous-functional-calculus square root, Hermiticity, invertibility from positive definiteness, and exact nonsingular matrix inverse laws. The identification with a full-rank rectangular polar factorization is a modern interpretation; it is not terminology or a separate theorem printed by Löwdin.

## Relation to Souza–Marzari–Vanderbilt 2001

Souza, Marzari, and Vanderbilt use symmetric Löwdin orthonormalization for projected trial orbitals in equations (22)–(23). This leaf supplies the historical source convention and exact finite matrix result consumed by [`Initialization.lean`](../SouzaMarzariVanderbilt2001/Initialization.lean), which binds the SMV projection coefficients and overlap matrix to this construction.

## Exclusions

This leaf does not formalize:

- convergence of Löwdin’s binomial inverse-square-root series;
- rank-deficient pseudoinverse or threshold behavior;
- a closest-frame or Procrustes variational theorem;
- runtime SVD, inverse-square-root or floating-point authentication;
- continuum orbital function spaces or the infinite periodic-crystal limit;
- the paper’s transformed Hamiltonian, Heitler–London determinant calculations, ionic-crystal numerics, repulsive-force claim or Cauchy-relation interpretation;
- smoothness, topology, Wannier localization or material adequacy.

## Integration boundary

The frozen `work/smv2001-spillage` source was reconciled with shared `main` while preserving Higham work. The root [declaration manifest](../../../docs/theorem-manifest.md#source-mirrored-module-manifests), named Audit reports and compendium own their respective authorities. Source boundaries are in [`AUD-SRC-064`](../../../docs/audit/source-literature.md#aud-src-064); integration-tree validation and review are in [`AUD-VAL-190`](../../../docs/audit/trusted-base-audit.md#aud-val-190). No source acceptance, scientific claim, publication, staging, commit or push follows from that integration.
