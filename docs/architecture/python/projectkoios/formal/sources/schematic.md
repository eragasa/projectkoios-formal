# Source-reading consumer boundaries

```mermaid
flowchart TD
  refs[References: selected source witness and optional reference evidence]
  raw[Ingestion: existing raw extraction artifacts]
  drafts[Existing manual transcript and reading note]
  replay[Ingestion public exact-artifact replay]
  check[References public parse and source check]
  view[Formal SourceReadingConsumer: selected source-page reading view]
  work[Formal: source reconciliation, proof development and crosswalks]
  raw --> replay
  refs --> check
  refs -->|explicit expected hash and size| replay
  replay --> view
  check -->|optional record, kept separate| view
  drafts -->|unchanged bytes and reported draft provenance| view
  view --> work
```

Only the owners interpret their evidence contracts. Formal selects the mathematical reading
question, consumes the results and proves its own propositions. No arrow confers canonical identity,
transcription acceptance, scientific validation or Lean proof. In particular, the optional reference
record is checked against the PDF identity, not asserted to describe the same raw extraction run.

There is no acquisition, extraction, transcription, readiness, catalog or vault-write operation in
this consumer. The page window selects native reading text; it does not certify the page coverage
or mathematical fidelity of an attached draft.
