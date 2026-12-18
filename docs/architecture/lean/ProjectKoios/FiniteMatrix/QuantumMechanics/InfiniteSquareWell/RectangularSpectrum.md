# Finite rectangular product-grid box

Source: [`ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean). Namespace: `ProjectKoios.QuantumMechanics.PiabNd`. The axis type can be `Fin 2` or `Fin 3`, but the proofs use an arbitrary finite axis inventory.

## Geometry and actual operator

The preserved construction now lives in [RectangularProblem](RectangularProblem.md); this module is its separate spectral consumer. Adopted rectangular grid data reuse the same physical well and its existing actual one-dimensional axis Hamiltonians, including lower-wall offsets. This is a construction/analysis split, not a replacement model.

Interior indices form the native dependent product `∀ a, Fin (N a)`. The tagged Cartesian coordinate is $x_a=L_a(j_a+1)/(N_a+1)$, proved strictly between zero and each positive side length. There is no periodic quotient or wrapping. The lifted axis Hamiltonian applies the existing actual unit-aware one-dimensional Dirichlet row to coordinate updates along that axis, leaving all other labels fixed. The finite parent is the sum of those linear maps: the unflattened coordinate form of a Kronecker sum, not diagonalization by definition.

```mermaid
flowchart TD
    grid["Native finite nonperiodic grid<br/>unit-tagged interior positions"]
    one["Actual proved 1D sine columns and Dirichlet stencils"]
    geometry["Generic finite product inner-product factorization"]
    basis["Actual normalized product modes<br/>full span and native basis"]
    parent["Actual coordinate-update axis lifts<br/>independent-axis parent sum"]
    energy["Sum of tagged finite axis energies<br/>consistent unit conversion"]
    result["Complete finite product eigenbasis<br/>actual parent action, degeneracies allowed"]
    grid --> parent
    one --> basis
    geometry --> basis
    one --> parent
    one --> energy
    basis --> result
    parent --> result
    energy --> result
```

## Proved spectral data and units

Each product coefficient is the product of the actual normalized axis coefficients. The [generic finite geometry](../../../../../../../ProjectKoios/Mathematics/Analysis/InnerProductSpace/PiL2.lean) proves orthonormality without requiring distinct energies. Actual label cardinality equals complex finrank, giving full span and a native basis with those exact columns. Separating one updated factor reduces the axis action to the proved one-dimensional eigen-equation; summing the actual axis maps gives additive finite energy. Native tagged addition and linear unit conversion prove the energy conversion law when all lengths, common mass and action convert together.

The energy uses finite sine dispersion, not continuum $n_a^2$ energies. A tuple is not an energy-sorted label: controls include exact degeneracy and a lexicographic energy reversal. No retained-sector cutoff or degeneracy-resolution rule follows from this basis. Algebraic empty axes/grids and zero action are covered without calling them physical boxes.

## Same adopted parent and full reconstruction

Canonical matrix representation is proved to act as the actual constructed adopted parent on every state. The full product-basis matrix has the prescribed columns and native square unitarity. The actual intrinsic adopted-parent equation (`FM-ISW-RECT-LEM-008`) is established first. The [shared native eigenbasis representation](../../../Mathematics/Analysis/InnerProductSpace/Spectrum.md), also used by the one-dimensional case, then gives $HU=U\operatorname{diag}(E)$ and the named full reconstruction $H=U\operatorname{diag}(E)U^\dagger$, including degeneracy without energy-sorting tuple labels. See the [full reconstruction companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FM-ISW-RECT-THM-001-full-product-reconstruction.tex), [consolidation source record](../../../../../../audit/finite-well-consolidation.md), and [added construction/spectral controls](../../../../../../../tests/lean/InfiniteSquareWellSpectral.lean). New declarations are in the [root manifest](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding); `AUD-VAL-198` remains the historical integrated whole-build identity; descendant targeted proof-structure validation is separate in `AUD-VAL-199`.

## Consumers and boundaries

Central Audit, [controls](../../../../../../../tests/lean/PiabNdRectangular.lean) and the [model README](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/rectangular-model.md) are the bounded consumers. Status remains in the [manifest](../../../../../../theorem-manifest.md#finite-product-coordinate-geometry-and-rectangular-piabnd). Source/adaptation and affected evidence are [AUD-SRC-070](../../../../../../audit/source-library-provenance.md#aud-src-070) and [AUD-VAL-197](../../../../../../audit/trusted-base-audit.md#aud-val-197). The [complete companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex) supplies the mathematical arguments.

This is a user-authorized finite rectangular extension, not acceptance of a runtime implementation or of continuum analytic formulas as finite-grid values. The adopted specialization explicitly matches the existing SI scalar action; runtime constant/word authentication, oblique inverse-metric mixed derivatives, continuum state/measure/domain transport, native sorted spectra, runtime flattening/solver data and scientific validation remain separate. Existing periodic geometry APIs are not silently given Dirichlet semantics.
