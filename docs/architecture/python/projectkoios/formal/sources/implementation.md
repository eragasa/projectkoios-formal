# Formal's source-reading consumer

## Existing interfaces, not replacement contracts

`src/python/projectkoios/formal/sources/reading.py` contains:

- `ReadingDraft`: immutable, hash-checked UTF-8 bytes of an existing manual transcript or reading
  note, with its supplied source binding, provenance and **reported** review status. It is not an
  Ingestion `CleanTranscript`. Draft bytes are omitted from object representations.
- `SourceReadingRequest`: explicit working key, version/locator, Formal target, expected source
  hash/size and bundle identity, existing native artifacts, native configuration/limits and physical
  page window. These are call arguments, not a persisted catalog or interchange format.
- `SourceReadingConsumer.consume`: delegates raw replay to Ingestion's
  `read_pdf_extraction_transcript`; if reference-evidence bytes are supplied, delegates parsing and
  PDF identity checking to References' `parse_reference_evidence` and
  `verify_reference_evidence_source`.
- `SourceReadingView`: owner-native text, selected pages, unchanged drafts and an optional owner
  reference record. No `ready`, `accepted`, completeness or proof flag is synthesized.

No source bytes, private paths, live queues or generated reading output are checked into Formal.
The caller supplies already available material in memory. There is no filesystem/network operation,
producer call, schema adapter, persistence mechanism or owner mutation in the consumer.

Version, source locator, working key and reported review status remain caller context. A digest
checks bytes, not meaning or authority. The expected source identity must come from the separately
selected source witness, not be inferred from the extraction being checked. Optional reference
verification binds its record to the same PDF hash/size; it does **not** establish that the record
refers to this particular extraction run. Missing current producer results remain missing; they do
not prevent reading an existing raw bundle and separately identified manual drafts.

## Existing Garrigue material

Use the already selected arXiv:1804.07564v7 source, now under the operator-authorized working
key **`Garrigue2018a.v7`** (`Garrigue2018[a-z].v[1-9]`). This is a versioned working key, not a
canonical identity promotion. The source is Louis Garrigue's *Unique continuation for many-body
Schrödinger operators and the Hohenberg–Kohn theorem*, corrected 29 January 2019.

Reading copies already live in `projectkoios-notes`:

- `assets/references/density-functional-theory/Garrigue2018a.v7.pdf`
- `references/density-functional-theory/transcripts/Garrigue2018a.v7-transcript.md`
- `references/density-functional-theory/Garrigue2018a.v7.md`

- PDF: 179,967 bytes, SHA-256
  `c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29`.
- Existing Ingestion bundle:
  `pdf-extraction-artifact-bundle:sha256:ff4484bd6a3161197e11c049c2a6fb4eed55044ee34cdfd83fce66c58592bcaa`.
- Active manual transcript: SHA-256
  `4ae2331a603c643e76b5831b05ce0b10a544ac1142d9e48f221d0701dfa791e2`;
  agent-proofread draft, human acceptance pending.
- Active reading note: SHA-256
  `4cb1b43634563838118b2fceb1fa93d1e7f8d0ed6720758831646923a689a304`.
  It remains a separate `ReadingDraft(kind="reading-note", ...)`, with its actual bytes and reported
  provenance. Neither artifact was regenerated or re-transcribed.

The authorized naming reconciliation changed the active transcript's citekey frontmatter only;
its entire body remains byte-identical. The note changed only key-based links and label prefixes.
The historical transcript digest
`0999b221518ddefeaf2723e749e2336e24ccc650e4a46f51b167e5b4608552f6` and note digest
`bd87ad3b05443e97015dc38f9d7732f70e3207d9e4826e8f6e9a1074c56c1838` remain valid for their
historical witnesses. The private raw-artifact directory, native `candidate:Garrigue2018` source ID,
References asset locator, old receipts and Lean stable IDs were not relabelled. Unmanaged reading
and human-review sections, review statuses and PDF bytes were preserved.

The integration test demonstrates request assembly from that reading directory's existing raw
artifacts and receipt, with **independent fixed source/bundle identities** above. It selects physical
indices `(5, 6)` (source pages 6–7) for
`ProjectKoios.Analysis.UniqueContinuation.Garrigue`. Ingestion replays all ten pages; Formal returns
only the selected native reading window and retains the manual draft separately. This is neither
new transcription nor a new mathematical-fidelity check. Additional sources use separate explicit
calls, not a new source registry.

## Local incubation and tests

No package/dependency configuration changes or new project are required. Use existing owner
checkouts and environments. The exercised code identities are:

| Owner | Immutable checkout tested |
|---|---|
| Ingestion | `f12dd15b163a45b178d890e358a81fa2d4c63910` |
| References | `59e6d9523e7dc22ea83f1cb1ffe8667957d032c9` |

References' legacy local root is not substituted for that compatible checkout. These are tested
local incubation inputs, not published dependency adoption. Source identity and dirty-state limits
remain separate from the code identity.

With `INGESTION` and `REFERENCES` set to the existing code checkouts, `READING` pointing to the
unchanged raw-artifact directory, and `TRANSCRIPT` and `NOTE` pointing to the active version-keyed
Notes files above, one tested arrangement is:

```bash
PYTHONDONTWRITEBYTECODE=1 \
PYTHONPATH="$PWD/src/python:$INGESTION/src/python:$REFERENCES/src/python:$REFERENCES/.venv/lib/python3.14/site-packages" \
KOIOS_FORMAL_GARRIGUE_READING="$READING" \
KOIOS_FORMAL_GARRIGUE_TRANSCRIPT="$TRANSCRIPT" \
KOIOS_FORMAL_GARRIGUE_NOTE="$NOTE" \
"$INGESTION/.venv/bin/python" -B -m unittest discover \
  -s tests -p 'test__SourceReadingConsumer.py' -v
```

The existing environments provide the owner libraries' installed dependencies; the consumer does
not install packages or alter import paths itself. Without the raw-directory and active-transcript
variables, real-source integration checks explicitly skip rather than inventing or acquiring replacement
material. Tests cover exact existing-bundle replay, source hash/size and bundle mismatch, missing or
duplicate raw artifacts, draft integrity and version mismatch, physical-page selection and malformed
reference evidence. A matching real-source current reference-evidence record is not available in
this initial call; successful positive consumption of such a record is not claimed.

This Python-only surface changes no Lean modules, theorem status, Lake configuration or dependency
pins. The applicable validation is the affected Python consumer/tests, not a new Lean build or a
replay of historical exact-tree formalization validators.
