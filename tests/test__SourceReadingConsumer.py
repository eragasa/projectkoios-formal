"""Consumer checks; existing Garrigue material is supplied read-only by the caller.

No source PDF or transcript belongs in this repository's test data. Set
KOIOS_FORMAL_GARRIGUE_READING to the existing raw reading directory and
KOIOS_FORMAL_GARRIGUE_TRANSCRIPT to the active version-keyed Notes transcript.
No extraction or source acquisition is run.
"""

from __future__ import annotations

import json
import os
import unittest
from dataclasses import replace
from hashlib import sha256
from pathlib import Path

from projectkoios.formal.sources.reading import (
    ReadingDraft,
    SourceReadingConsumer,
    SourceReadingRequest,
)
from projectkoios.ingestion.pdf.artifacts import (
    RAW_EXTRACTION_MEDIA_TYPE,
    RAW_EXTRACTION_RELATIVE_PATH,
    RAW_PAGE_TEXT_MEDIA_TYPE,
    PdfExtractionArtifactLimits,
    PdfExtractionArtifactPayload,
)
from projectkoios.ingestion.pdf.extraction.contracts import (
    PdfExtractionConfiguration,
)


class ReadingDraftTests(unittest.TestCase):
    def setUp(self) -> None:
        self.draft = ReadingDraft(
            kind="reading-note",
            content=b"Unaccepted note.",
            expected_sha256=sha256(b"Unaccepted note.").hexdigest(),
            source_sha256="a" * 64,
            source_version="explicit-version",
            provenance="caller-supplied note witness",
            reported_review_status="unreviewed",
        )

    def test__draft_bytes_are_not_rewritten_or_exposed_in_repr(self) -> None:
        self.assertEqual(self.draft.content, b"Unaccepted note.")
        self.assertNotIn("Unaccepted note.", repr(self.draft))

    def test__changed_draft_bytes_are_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "digest"):
            replace(self.draft, content=b"Changed note.")

    def test__manual_draft_cannot_be_relabelled_clean_transcript(self) -> None:
        with self.assertRaisesRegex(ValueError, "manual transcript"):
            replace(self.draft, kind="clean-transcript")

    def test__missing_provenance_is_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "provenance"):
            replace(self.draft, provenance="")

    def test__mutable_content_is_rejected(self) -> None:
        with self.assertRaisesRegex(TypeError, "immutable bytes"):
            replace(self.draft, content=bytearray(self.draft.content))


