# Declaration-manifest reader

Source: [`src/python/projectkoios/formal/lean/manifest.py`](../../../../../../src/python/projectkoios/formal/lean/manifest.py). The pure filesystem reader returns the existing root declaration ledger and only its explicitly linked source-mirrored module ledgers; it creates no inventory or proof status.

## Inputs and consumers

The root is [`docs/theorem-manifest.md`](../../../../../theorem-manifest.md). A source-mirror row must link the exact `theorem-manifest/ProjectKoios/<Subject>/<Module>.md` counterpart of its `ProjectKoios/<Subject>/<Module>.lean` source and the document's heading must identify that source. Missing or repeated links, malformed rows, mismatched headers, and paths escaping the mirror directory fail closed. Unlinked files are not automatically accepted as declaration authorities.

```mermaid
flowchart TD
    root["Root ledger: legacy rows and explicit mirror links"] --> reader["Read and validate selected ledger documents"]
    mirrors["Linked source-mirrored module ledgers"] --> reader
    reader --> audit["Named axiom-report coverage"]
    reader --> compendium["Dossier declaration and owner resolution"]
```

[`scripts/check-audit-coverage.py`](../../../../../../scripts/check-audit-coverage.py) scans proved rows across these documents and requires named axiom reports, with duplicate and malformed-row checks. The [compendium builder](../../../../../../src/python/projectkoios/formal/documents/proofs/compendium.py) obtains declaration IDs from the same selected documents and rejects duplicate IDs before resolving owners. Both standalone tools load this small reader directly, preserving their existing invocation without requiring a package installation.

The reader does not elaborate Lean, validate mathematical propositions, accept source transcripts, migrate declarations, or add a registry. Lean checking, the audit, source authority and publication authority remain separate.
