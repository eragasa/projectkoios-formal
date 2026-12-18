# Proposed proofs

This directory records candidate mathematical statements, their usefulness, assumptions, selection gates and relative priority. It is not a second execution queue, declaration manifest, source catalog or collection of completed proof dossiers. The [single cross-track queue](../tasks/index.md#current-priority) still governs scheduling; recording or ranking a proposal does not authorize implementation or protected actions.

All entries below are **proposed and not implemented by this catalog**. Existing supporting results retain their exact status in the [declaration manifest](../theorem-manifest.md). Do not reserve theorem IDs, add assumed endpoints or describe a proposal as proved merely because its mathematics is familiar.

## Relative priorities

These priorities compare the listed proposals with each other. None is automatically the next benchmark prerequisite.

| Relative priority | Proposal | Why / selection gate |
| --- | --- | --- |
| **First, when a concrete representation needs it** | [Tall full-column-rank polar conditioning](higham-polar-conditioning.md#tall-full-column-rank) | Useful for nonorthogonal trial/basis maps and orthonormalization; select only with an actual consumer and a correct ambient-inner-product/overlap contract |
| **Later, for an explicit rank-restricted consumer** | [Positive-spectrum conditioning](higham-polar-conditioning.md#positive-spectrum) | Useful for selected supports or pseudoinverses; require exact rank, a reported null space and a clear distinction from ordinary condition numbers |
| **Lowest, convention/interface work** | [Extended condition numbers for singular square matrices](higham-polar-conditioning.md#singular-extended) | Mainly consistent noninvertibility signaling; select only when a shared API actually needs an extended-infinite result |

The preserved [Higham numerical-certification follow-ups](higham-numerical-certification.md) distinguish the production clipping binding, separate diagonal-shift certificate, exact Newton convergence and conditional finite-precision proofs. Their adoption as documentation does not activate those proofs or replace the exact Lemma 2.4 result.

The [detailed Higham conditioning proposals](higham-polar-conditioning.md) include candidate statements, current dependencies, metric and zero-padding caveats, negative controls and bounded completion criteria. Their extensions are not claimed to be Higham's printed statements or new mathematical contributions.

## Promotion rules

- Select one proposal through the existing task workflow and name its real consumer; do not execute every catalog entry concurrently.
- Freeze the source relationship, dimensions, scalar field, inner product, rank and singular/empty conventions before implementation.
- Inspect the pinned native APIs before adding definitions or wrappers. Keep generic mathematics in its appropriate Mathlib-shaped semantic location, with a real consumer outside staging.
- Preserve existing declarations, propositions, IDs and consumers; a broader statement is an additive result, not an unreviewed change to an established proposition.
- Once implemented, record declarations and proofs in the existing manifests, source crosswalks, audit and complete proof companions. This catalog remains a proposal/navigation document, not a replacement status ledger.
- Kernel proof, computational execution, physical adequacy, novelty and publication remain separate. No candidate here establishes reduced-Hamiltonian accuracy or scientific validation.
