# `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Initialization`

## Source scope

This module binds [SouzaMarzariVanderbilt2001, Eqn. (22)]'s projection and [SouzaMarzariVanderbilt2001, Eqn. (23)]'s orthonormalization in finite coordinates; the [preserved source equations](../../../../../../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/source-equations.md) keep their separate roles visible. It projects supplied trial-orbital columns into an exact outer-window orthonormal frame and identifies the source initialization with the Löwdin 1950 symmetric inverse-square-root construction.

## Source-to-Lean map

| Source | Lean |
| --- | --- |
| Outer-window Bloch states $\psi_{m\mathbf k}$ | `outerFrame : ComplexFrame Ambient Outer` |
| Trial orbitals $g_n$ | `trialOrbitals : ComplexFrame Ambient Trial` |
| $A_{mn}=\langle\psi_{m\mathbf k},g_n\rangle$ | `trialProjectionCoefficients outerFrame trialOrbitals` |
| $\phi_{n\mathbf k}=\sum_m A_{mn}\psi_{m\mathbf k}$ | `projectedTrialFrame outerFrame trialOrbitals` |
| $S=A^\dagger A$ | `projectedTrialOverlap outerFrame trialOrbitals` |
| $\psi^{(0)}=\phi S^{-1/2}$ | `lowdinInitialFrame outerFrame trialOrbitals` |
| Exact orthonormality | `lowdinInitialFrame_isOrthonormal` |

## API

- `SMV2001-INITIALIZATION-DEF-001` — trial projection coefficients.
- `SMV2001-INITIALIZATION-DEF-002` — projected trial frame.
- `SMV2001-INITIALIZATION-DEF-003` — projected coefficient overlap.
- `SMV2001-INITIALIZATION-DEF-004` — source-shaped Löwdin initial frame.
- `SMV2001-INITIALIZATION-LEM-001` — projected-frame Gram matrix equals the source overlap.
- `SMV2001-INITIALIZATION-LEM-002` — equation (23) outer-frame coefficient form.
- `SMV2001-INITIALIZATION-LEM-003` — equality with the Löwdin 1950 source adapter.
- `SMV2001-INITIALIZATION-LEM-004` — exact orthonormality under positive-definite overlap.
- `SMV2001-INITIALIZATION-LEM-005` — reconstruction of the projected trial frame.

## Dependency schematic

```mermaid
flowchart TD
    outer["Outer-window orthonormal frame B"]
    trials["Trial-orbital frame G"]
    coefficients["Projection coefficients A = BᴴG"]
    projected["Projected frame Phi = BA"]
    overlap["Source overlap S = AᴴA"]
    gram["Exact identity PhiᴴPhi = S"]
    source["SMV initial frame Q = BA sqrt(S)⁻¹"]
    lowdin["Löwdin symmetric orthonormalization"]
    rank["Positive-definite overlap"]
    ortho["Exact conclusion QᴴQ = I"]
    factor["Exact reconstruction Q sqrt(S) = Phi"]
    outer --> coefficients
    trials --> coefficients
    coefficients --> projected
    coefficients --> overlap
    outer --> gram
    projected --> gram
    overlap --> gram
    projected --> source
    overlap --> source
    gram --> lowdin
    source --> lowdin
    rank --> lowdin
    lowdin --> ortho
    lowdin --> factor
```

## Assumption and authority boundary

[SouzaMarzariVanderbilt2001, Eqn. (23)] uses $S=A^\dagger A$ for the full projected Gram matrix, whereas [Lowdin1950NonOrthogonality, Eqn. (1)] uses $S$ for the overlap correction satisfying $I+S=G$. The source adapter preserves these distinct conventions rather than identifying the two symbols.

The outer frame must be exactly orthonormal, and the source overlap $A^\dagger A$ must be positive definite. Positive definiteness is the exact finite full-projected-rank condition. The declarations remain mathematically total for an empty trial-label type, while a source-facing use must separately establish the intended positive band count. The module consumes a common ambient coordinate representation and does not authenticate the physical Bloch states, energy window, localized trials, projection data, numerical rank, SVD, inverse square root or floating-point output. It proves neither the SVD formula printed after equation (23), a rank-deficient pseudoinverse rule, the subsequent nonlinear iteration, inner-window constraints, Wannier localization nor material adequacy.
