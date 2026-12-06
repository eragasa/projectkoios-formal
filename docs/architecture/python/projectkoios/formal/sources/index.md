# `projectkoios.formal.sources`

An incubated **Formal consumer**, inside `projectkoios-formal`, for reading existing source evidence
while developing proofs. It is not a separate project, source catalog, transcription pipeline or
acceptance service.

Source: `src/python/projectkoios/formal/sources/reading.py`.

- [Implementation and use](implementation.md)
- [Owner boundaries](schematic.md)

`SourceReadingConsumer.consume` returns an in-memory reading view for a named Formal target and
source location. It reuses Ingestion's exact artifact replay and References' public validation;
unchanged manual transcripts and reading notes remain separate drafts. It never acquires,
re-extracts, re-transcribes, applies notes, persists artifacts or changes proof status.

The initial real consumer input is the **existing corrected Garrigue v7 reading bundle**, including
its existing manual transcript and reading note. A missing current reference-evidence record or
reading-readiness result is not a reason to restart that work. This consumer does not manufacture
those results or relabel old drafts as current producer outputs.
