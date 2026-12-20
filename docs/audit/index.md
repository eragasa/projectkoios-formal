# Audit documentation

This directory owns repository audit records and derived audit views. These documents record trust,
dependency, provenance, and compiled-declaration evidence; they do not establish scientific
validation, publication authority, or runtime numerical correctness.

## Current audit records

| Document | Purpose | Authority boundary |
|---|---|---|
| [`dependency-audit.md`](dependency-audit.md) | immutable dependency identities, adoption decisions, API roles, and revalidation boundaries | dependency selection and compatibility, not theorem status or physical applicability |
| [`trusted-base-audit.md`](trusted-base-audit.md) | trusted-base policy, validation gates, and current evidence identified by stable `AUD-VAL-*` records | compilation and axiom evidence, not scientific or publication acceptance |
| [`validation-history.md`](validation-history.md) | superseded and tranche-specific build and audit evidence identified by stable `AUD-HIST-*` records | historical evidence for its recorded tree only, not current-tree validation |
| [`source-audit.md`](source-audit.md) | inventory and status vocabulary for stable `AUD-SRC-*` provenance records | routing and record identity, not transfer of source or scientific authority |
| [`source-literature.md`](source-literature.md) | literature and primary-source inspections | inspected statements and identity limits only |
| [`source-publications.md`](source-publications.md) | publication and manuscript inspections | inspected publication bytes and locators, not publication authority |
| [`source-owner-repositories.md`](source-owner-repositories.md) | owner-repository and computational-contract inspections | inspected source bytes and contract scope, not runtime or scientific validation |
| [`source-library-provenance.md`](source-library-provenance.md) | external proof provenance and internal source-neutral derivations | proof-source attribution and internal provenance only |

## Query routing

| Question | Read first | Then consult |
|---|---|---|
| What is pinned, adopted, or deliberately not adopted? | [`dependency-audit.md`](dependency-audit.md) | `lake-manifest.json` and the linked `AUD-VAL-*` evidence |
| Which checks passed for which source tree? | [`trusted-base-audit.md`](trusted-base-audit.md) | [`validation-history.md`](validation-history.md) only for older tranches |
| Which exact external bytes or publication locators were inspected? | [`source-audit.md`](source-audit.md) | the detailed `AUD-SRC-*` record linked from its inventory |
| What is the formal status and presentation kind of a declaration? | [`../theorem-manifest.md`](../theorem-manifest.md) | `ProjectKoios/Audit.lean` for named axiom reports |
| What directly depends on a declaration? | [`declaration-dependency-graph.md`](declaration-dependency-graph.md) | the compiled environment and declaration manifest |
| What may be claimed in a publication? | [`../publication-crosswalk.md`](../publication-crosswalk.md) | [`../authority-boundaries.md`](../authority-boundaries.md) and the relevant source record |

Current records supersede historical records only for the scope they explicitly cover. Historical
validation must not be read as current-tree evidence, and source records must not be read as theorem
or publication status.

## Derived audit views

| Document | Purpose | Authority boundary |
|---|---|---|
| [`declaration-dependency-graph.md`](declaration-dependency-graph.md) | procedure and interpretation for generating a read-only dependency graph from an already validated compiled audit environment | derived graph view only; the Lean environment and declaration manifest remain authoritative |

## Local integration receipts

- [`worktree-consolidation-2026-12.md`](worktree-consolidation-2026-12.md): the 2026-12-18 local finite-well integration, exact preservation of other dirty checkouts, source-qualified audit-ID collisions and pruning of nonexistent-worktree administration; a point-in-time receipt, not a competing status ledger or a claim that every feature tree is merged.

