# `ProjectKoios.DensityFunctionalTheory.KohnSham.LocalDensity`

Source: [`ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean`](../../../../../../ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean). Declaration namespace: `ProjectKoios.DensityFunctionalTheory.KohnSham`. This page mirrors the current source file, not a proposed `Physics/` destination. No source, import, name, proposition or proof status changes with this documentation.

## Mathematical and physical role

The module owns the chosen local-density exchange-correlation expressions, inverse-distance Hartree/effective potentials and conditional calculus/energy consequences associated with Kohn–Sham Section II.A. It uses the adopted `Space 3` and volume measure in the recorded Hartree atomic-coordinate convention. It does not identify the chosen local approximation with the exact exchange-correlation remainder from `FunctionalDecomposition.lean`.

The scalar local energy density is $g(u)=u\epsilon_{\mathrm{xc}}(u)$ and its chemical potential is the ordinary real derivative $\mu_{\mathrm{xc}}(u)=g'(u)$. The integral directional derivative along $n_t=n+t\eta$ is proved under the actual neighborhood, path/derivative measurability, initial integrability, integrable envelope and a.e. along-path differentiability hypotheses. These are exact real/measure-theoretic statements, not quadrature, floating-point execution or general Fréchet differentiability on a density space.

## Declaration families

The file owns **ten definitions and eight supporting lemmas**, all under its established namespace. Exact status and assumptions remain in the [declaration manifest](../../../../../theorem-manifest.md).

| IDs | Current role |
|---|---|
| `DFT-KS-LDA-DEF-001/002/005` | local energy density, ordinary chemical potential and chosen integral local XC energy |
| `DFT-KS-LDA-LEM-001/002/007` | product-rule expansion and conditional local directional derivative; the six-declaration pilot surface together with the definitions above |
| `DFT-KS-LDA-DEF-003/004/006/007/008` | Coulomb kernel, Hartree energy/potential, electrostatic and effective potentials |
| `DFT-KS-LDA-DEF-009/010` | total LDA energy and local double-counting correction |
| `DFT-KS-LDA-LEM-003/004/005` | a.e. profile congruence and exact effective-potential expansion |
| `DFT-KS-LDA-LEM-006/008` | energy identity under supplied spectral band balance; particle-number integral preservation under integrable zero-mass directions |

Totalized integrals and `deriv` do not prove finiteness or differentiability. Path nonnegativity, physical XC validity, the kinetic/Hartree variations needed for full stationarity, a concrete admissible density domain and general SCF convergence are not supplied by this module. The conditional band-sum input must not become a derived spectral theorem during documentation or migration.

## Imports and bounded consumers

Current direct imports are `ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumDensity`, `Mathlib.Analysis.Calculus.Deriv.Mul` and `Mathlib.Analysis.Calculus.ParametricIntegral`. Generic product/chain and dominated-integral calculus is reused from Mathlib; no second calculus framework is defined.

The current direct local importers are `ProjectKoios.DensityFunctionalTheory.KohnSham.AtomicOperator`, `ProjectKoios.DensityFunctionalTheory` and `ProjectKoios.Audit`. `FiniteOperator` is a bounded transitive consumer through `AtomicOperator`. This is a source-level import observation, not a claim that imports have been minimized or that the environment has been recompiled for this documentation pass. The owning Lean module retains its actual source-defined proof schematic.

## Source and argument scope

W. Kohn and L. J. Sham, *Self-Consistent Equations Including Exchange and Correlation Effects* (1965), DOI `10.1103/PhysRev.140.A1133`, Section II.A, especially (2.3), (2.6), (2.7) and (2.10). Existing source identities are [`AUD-SRC-030`](../../../../../audit/source-literature.md#aud-src-030) and [`AUD-SRC-032`](../../../../../audit/source-literature.md#aud-src-032--kohnsham-local-equations-and-actual-operator-binding); the [source/API map](../../../../../api-maps/kohn-sham-1965.md) preserves partial coverage and remaining analytic obligations.

The ordinary derivative definition and local conditional integral calculation do not complete the source's total constrained-Euler argument (2.5), establish essential self-adjointness or prove solution existence. Source-step fidelity, formal proof checking, canonical References identity and scientific acceptance remain separate.

## Separate migration plan

The [local-XC declaration/import pilot](../../../../../tasks/dft/kohn-sham/local-xc/index.md) records the prospective Math/Physics/Papers placement and exact six-declaration assumptions, with a proposed minimum whole-file move and its consumers. It is a **deferred future DFT draft**, not the current architecture pilot or an approved whole-file move. Operator reduction is current; current source paths and the working `Ragasa2026A` family are not changed.
