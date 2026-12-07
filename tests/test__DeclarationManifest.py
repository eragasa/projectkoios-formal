"""Source-ledger reader controls; fixtures are metadata, not claimed Lean proofs."""

from __future__ import annotations

import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from projectkoios.formal.documents.proofs import compendium
from projectkoios.formal.lean.manifest import read_manifest_sources

ROOT = Path(__file__).resolve().parents[1]
SOURCE = "ProjectKoios/Test.lean"
TARGET = "theorem-manifest/ProjectKoios/Test.md"
ROW = (
    "| `TEST-LEM-001` | `ProjectKoios.Test.result` | lemma "
    "| proved; no admissions | metadata fixture | no proof claim |\n"
)


class DeclarationManifestTests(unittest.TestCase):
    def setUp(self) -> None:
        temporary = tempfile.TemporaryDirectory(prefix="koios-declaration-ledger-")
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name).resolve()
        self.docs = self.root / "docs"
        self.docs.mkdir()
        self.manifest = self.docs / "theorem-manifest.md"
        self.manifest.write_text("# Theorem manifest\n", encoding="utf-8")

    def mirror(self, *, source: str = SOURCE, target: str = TARGET) -> Path:
        self.manifest.write_text(
            f"# Theorem manifest\n\n| `{source}` | [Test]({target}) |\n",
            encoding="utf-8",
        )
        path = self.docs / TARGET
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f"# `{SOURCE}`\n\n{ROW}", encoding="utf-8")
        return path

    def test_legacy_flat_manifest_is_preserved(self) -> None:
        self.manifest.write_text(ROW, encoding="utf-8")
        self.assertEqual(read_manifest_sources(self.manifest), {self.manifest: ROW})

    def test_explicit_source_mirror_is_included(self) -> None:
        path = self.mirror()
        sources = read_manifest_sources(self.manifest)
        self.assertEqual(list(sources), [self.manifest, path])
        self.assertIn(ROW, sources[path])

    def test_unlinked_documents_are_not_authoritative(self) -> None:
        path = self.mirror()
        self.manifest.write_text("# Theorem manifest\n", encoding="utf-8")
        self.assertNotIn(path, read_manifest_sources(self.manifest))

    def test_missing_linked_document_is_rejected(self) -> None:
        self.mirror().unlink()
        with self.assertRaises(FileNotFoundError):
            read_manifest_sources(self.manifest)

    def test_duplicate_module_links_are_rejected(self) -> None:
        self.mirror()
        with self.manifest.open("a", encoding="utf-8") as output:
            output.write(f"| `{SOURCE}` | [Again]({TARGET}) |\n")
        with self.assertRaisesRegex(ValueError, "duplicate source-mirror link"):
            read_manifest_sources(self.manifest)

    def test_mismatched_source_header_is_rejected(self) -> None:
        self.mirror().write_text("# `ProjectKoios/Other.lean`\n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "header does not identify"):
            read_manifest_sources(self.manifest)

    def test_source_path_escape_is_rejected(self) -> None:
        self.mirror(source="ProjectKoios/../Other.lean")
        with self.assertRaisesRegex(ValueError, "invalid source-mirror path"):
            read_manifest_sources(self.manifest)

    def test_link_path_escape_is_rejected(self) -> None:
        self.mirror(target="../private.md")
        with self.assertRaisesRegex(ValueError, "invalid source-mirror path"):
            read_manifest_sources(self.manifest)

    def test_symlink_escape_is_rejected(self) -> None:
        path = self.mirror()
        outside = self.root / "outside.md"
        outside.write_text(f"# `{SOURCE}`\n", encoding="utf-8")
        path.unlink()
        path.symlink_to(outside)
        with self.assertRaisesRegex(ValueError, "escapes its directory"):
            read_manifest_sources(self.manifest)

    def test_symlinked_mirror_directory_escape_is_rejected(self) -> None:
        outside = self.root / "outside"
        outside.mkdir()
        (self.docs / "theorem-manifest").symlink_to(outside, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, "escapes its directory"):
            read_manifest_sources(self.manifest)

    def test_malformed_module_table_row_is_rejected(self) -> None:
        self.manifest.write_text(f"| `{SOURCE}` | missing link |\n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "malformed source-mirror row"):
            read_manifest_sources(self.manifest)

    def test_compendium_reads_mirrors_and_rejects_duplicate_ids(self) -> None:
        self.mirror()
        with patch.object(compendium, "THEOREM_MANIFEST", self.manifest):
            self.assertEqual(
                compendium.declaration_manifest(), {"TEST-LEM-001": "ProjectKoios.Test.result"}
            )
            with self.manifest.open("a", encoding="utf-8") as output:
                output.write(ROW)
            with self.assertRaisesRegex(ValueError, "duplicate declaration ID"):
                compendium.declaration_manifest()

    def test_audit_requires_named_reports_for_mirrored_declarations(self) -> None:
        self.mirror()
        audit = self.root / "ProjectKoios/Audit.lean"
        audit.parent.mkdir()
        audit.write_text("", encoding="utf-8")
        command = [sys.executable, "-B", str(ROOT / "scripts/check-audit-coverage.py")]
        environment = os.environ | {"PYTHONDONTWRITEBYTECODE": "1"}
        rejected = subprocess.run(
            command, cwd=self.root, env=environment, capture_output=True, text=True
        )
        self.assertNotEqual(rejected.returncode, 0)
        self.assertIn("TEST-LEM-001: ProjectKoios.Test.result", rejected.stderr)
        audit.write_text("#print axioms ProjectKoios.Test.result\n", encoding="utf-8")
        accepted = subprocess.run(
            command, cwd=self.root, env=environment, capture_output=True, text=True
        )
        self.assertEqual(accepted.returncode, 0, accepted.stderr)
        self.assertIn("1 proved theorem/lemma rows", accepted.stdout)


if __name__ == "__main__":
    unittest.main()
