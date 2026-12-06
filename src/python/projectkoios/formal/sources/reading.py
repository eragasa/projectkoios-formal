"""A bounded, in-memory reading view for Formal; not a source producer.

Replay existing raw artifacts through Ingestion, and check supplied reference
records through References. Keep manual transcripts and notes separate from
machine transcripts. No extraction, acquisition, persistence, catalog changes,
acceptance operations, or proof-status changes occur here.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from hashlib import sha256
from typing import Literal

from projectkoios.ingestion.pdf.artifacts import (
    PdfExtractionArtifactLimits,
    PdfExtractionArtifactPayload,
    PdfExtractionTranscript,
    PdfExtractionTranscriptPage,
    read_pdf_extraction_transcript,
)
from projectkoios.ingestion.pdf.extraction.contracts import (
    PdfExtractionConfiguration,
)
from projectkoios.references.citation.key.validation import validate_citekey
from projectkoios.references.ingestion.evidence.parsing.action import (
    parse_reference_evidence,
)
from projectkoios.references.ingestion.evidence.record.aggregate import (
    ReferenceEvidenceRecord,
)
from projectkoios.references.ingestion.evidence.verification.action import (
    verify_reference_evidence_source,
)


@dataclass(frozen=True)
class ReadingDraft:
    """An unchanged draft with caller-reported provenance, not an owner result.

    Hash checking establishes byte identity only. The reported source version,
    provenance and review status remain assertions of the supplied witness;
    this consumer neither verifies mathematical fidelity nor accepts the draft.
    Content is deliberately absent from the object's repr.
    """

    kind: Literal["manual-transcript", "reading-note"]
    content: bytes = field(repr=False)
    expected_sha256: str
    source_sha256: str
    source_version: str
    provenance: str
    reported_review_status: str

    def __post_init__(self) -> None:
        if self.kind not in ("manual-transcript", "reading-note"):
            raise ValueError("draft must remain a manual transcript or reading note")
        if not isinstance(self.content, bytes):
            raise TypeError("draft content must be immutable bytes")
        if len(self.content) > 2_000_000:
            raise ValueError("reading draft exceeds the incubation byte bound")
        if sha256(self.content).hexdigest() != self.expected_sha256:
            raise ValueError("reading draft differs from its expected digest")
        self.content.decode("utf-8", errors="strict")
        for value in (
            self.source_sha256,
            self.source_version,
            self.provenance,
            self.reported_review_status,
        ):
            if not isinstance(value, str) or not value.strip():
                raise ValueError("draft provenance and reported status are required")


@dataclass(frozen=True)
class SourceReadingRequest:
    """Explicit caller context and existing owner artifacts for one source.

    The citekey is a working key, not a canonical identity. Version, locator and
    formal target are caller context. Expected hash/size and bundle identity
    must come from the selected source witness, not the artifact being checked.
    Page indices select a reading window; they do not certify draft coverage.
    A missing current reference-evidence record does not prohibit reading.
    """

    working_citekey: str
    source_version: str
    source_locator: str
    formal_target: str
    expected_source_sha256: str
    expected_source_byte_size: int
    expected_bundle_id: str
    configuration: PdfExtractionConfiguration
    artifact_limits: PdfExtractionArtifactLimits
    artifacts: tuple[PdfExtractionArtifactPayload, ...] = field(repr=False)
    page_indices: tuple[int, ...]
    drafts: tuple[ReadingDraft, ...] = field(default=(), repr=False)
    reference_evidence_bytes: bytes | None = field(default=None, repr=False)


@dataclass(frozen=True)
class SourceReadingView:
    """Reading inputs for a Formal target, without an acceptance/ready flag.

    Native text retains its owner review status. Drafts retain their distinct
    provenance. Optional reference evidence establishes only the owner's
    record/source consistency, not canonical identity or scientific support.
    No current CleanTranscript, projection or readiness result is manufactured.
    """

    working_citekey: str
    source_version: str
    source_locator: str
    formal_target: str
    native_transcript: PdfExtractionTranscript = field(repr=False)
    pages: tuple[PdfExtractionTranscriptPage, ...] = field(repr=False)
    drafts: tuple[ReadingDraft, ...] = field(repr=False)
    reference_evidence: ReferenceEvidenceRecord | None


class SourceReadingConsumer:
    """Consume source-owner evidence for Formal without replacing its owners."""

    def consume(self, request: SourceReadingRequest) -> SourceReadingView:
        if not isinstance(request, SourceReadingRequest):
            raise TypeError("request must be SourceReadingRequest")
        validate_citekey(request.working_citekey)
        for context in (
            request.source_version,
            request.source_locator,
            request.formal_target,
        ):
            if not isinstance(context, str) or not context.strip():
                raise ValueError(
                    "source version, locator and Formal target are required"
                )
        indices = request.page_indices
        if (
            not isinstance(indices, tuple)
            or not indices
            or any(type(index) is not int or index < 0 for index in indices)
            or tuple(sorted(set(indices))) != indices
        ):
            raise ValueError(
                "page indices must be distinct ordered nonnegative integers"
            )
        if not isinstance(request.drafts, tuple) or any(
            not isinstance(draft, ReadingDraft) for draft in request.drafts
        ):
            raise TypeError("drafts must be an immutable tuple of ReadingDraft")
        for draft in request.drafts:
            if (
                draft.source_sha256 != request.expected_source_sha256
                or draft.source_version != request.source_version
            ):
                raise ValueError("draft and selected source version/hash disagree")
        native = read_pdf_extraction_transcript(
            request.artifacts,
            expected_bundle_id=request.expected_bundle_id,
            expected_source_sha256=request.expected_source_sha256,
            expected_source_byte_size=request.expected_source_byte_size,
            configuration=request.configuration,
            artifact_limits=request.artifact_limits,
        )
        pages = tuple(page for page in native.pages if page.page_index in indices)
        if tuple(page.page_index for page in pages) != indices:
            raise ValueError("reading window names a missing physical source page")
        evidence = None
        if request.reference_evidence_bytes is not None:
            evidence = parse_reference_evidence(request.reference_evidence_bytes)
            verify_reference_evidence_source(
                evidence,
                source_sha256=request.expected_source_sha256,
                source_byte_length=request.expected_source_byte_size,
            )
        return SourceReadingView(
            working_citekey=request.working_citekey,
            source_version=request.source_version,
            source_locator=request.source_locator,
            formal_target=request.formal_target,
            native_transcript=native,
            pages=pages,
            drafts=request.drafts,
            reference_evidence=evidence,
        )
