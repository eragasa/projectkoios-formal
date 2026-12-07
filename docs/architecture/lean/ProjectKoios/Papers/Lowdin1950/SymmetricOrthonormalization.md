# `ProjectKoios.Papers.Lowdin1950.SymmetricOrthonormalization`

## Source scope

This module records [Lowdin1950NonOrthogonality, Eqn. (1)]'s correction, [Lowdin1950NonOrthogonality, Eqn. (15)]'s construction and [Lowdin1950NonOrthogonality, Eqn. (17)]'s orthonormality in finite complex coordinates. The series in [Lowdin1950NonOrthogonality, Eqn. (16)] is not formalized; the [preserved equations](../../../../../../ProjectKoios/Papers/Lowdin1950/source-equations.md) keep these roles distinct. It binds the source overlap convention $S_{\mu\nu}=\langle\phi_\mu,\phi_\nu\rangle-\delta_{\mu\nu}$ to the established column-frame coordinate model and the reusable inverse-square-root orthonormalization API.

## Source-to-Lean map

| Source | Lean |
| --- | --- |
| Orbital family $\phi_\mu$ | `ComplexFrame Ambient Orbital` |
| $S_{\mu\nu}=\langle\phi_\mu,\phi_\nu\rangle-\delta_{\mu\nu}$ | `overlapCorrection frame = frameᴴ * frame - 1` |
| $I+S$ | `frameᴴ * frame` |
| $\boldsymbol\varphi=\boldsymbol\phi(I+S)^{-1/2}$ | `symmetricOrthonormalization frame` |
| $\langle\varphi_\mu,\varphi_\nu\rangle=\delta_{\mu\nu}$ | `symmetricOrthonormalization_isOrthonormal` |

## API

- `LOWDIN1950-ORTHONORMALIZATION-DEF-001` — `overlapCorrection`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-001` — `one_add_overlapCorrection`.
- `LOWDIN1950-ORTHONORMALIZATION-DEF-002` — `symmetricOrthonormalization`.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-002` — bridge to the source-neutral construction.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-003` — exact orthonormality under positive-definite Gram data.
- `LOWDIN1950-ORTHONORMALIZATION-LEM-004` — reader-derived reconstruction from [Lowdin1950NonOrthogonality, Eqn. (15)], not a second inverse identity printed there.

## Dependency schematic

```mermaid
flowchart TD
    frame["Finite coordinate frame F"]
    overlap["Source overlap correction S = FᴴF - I"]
    gram["Source identity I + S = FᴴF"]
    generic["Reusable inverse-square-root orthonormalization"]
    source["Source-shaped symmetric orthonormalization"]
    pos["Explicit positive-definite Gram premise"]
    ortho["Exact source conclusion QᴴQ = I"]
    factor["Inverse relation Q sqrt(FᴴF) = F"]
    frame --> overlap
    overlap --> gram
    frame --> generic
    gram --> source
    generic --> source
    source --> ortho
    pos --> ortho
    source --> factor
    pos --> factor
```

## Assumption and authority boundary

Positive definiteness makes the source’s implicit linear-independence requirement explicit. The paper states that orthonormality is easily verified using equation (1); the Lean proof expands that Gram calculation through the reusable CFC square-root result. The module does not attribute rectangular-polar terminology, a nearest-frame theorem, power-series convergence, numerical rank handling, continuum orbital analysis or the paper’s ionic-crystal claims to equations (15)–(17).
