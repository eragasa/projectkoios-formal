"""Ownership controls; no Lean compilation, TeX rendering or source acquisition."""

from __future__ import annotations

import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from projectkoios.formal.documents.proofs import compendium


class ProofCompendiumOwnershipTests(unittest.TestCase):
    def setUp(self) -> None:
        temporary = tempfile.TemporaryDirectory(prefix="koios-compendium-ownership-")
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.lean = self.root / "ProjectKoios"
        self.lean.mkdir()
        manifest = self.root / "theorem-manifest.md"
        manifest.write_text(
            "| `TEST-LEM-001` | `ProjectKoios.First.Certificate.check_sound` | lemma |\n",
            encoding="utf-8",
        )
        patcher = patch.multiple(
            compendium,
            REPO_ROOT=self.root,
            LEAN_ROOT=self.lean,
            THEOREM_MANIFEST=manifest,
        )
        patcher.start()
        self.addCleanup(patcher.stop)
        self.entries = [Path("proofs/TEST-LEM-001-certificate.tex")]

    def source(self, name: str, text: str) -> None:
        (self.lean / name).write_text(text, encoding="utf-8")

    def resolve(self) -> dict[str, Path]:
        return compendium.resolve_owning_modules(self.entries)

    def test_declaration_marker_disambiguates_cross_cited_dossiers(self) -> None:
        self.source(
            "First.lean",
            "/-- Project Koios declaration ID: `TEST-LEM-001`. -/\n"
            "lemma Certificate.check_sound : True := trivial\n",
        )
        self.source(
            "Second.lean",
            "/-! References: `TEST-LEM-001`. -/\n"
            "/-- Project Koios declaration ID: `TEST-LEM-002`. -/\n"
            "lemma Request.check_sound : True := trivial\n",
        )
        self.assertEqual(self.resolve(), {"TEST-LEM-001": Path("ProjectKoios/First.lean")})

    def test_duplicate_declaration_markers_fail_closed(self) -> None:
        for name in ("First.lean", "Second.lean"):
            self.source(
                name,
                "/-- Project Koios declaration ID: `TEST-LEM-001`. -/\n"
                "lemma Certificate.check_sound : True := trivial\n",
            )
        with self.assertRaisesRegex(ValueError, "could not resolve one owning Lean module"):
            self.resolve()

    def test_unique_legacy_docstring_still_disambiguates(self) -> None:
        self.source("First.lean", "/-- `TEST-LEM-001`. -/\nlemma check_sound : True := trivial\n")
        self.source("Second.lean", "lemma check_sound : True := trivial\n")
        self.assertEqual(self.resolve(), {"TEST-LEM-001": Path("ProjectKoios/First.lean")})

    def test_unique_declaration_does_not_require_a_marker(self) -> None:
        self.source("First.lean", "lemma check_sound : True := trivial\n")
        self.assertEqual(self.resolve(), {"TEST-LEM-001": Path("ProjectKoios/First.lean")})

    def test_unmatched_declaration_marker_does_not_fall_back_to_citations(self) -> None:
        self.source("First.lean", "/-! `TEST-LEM-001`. -/\nlemma check_sound : True := trivial\n")
        self.source("Second.lean", "lemma check_sound : True := trivial\n")
        self.source(
            "Third.lean",
            "/-- Project Koios declaration ID: `TEST-LEM-001`. -/\n"
            "lemma other_result : True := trivial\n",
        )
        with self.assertRaisesRegex(ValueError, "candidates: none"):
            self.resolve()

    def test_missing_manifest_statement_is_rejected(self) -> None:
        self.entries = [Path("proofs/ABSENT-LEM-001-missing.tex")]
        with self.assertRaisesRegex(ValueError, "absent from the theorem manifest"):
            self.resolve()


if __name__ == "__main__":
    unittest.main()
