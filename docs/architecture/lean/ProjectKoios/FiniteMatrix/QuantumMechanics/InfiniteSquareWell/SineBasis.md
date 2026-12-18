# Explicit finite sine basis and unit-aware levels

Source: [`ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean). Namespace: `ProjectKoios.QuantumMechanics.Piab1d`. Declaration authority: [manifest](../../../../../../theorem-manifest.md#explicit-finite-sine-basis-and-unit-aware-levels).

## Actual family and basis

A label $k\in\operatorname{Fin}N$ denotes source mode $k+1$, excluding the old natural-index zero and endpoint aliases. Each column is the explicit real-valued sine vector with factor $\sqrt{2/(N+1)}$, embedded in `EuclideanSpace ℂ (Fin N)`. The native complex inner product uses unweighted counting coordinates. The old exponential convention is proved equal to the unscaled sine; it is not reinterpreted as unit normalization.

The actual finite squared-sine sum proves the norm. Distinct increasing real eigenvalues and the Hermitian Dirichlet matrix prove orthogonality. Linear independence and the equality of family cardinality with the complex finrank prove full span. Those proved fields construct `dirichletSineBasis`; its columns retain the prescribed signs, phases and ordering. The construction also handles the empty basis at $N=0$.

```mermaid
flowchart TD
    sums["Generic exact finite sine norm sum"]
    phase["Existing canonical exponential mode<br/>proved sine/normalization bridge"]
    norm["Actual unit norm"]
    eigen["Actual Hermitian eigen-equation<br/>distinct increasing source eigenvalues"]
    basis["Orthonormality and full span<br/>native basis with prescribed columns"]
    energy["Energy-tagged levels and unit-aware eigen-equation<br/>strict order under positive physical scale"]
    sums --> norm
    phase --> norm
    phase --> eigen
    norm --> basis
    eigen --> basis
    eigen --> energy
```

## Construction attachment and downstream retention

The source now shares the existing finite-matrix infinite-square-well owner. [WellParameters](WellParameters.md) proves the actual constructed-parent correspondence; [SpectralDecomposition](SpectralDecomposition.md) adds the named square-unitary full reconstruction, and [RetainedControl](RetainedControl.md) is the already implemented proper selected-column reduction of that same model. The present basis propositions are unchanged; the later reconstruction is not retroactively attributed to their old statements. See the [bounded consolidation record](../../../../../../audit/finite-well-consolidation.md).

## Units and consumers

`dirichletEnergyLevelWithUnits` is the existing typed scale $E_0$ times $(N+1)^2\lambda/2$, where $\lambda=2-2\cos\theta=4\sin^2(\theta/2)$. Consistently converting length, mass and action gives the energy conversion law. The actual unit-aware matrix, after numerical extraction and complexification in the same context, acts on these columns by the corresponding energy level. Strict ordering requires positive length, mass and action; zero scale produces a legitimate algebraic degenerate case, not a positive physical box.

Additional bounded consumers include the central Audit driver and [`tests/lean/Piab1dSineBasis.lean`](../../../../../../../tests/lean/Piab1dSineBasis.lean). The [box contract](../../../../../../tasks/operator-reduction/box-1d.md) uses this explicit family for the implemented proper retained-space construction and subsequent finite obligations. The source imports the generic [counting-sum module](../../../../../../../ProjectKoios/Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean), the unchanged local Spectrum/Units APIs, and native Mathlib symmetry/basis machinery. No competing frame, basis or eigenspace carrier is introduced.

## Limits and provenance

The inspected source states a real finite-basis assertion. The formal model proves its complexification with real-valued columns; it does not infer complex orthogonality from a name. The native decreasing eigenvalue-list adapter, runtime column ordering/authentication and constant-word identity, quadrature normalization, continuum Hilbert-space dilation and partial operator domains remain separate.

The [complete companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex) gives the scalar sums, phase bridge, normalization, orthogonality, span and energy arguments. Source/adaptation identity is [AUD-SRC-068](../../../../../../audit/source-library-provenance.md#aud-src-068); affected checks are [AUD-VAL-195](../../../../../../audit/trusted-base-audit.md#aud-val-195). These are not scientific or publication acceptance records.