The bounded Higham successor is recorded in [AUD-VAL-228](trusted-base-audit.md#aud-val-228), with preserved isolated evidence under [AUD-HIST-007](validation-history.md#aud-hist-007). Original candidate IDs are source-qualified in [the historical projection](higham-isolated-history.md), not aliases for the canonical finite-well records.

The bounded Wannier-initialization successor is recorded in [AUD-VAL-229](trusted-base-audit.md#aud-val-229), with [AUD-HIST-008](validation-history.md#aud-hist-008) routing its qualified original history. Existing mathematical/checker code is adopted selectively; the Python-policy/source-reader migration and historical numerical-capture wrapper remain preserved outside this batch.

The first bounded Fourier successor integrates variable character mixing and the onsite relative-gauge criterion under [AUD-VAL-230](trusted-base-audit.md#aud-val-230), with [AUD-HIST-009](validation-history.md#aud-hist-009) qualifying candidate records 206/207. It does not adopt the remaining mesh/compression, thermal or search/resource stacks. An inherited unused-argument lint finding is disclosed rather than suppressed.

## Related authoritative records

- [`../theorem-manifest.md`](../theorem-manifest.md): declaration identity, presentation kind, and
  theorem status.
- [`../authority-boundaries.md`](../authority-boundaries.md): separation of formal, computational,
  scientific, and publication authority.
- [`../formal-vs-numerical-evidence.md`](../formal-vs-numerical-evidence.md): formal and numerical
  evidence boundary.
- [`../publication-crosswalk.md`](../publication-crosswalk.md): publication-facing statement
  correspondence.
- [`../reference-crosswalk-policy.md`](../reference-crosswalk-policy.md): reference identity and
  evidence policy.

## Compression/invariance consolidation

[Current bounded checking](trusted-base-audit.md#aud-val-231), [internal source provenance](source-library-provenance.md#aud-src-079) and [qualified historical routing](validation-history.md#aud-hist-010) distinguish the existing compression/invariance adoption from its preserved donor and later stacks. The broader wrapper was interrupted, not passed; selected controls and complete named-Audit evidence are recorded separately.

## Uniform-mesh aliasing consolidation

[Current bounded checking](trusted-base-audit.md#aud-val-232), [internal formal provenance](source-library-provenance.md#aud-src-080) and [qualified original 214](validation-history.md#aud-hist-011) cover only the preserved aliasing owner and two exact controls. The historical numerical reconstruction and weighted lifts remain separate; no current numerical replay or material-validation claim is made.

## Supplied weighted-lift readiness

[Current readiness and bounded checking](trusted-base-audit.md#aud-val-233) and [preserved source identity](source-library-provenance.md#aud-src-081) cover the existing weighted-lift owner, new exact controls and missing audit metadata. No historical validation record is invented. Per-term normalization and explicit adjoint reindexing remain separate premises; no weights, representatives or numerical reconstruction are selected.

## Ordered-band gauge-invariance consolidation

[Current formal checks](trusted-base-audit.md#aud-val-234), [internal provenance](source-library-provenance.md#aud-src-082) and [qualified original 213](validation-history.md#aud-hist-012) cover only the preserved BandSpectrum owner and three exact controls. Complete descending spectra retain multiplicities; plotting-reference cancellation concerns labeled differences, not absolute energy-zero alignment. The historical saved-data check is not rerun or reauthenticated.

## Independent binary-mode occupations

[Current bounded checks](trusted-base-audit.md#aud-val-235), [internal/native provenance](source-library-provenance.md#aud-src-083) and [qualified original 210](validation-history.md#aud-hist-013) cover only the preserved FermiDirac owner and five exact controls. Partition factorization and native expectations use the supplied full binary independent-mode model; the positive-temperature guard does not establish a zero-temperature limit. Chemical-potential existence/uniqueness, thermal-density covariance, material binding and runtime certification remain separate.

## Finite weighted chemical potential

[Current bounded checks](trusted-base-audit.md#aud-val-236), [internal/native provenance](source-library-provenance.md#aud-src-084) and [qualified original 211](validation-history.md#aud-hist-014) cover only ChemicalPotential and five preserved controls. Positive inverse temperature, nonnegative weights and positive capacity give strict increase and the exact open range; an interior target gives one chemical potential at positive absolute temperature. The unit-weight native observable bridge is separate. No numerical root, material normalization, thermal-density covariance or runtime certificate is inferred.

## Joint finite thermal trace covariance

[Current checks](trusted-base-audit.md#aud-val-237), [provenance](source-library-provenance.md#aud-src-085) and [qualified original 212](validation-history.md#aud-hist-015) cover only ThermalDensity and three exact controls. One-particle occupation and supplied observable transform jointly on the same fiber. The identity-observable count repeats each mesh weight over all spectral modes and yields the same unique chemical potential under the stated positive-temperature/interior/nonnegative-weight premises. Neither a real-space density observable nor material/runtime certification is constructed; the unpaired control is only a matrix-trace witness.

## Maintenance rules

- Keep current dependency identity and adoption decisions in `dependency-audit.md`.
- Keep current validation commands, tree scope, build-reuse statements, and audit coverage in
  `trusted-base-audit.md`; keep superseded or tranche-specific evidence in `validation-history.md`.
- Keep source-record routing and status in `source-audit.md`; keep repository, revision, path, hash,
  access mode, dirty-state limits, and authority boundaries in the linked detailed record.
- Do not recycle stable `AUD-DEP-*`, `AUD-VAL-*`, `AUD-HIST-*`, or `AUD-SRC-*` identifiers.
- Do not duplicate detailed build histories across audit files; link to the owning record.
- Distinguish targeted validation from repository-wide builds and identify reused evidence
  explicitly.
- Generated dependency graphs, PDFs, logs, and build state remain ignored and untracked.
