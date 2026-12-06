# `ProjectKoios.BandGauge.Alignment.FiniteFrame`

Source: [`ProjectKoios/BandGauge/Alignment/FiniteFrame.lean`](../../../../../../ProjectKoios/BandGauge/Alignment/FiniteFrame.lean). Declaration namespace: `ProjectKoios.BandGauge.Alignment`. This page mirrors the actual current source path and describes the operator-reduction algebra. Paths, namespaces, declaration kinds, IDs and statements remain unchanged; the two Hermiticity proof bodies now directly reuse Mathlib.

## Role in current operator reduction

The module is exact finite complex matrix mathematics: a rectangular frame $F$, retained-coordinate compression $F^\dagger H F$, ambient reconstruction and right-unitary coordinate changes. It imports native Mathlib mathematics and the local semantic frame representation module, not DFT or a numerical backend. The new `BG-ALIGNMENT-LEM-020` binds this established compression API to supplied actual frame states, a compatible ambient basis and a total linear operator. Its current `BandGauge` placement and the word “operator” do not turn these source-neutral identities into a physical Hamiltonian realization.

The mathematical role belongs on the Math side of the proposed architecture. A future subject-shaped relocation requires a bounded native-API/placement/import review; this documentation does not invent an accepted Mathlib home or move the file. Physical bindings identify actual parent/subspace/basis/observable meaning separately. Numerical bindings must independently establish the hypotheses for actual arrays or apply suitable approximate-frame results. Neither future DFT foundations nor a DFT directory design is a prerequisite for this exact reduction algebra.

## Current API and conditions

| IDs | Declaration role |
|---|---|
| `BG-ALIGNMENT-DEF-001/002` | `ComplexFrame`, exact `IsOrthonormalFrame`: $F^\dagger F=I$ |
| `BG-ALIGNMENT-DEF-003/004` | `frameProjector` $FF^\dagger$ and right retained-unitary frame change $F\mapsto FU$ |
| `BG-ALIGNMENT-DEF-005/006` | `compressOperator` $F^\dagger H F$ and `reconstructCompressedOperator` $F(F^\dagger H F)F^\dagger$ |
| `BG-ALIGNMENT-THM-001/002` | $FF^\dagger$ is Hermitian for any frame; it is idempotent under exact frame orthonormality |
| `BG-ALIGNMENT-THM-003/004` | unitary right action preserves orthonormality when supplied, and leaves the ambient projector unchanged |
| `BG-ALIGNMENT-THM-005/006` | compressed-coordinate unitary covariance; Hermiticity transfer from the ambient operator |
| `BG-ALIGNMENT-THM-007/008` | reconstruction equals the projector sandwich and is invariant under right-unitary retained-coordinate change |
| `BG-ALIGNMENT-THM-009/010` | under exact orthonormality, the projector fixes the frame and its compression is the retained identity |
| `BG-ALIGNMENT-LEM-020` | the existing coordinate sandwich equals intrinsic matrix elements of a supplied semantic state frame and operator |

The file preserves six named constructions (including an abbreviation) and ten historically established theorem IDs, and adds one supporting state-binding lemma. Their existing presentation kinds, names and propositions remain intact. Exact status is in the [manifest](../../../../../theorem-manifest.md), not inferred from this architecture page. Index types are finite; this is not a statement about discretizing continuum space. Matrix dimensions and the right-action convention remain explicit.

## Formal-library reuse and mathematical credit

`frameProjector_isHermitian` (`BG-ALIGNMENT-THM-001`) directly uses `Matrix.isHermitian_mul_conjTranspose_self`. `compressOperator_isHermitian` (`BG-ALIGNMENT-THM-006`) directly uses `Matrix.isHermitian_conjTranspose_mul_mul`. Both native declarations already prove the required propositions without an orthonormality premise; the local proof only unfolds the existing frame notation. The [pinned API map](../../../../../api-maps/operator-reduction.md) records native projection, norm, adjoint, coordinate-composition and Rayleigh foundations, with the unverified endpoint boundaries kept explicit.

These are standard matrix identities, not original mathematics attributed to the local implementation author. “Source-neutral” describes independence from a particular application, not novelty or absence of antecedents. Reading and mathematical citations follow the References PDF → Ingestion transcript → `projectkoios-notes` → relevant formal statements sequence. This API inspection does not complete that reading process or a literature crosswalk.

## Dependency and application boundary

Direct imports are `Mathlib.Analysis.Matrix.Normed`, `Mathlib.LinearAlgebra.Matrix.Hermitian`, `Mathlib.LinearAlgebra.UnitaryGroup` and `ProjectKoios.OperatorReduction.FrameRepresentation`. Existing consumers include approximate compression, mixed-norm and ordered spectral transfers, alignment/gauge results and work-specific bindings. The [operator/frame task](../../../../../tasks/ksdft2effmass/theory/operator-alignment/index.md) and [higher-rank plan](../../../../../BandGauge/higher-rank-composite-band-formalization-plan.md) record their actual source/application obligations; this page does not claim those are complete.

The arrows below are actual direct imports, from consumer to dependency, for this bounded slice—not a whole-repository import audit.

```mermaid
flowchart TD
    approximate["BandGauge.Projection.ApproximateCompression"] --> frame["BandGauge.Alignment.FiniteFrame<br/>exact complex matrix algebra"]
    frame --> normed["Mathlib.Analysis.Matrix.Normed"]
    frame --> hermitian["Mathlib.LinearAlgebra.Matrix.Hermitian"]
    frame --> unitary["Mathlib.LinearAlgebra.UnitaryGroup"]
    frame --> semantic["OperatorReduction.FrameRepresentation<br/>supplied state/basis/operator binding"]
```

In particular, [`ApproximateCompression.lean`](../../../../../../ProjectKoios/BandGauge/Projection/ApproximateCompression.lean) consumes the exact frame API to separate frame mismatch, projector-sandwich mismatch and invariant-range reproduction residuals. Its norm and extra assumptions must not be silently replaced by the exact algebra here. A finite matrix is not an authenticated runtime frame, and a matrix identity is not eigensolver accuracy, band ordering, physical-model adequacy or numerical convergence.

## Current scope

Operator reduction is the active work. The [Kohn–Sham local-XC plan](../../../../../tasks/dft/kohn-sham/local-xc/index.md) is deferred future DFT work, not the architecture driver or a prerequisite for this module. Working `Ragasa2026A` developments remain in place and in progress. The additive state binding is [source `AUD-SRC-062`](../../../../../audit/source-library-provenance.md#aud-src-062) / [validation `AUD-VAL-182`](../../../../../audit/trusted-base-audit.md#aud-val-182). No repository-wide migration, new physics/Math carrier, runtime execution or source publication change is introduced.
