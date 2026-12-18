# Unit-aware finite Dirichlet box

Source: [`ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean). Namespace: `ProjectKoios.QuantumMechanics.Piab1d`. Declaration authority: [manifest](../../../../../../theorem-manifest.md#unit-aware-finite-dirichlet-box).

## Model and mathematics boundary

This finite-model binding imports Physlib's `Units.WithDim.Energy` and the existing local `Piab1d.FiniteDifference`. It constructs the energy scale $E_0=a^2/(mL^2)$ from dimension-tagged length, mass and action. This parameterized factory leaves action free; [WellParameters](WellParameters.md) separately proves its exact specialization to the adopted construction's existing SI scalar $\hbar$, without runtime word authentication. Positive length, mass and action make the scale positive; the algebraic constructors also retain real division's totalized zero cases.

The matrix is $H_N=E_0\bar H_N$, where $\bar H_N$ is the unchanged scalar Dirichlet matrix at spacing $1/(N+1)$ and kinetic coefficient $-1/2$. The entire homogeneous matrix carries the energy dimension. Numerical coefficients remain real; energy quantities are not made into a field to run spectral algebra.

```mermaid
flowchart TD
    quantities["Physlib length, mass and action quantities"]
    scale["Dimension-checked energy scale<br/>value, positivity and unit covariance"]
    matrix["Energy-valued finite Hamiltonian"]
    scalar["Existing real Dirichlet matrix<br/>spacing L/(N+1), coefficient -a²/(2m)"]
    coherent["HasDimension-certified Hamiltonian<br/>one value per consistent unit context"]
    quantities --> scale
    scale --> matrix
    matrix --> scalar
    matrix --> coherent
```

The scalar bridge assumes positive length and mass; it allows zero action and an empty finite index set. The unit laws apply to arbitrary Physlib LTMCT unit choices in a fixed dimensionless coefficient basis. Unit conversion is not frame-gauge conjugation. The `Dimensionful` constructors evaluate every input at the same unit choice and include the actual output consistency proof.

## Consumers and limits

The current bounded consumers are the central Audit driver and [`tests/lean/Piab1dUnits.lean`](../../../../../../../tests/lean/Piab1dUnits.lean). The [box contract](../../../../../../tasks/operator-reduction/box-1d.md#checked-finite-units-boundary) uses the finite sign/scale bridge. The normalized finite basis and full decomposition are now separate implemented downstream layers; continuum obligations remain open. The authorized [consolidation](../../../../../../audit/finite-well-consolidation.md) relocates import ownership while retaining the earlier mathematical API and namespace.

Spatial sampling, measures, continuum Hilbert-space dilation, partial operator domains, continuum self-adjointness/completeness, runtime constant identity, temperature/observable/tolerance conversion and runtime arithmetic remain separate. A quantity's dimension does not establish positivity, source authenticity or physical adequacy.

## Proof and provenance

The [complete companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex) proves the five supporting lemmas and both coherent-quantity constructions. Native API identity and adaptation limits are [AUD-SRC-067](../../../../../../audit/source-library-provenance.md#aud-src-067); affected compilation and audit are [AUD-VAL-194](../../../../../../audit/trusted-base-audit.md#aud-val-194). These records do not assign publication or scientific-acceptance status.
