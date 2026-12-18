# Concrete retained-state control

Source: [`ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean`](../../../../../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean). Namespace: `ProjectKoios.QuantumMechanics.Piab1d`. This module fixes the source control $D=8,M=3$, not an arbitrary supplied frame.

## Actual selected space and representation

The first three proved sine states define a complex span. Native `Module.Basis.span` and the induced subspace inner product construct its actual orthonormal basis; native `FiniteFrame.ofOrthonormalBasis` then gives the semantic frame with that exact range. State identity, dimension three and properness in the eight-coordinate ambient space are proved. The canonical ambient representation has the prescribed source columns, native synthesis equal to the semantic embedding, and $J^\dagger J=I_3$.

```mermaid
flowchart TD
    modes["Proved first three source sine states"]
    selected["Actual span and native basis<br/>semantic exact-range frame"]
    J["Canonical ambient representation<br/>prescribed columns, synthesis, Gram identity"]
    P["P = JJᴴ<br/>Hermitian, idempotent, exact selected range"]
    H["Actual unit-aware parent and real energy diagonal<br/>column equations HJ = JD"]
    compressed["JᴴHJ = D<br/>same intrinsic state/operator pairings"]
    invariant["Adjoint intertwining<br/>PH = HP and PHP = JDJᴴ"]
    modes --> selected
    selected --> J
    J --> P
    modes --> H
    J --> compressed
    H --> compressed
    P --> invariant
    H --> invariant
```

The existing [FrameRepresentation](../../../../../../../ProjectKoios/OperatorReduction/FrameRepresentation.lean) supplies coordinate/adjoint correspondence. Native finite-dimensional adjoint range algebra and the actual embedding range prove that $P$ projects onto precisely the prescribed span, not just some rank-three space. No alternate frame, basis, projector theory or scalar carrier is introduced.

## Parent and retained operator

The parent is the extracted and complexified unit-aware eight-coordinate energy matrix; the retained diagonal reads the first three energy-tagged levels in the same supplied context. The actual eigen-equations prove $HJ=JD$, then Gram identity proves $J^\dagger HJ=D$. Hermitian adjoint intertwining proves $PH=HP$, and compatible ambient reconstruction gives $PHP=JDJ^\dagger$. Native semantic state/operator pairings give exactly the same retained matrix.

These matrices have different shapes: $P,H,PHP$ act on eight ambient coordinates, while $D$ acts on three retained coordinates. Only the former projector and state coefficients are dimensionless; $H,D$ are numerical energy readouts, not additional coherent quantity constructions. Positive physical inputs recover the increasing source-energy interpretation. At zero scale the state/projector rank remains three but the Hamiltonian can have rank zero. Commutation at degeneracy does not identify a native spectral-measure projector.

## Same construction, full decomposition and selected columns

The adopted eight-node grid fixes only the representation count, not another physical well. Its actual Hamiltonian equals the parameterized control at the same adopted width, mass and explicit existing SI scalar action. The actual $J$ is proved to be precisely the first three columns of the same full square $U$ from [SpectralDecomposition](SpectralDecomposition.md), and $J^\dagger HJ$ uses that constructed parent itself. Thus proper retained reduction is downstream of full decomposition, not another construction or a replacement for it. The [source/path crosswalk](../../../../../../audit/finite-well-consolidation.md), [new controls](../../../../../../../tests/lean/InfiniteSquareWellSpectral.lean), and [manifest extension](../../../../../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding) identify this addition; fresh integrated checks are `AUD-VAL-198`.

## Consumers, provenance and limits

The bounded consumers are central Audit, [controls](../../../../../../../tests/lean/Piab1dRetainedControl.lean) and the [box contract](../../../../../../tasks/operator-reduction/box-1d.md). Declaration status remains in the [manifest](../../../../../../theorem-manifest.md#concrete-eight-coordinate-three-state-box-retention). Working-source/native API identity is [AUD-SRC-069](../../../../../../audit/source-library-provenance.md#aud-src-069); affected validation is [AUD-VAL-196](../../../../../../audit/trusted-base-audit.md#aud-val-196). The [complete companion](../../../../../../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex) supplies all construction and proof arguments.

This is the source spectral oracle/control, not a novel selection algorithm or authenticated runtime frame. Native decreasing eigenvalue-list correspondence, real/complex residual-API adaptation, runtime physical-constant/word authentication, continuum sampling/projection/partial domains, observables and tolerance acceptance remain separate. No runtime scientific certificate is produced.
