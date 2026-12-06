# Garrigue dissertation: transcription and French-to-English translation

Formalization decomposition: [DFT plan](../index.md). This task owns transcription, translation
and reading deliverables, not the proof roadmap.

## Status and goal

**Planned.** Opening-page language inspection is complete; thesis transcription, translation and
reading-note production are not complete. This task records future work, not authorization for
canonical promotion, publication, protected Git actions or scientific-validation claims.

Prepare source-faithful reading material for Formal from Louis Garrigue's *Mathematical
contributions to Density functional theory* (2020 dissertation), working key
**`Garrigue2020thesis`**. Keep original-language transcription, English translation, critical reading
notes and Lean formalization distinct.

Use the existing References/Ingestion/Obsidian interfaces and
[Formal's source-reading consumer](../../../architecture/python/projectkoios/formal/sources/index.md).
Do not create another project, catalog, acquisition/transcription pipeline or workflow engine.

## Selected input and established language observations

The operator downloaded and supplied `Garrigue2020thesis.pdf`. Its absolute local path is not a
repository-owned source locator.

| Field | Inspected input |
|---|---|
| Author | Louis Garrigue |
| Work year | 2020; title page records defense on 29 September 2020 |
| Archive record | [HAL tel-03275324v1](https://theses.hal.science/tel-03275324v1) |
| Archive deposit | HAL cover records submission on 1 July 2021; not the work year |
| PDF size | 2,435,435 bytes |
| Physical PDF pages | 187, including the HAL cover |
| PDF SHA-256 | `59d5eaaa66763e9e6ccc8ba1b5953aea477571ebb380dafb7f8e400201c8d4c6` |

Direct inspection established:

- Chapter 0, **Introduction**, begins in French at printed page **5**, physical PDF page **8**.
- Its contents and bibliography precede Part I, which begins at printed page **29**, PDF page **32**.
- Chapter 1 begins in English at printed page **30**, PDF page **33**.
- The front matter also contains French material and an English abstract. The archive's overall
  “English” language label does not describe every section.

These are bounded inspection observations, not whole-document language coverage or mathematical
proofreading. Build an explicit page/language map before fixing the complete translation scope;
do not extrapolate a constant printed/PDF page offset beyond checked pages.

## Owner boundaries and deliverables

- **References:** selected work/version, exact PDF identity, custody, working key and access/rights
  records. Reuse the supplied download; do not reacquire it unnecessarily.
- **Ingestion:** existing extraction/transcription processing and derivation evidence. Reuse any
  matching existing artifacts before processing again.
- **Obsidian / Notes:** guarded reading-copy projection into `projectkoios-notes`, preserving
  unmanaged content. Formal must not become another source library.
- **Formal:** consume the distinct reading artifacts for source reconciliation, crosswalks and
  proof development. Reading text or translation is not Lean proof.

Expected reading artifacts in Notes, subject to checking existing destinations first:

1. The unchanged source PDF, named `Garrigue2020thesis.pdf`.
2. An original-language transcript, `Garrigue2020thesis-transcript.md`, retaining French and English
   as printed and tracking page-by-page coverage.
3. A separate English translation of the French introduction, with French front-matter coverage
   explicitly selected and recorded. Do not translate already-English sections unnecessarily.
4. A separate source-supported reading note, `Garrigue2020thesis.md`, distinguishing source claims,
   translation choices, suspected printed errors, independent checks and formalized results.

The established Notes layout puts PDF copies under `assets/references/density-functional-theory/`
and notes/transcripts under `references/density-functional-theory/`. Keep the translation a distinct,
clearly labelled artifact rather than overwriting or relabelling the French transcript.

## Checklist

- [ ] Bind the supplied PDF to References' selected-source evidence using its exact hash/size;
      preserve the distinction between work year, archive deposit and source version.
- [ ] Inventory and reuse matching existing extraction, page-image, transcript and note artifacts.
- [ ] Map physical pages, printed labels, sections and languages; record full-document versus
      page-window/excerpt coverage and explicit unprocessed regions.
- [ ] Produce the original-language transcript in bounded page windows through the existing
      processing boundary. Keep raw extraction separate from normalized and proofread drafts.
- [ ] Proofread text and mathematics against rendered source pages, retaining equation/theorem
      numbers, hypotheses, footnotes, citations, notation and printed errors. Record checked and
      unchecked coverage; extraction confidence and successful replay do not establish fidelity.
- [ ] Translate the selected French material into English from the identified transcript revision.
      Preserve mathematical notation and source anchors; identify input/output digests and record
      ambiguity. Retain original bibliographic titles rather than silently translating them.
- [ ] Check translation against the French source separately from transcription proofreading.
      Put proposed corrections and interpretive additions in critical notes, not the faithful layer.
- [ ] Prepare reading notes useful to the current HK/UCP/Carleman work. Compare thesis statements
      with the separately versioned papers where needed; do not assume chapters equal a particular
      journal or arXiv revision merely because they cover the same results.
- [ ] Project the reading artifacts into Notes through the existing guarded boundary. Refuse
      conflicting destinations or stale expected hashes; preserve unmanaged reading/human-review
      sections and existing source artifacts.
- [ ] Extend Formal's consumer narrowly if needed to distinguish a translation and its exact
      transcription input. The current `ReadingDraft` kinds are `manual-transcript` and
      `reading-note`: do not hide a translation under either label or fabricate an owner result.
- [ ] Exercise the affected consumer with the real thesis artifacts and bounded negative cases;
      review links, provenance, coverage, language separation and generated-state preservation.

## Completion criteria

The declared transcription scope has explicit coverage, the selected French passages have a
separately traceable English translation, and both are available with reading notes in Notes for
Formal's consumption. Remaining gaps and agent-versus-human review statuses are explicit.
No source text, translated full text, PDF or generated processing output is added to Formal Git.
Human acceptance, canonical identity, redistribution/publication clearance and scientific validation
remain separate; none follows automatically from completing this task. Lean compilation is required
only for a separately scoped change to Lean code or a replay-dependent formal claim.