@unittest.skipUnless(
    os.environ.get("KOIOS_FORMAL_GARRIGUE_READING")
    and os.environ.get("KOIOS_FORMAL_GARRIGUE_TRANSCRIPT"),
    "existing Garrigue raw reading directory and active transcript not supplied",
)
class ExistingGarrigueConsumerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        root = Path(os.environ["KOIOS_FORMAL_GARRIGUE_READING"])
        receipt = json.loads((root / "extraction-receipt.json").read_bytes())
        paths = (root / RAW_EXTRACTION_RELATIVE_PATH,) + tuple(
            sorted((root / "raw-pages").glob("*.txt"))
        )
        artifacts = tuple(
            PdfExtractionArtifactPayload.create(
                relative_path=path.relative_to(root).as_posix(),
                media_type=(
                    RAW_EXTRACTION_MEDIA_TYPE
                    if path.name == RAW_EXTRACTION_RELATIVE_PATH
                    else RAW_PAGE_TEXT_MEDIA_TYPE
                ),
                content=path.read_bytes(),
            )
            for path in paths
        )
        draft = ReadingDraft(
            kind="manual-transcript",
            content=Path(os.environ["KOIOS_FORMAL_GARRIGUE_TRANSCRIPT"]).read_bytes(),
            expected_sha256=(
                "4ae2331a603c643e76b5831b05ce0b10a544ac1142d9e48f221d0701dfa791e2"
            ),
            source_sha256=(
                "c5f0959d01a3a4f4c564f84d714fa500a3b64d2b50790249dc109b06ac56bd29"
            ),
            source_version="arXiv:1804.07564v7",
            provenance="existing transcript; authorized working-key-only rekey",
            reported_review_status="agent-proofread-draft; human acceptance pending",
        )
        cls.request = SourceReadingRequest(
            working_citekey="Garrigue2018a.v7",
            source_version="arXiv:1804.07564v7",
            source_locator="source pp. 6–7; equations (7)–(8)",
            formal_target="ProjectKoios.Analysis.UniqueContinuation.Garrigue",
            expected_source_sha256=draft.source_sha256,
            expected_source_byte_size=179967,
            expected_bundle_id=(
                "pdf-extraction-artifact-bundle:sha256:"
                "ff4484bd6a3161197e11c049c2a6fb4eed"
                "55044ee34cdfd83fce66c58592bcaa"
            ),
            configuration=PdfExtractionConfiguration(**receipt["configuration"]),
            artifact_limits=PdfExtractionArtifactLimits(**receipt["artifact_limits"]),
            artifacts=artifacts,
            page_indices=(5, 6),
            drafts=(draft,),
        )

    def consume(self, **changes):
        return SourceReadingConsumer().consume(replace(self.request, **changes))

    def test__existing_source_is_consumed_without_retranscription(self) -> None:
        view = self.consume()
        self.assertEqual(len(view.native_transcript.pages), 10)
        self.assertEqual(tuple(page.page_index for page in view.pages), (5, 6))
        self.assertEqual(view.native_transcript.review_status, "automated_unreviewed")
        self.assertEqual(view.working_citekey, "Garrigue2018a.v7")
        self.assertEqual(view.native_transcript.source_id, "candidate:Garrigue2018")
        self.assertIs(view.drafts, self.request.drafts)
        self.assertEqual(view.drafts[0].kind, "manual-transcript")
        self.assertIsNone(view.reference_evidence)
        self.assertFalse(hasattr(view, "ready"))
        self.assertFalse(hasattr(view, "accepted"))

    @unittest.skipUnless(
        os.environ.get("KOIOS_FORMAL_GARRIGUE_NOTE"),
        "existing Garrigue note path not supplied",
    )
    def test__existing_note_and_transcript_remain_distinct(self) -> None:
        note = ReadingDraft(
            kind="reading-note",
            content=Path(os.environ["KOIOS_FORMAL_GARRIGUE_NOTE"]).read_bytes(),
            expected_sha256=(
                "4cb1b43634563838118b2fceb1fa93d1e7f8d0ed6720758831646923a689a304"
            ),
            source_sha256=self.request.expected_source_sha256,
            source_version=self.request.source_version,
            provenance="existing Garrigue source-account note and its recorded digest",
            reported_review_status="agent-written source account; not human acceptance",
        )
        view = self.consume(drafts=self.request.drafts + (note,))
        self.assertEqual(
            tuple(draft.kind for draft in view.drafts),
            ("manual-transcript", "reading-note"),
        )
        self.assertIs(view.drafts[0], self.request.drafts[0])
        self.assertIs(view.drafts[1], note)
        self.assertIsNone(view.reference_evidence)

    def test__wrong_source_hash_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(expected_source_sha256="0" * 64, drafts=())

    def test__wrong_source_size_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(expected_source_byte_size=179968)

    def test__wrong_bundle_identity_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(expected_bundle_id=self.request.expected_bundle_id[:-1] + "b")

    def test__missing_native_page_artifact_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(artifacts=self.request.artifacts[:-1])

    def test__duplicate_native_artifact_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(artifacts=self.request.artifacts + self.request.artifacts[-1:])

    def test__draft_version_mismatch_is_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "version/hash"):
            self.consume(source_version="arXiv:1804.07564v4")

    def test__draft_source_hash_mismatch_is_rejected(self) -> None:
        draft = replace(self.request.drafts[0], source_sha256="0" * 64)
        with self.assertRaisesRegex(ValueError, "version/hash"):
            self.consume(drafts=(draft,))

    def test__page_window_rejects_missing_or_ambiguous_pages(self) -> None:
        for indices in ((), (True,), (6, 5), (5, 5), (-1,), (10,)):
            with self.subTest(indices=indices), self.assertRaises(ValueError):
                self.consume(page_indices=indices)

    def test__owner_reference_parser_rejects_malformed_record(self) -> None:
        with self.assertRaises(ValueError):
            self.consume(reference_evidence_bytes=b"{}")

    def test__formal_context_is_required(self) -> None:
        with self.assertRaisesRegex(ValueError, "Formal target"):
            self.consume(formal_target="")


if __name__ == "__main__":
    unittest.main()
