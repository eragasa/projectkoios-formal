"""Source-integrity controls; these are not numerical certificate checks."""

from __future__ import annotations

import hashlib
import importlib.util
import json
import shutil
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location("check_vendor", ROOT / "scripts/check-vendor.py")
assert SPEC is not None and SPEC.loader is not None
CHECKER = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(CHECKER)


class TestVendorInventory(unittest.TestCase):
    def setUp(self) -> None:
        self.temp = tempfile.TemporaryDirectory(prefix="koios-vendor-integrity-")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        shutil.copytree(ROOT / "vendor", self.root / "vendor")
        shutil.copyfile(ROOT / "lakefile.toml", self.root / "lakefile.toml")
        shutil.copyfile(ROOT / ".gitignore", self.root / ".gitignore")

    def manifest(self) -> dict:
        return json.loads((self.root / "vendor/upstream.json").read_text(encoding="utf-8"))

    def save_manifest(self, manifest: dict) -> None:
        (self.root / "vendor/upstream.json").write_text(json.dumps(manifest), encoding="utf-8")

    def test_current_inventory_passes(self) -> None:
        count, size = CHECKER.check(self.root)
        self.assertEqual(count, 12)
        self.assertGreater(size, 20_000)

    def test_source_tampering_is_rejected(self) -> None:
        path = self.root / "vendor/scilean/SciLean/FFI/FloatArray.lean"
        path.write_bytes(path.read_bytes() + b"\n-- changed\n")
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_unlisted_file_is_rejected(self) -> None:
        (self.root / "vendor/scilean/extra.lean").write_text("", encoding="utf-8")
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_floating_upstream_identity_is_rejected(self) -> None:
        manifest = self.manifest()
        manifest["upstreams"][0]["commit"] = "master"
        self.save_manifest(manifest)
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_missing_c_source_ignore_exception_is_rejected(self) -> None:
        path = self.root / ".gitignore"
        path.write_text(path.read_text(encoding="utf-8").replace("!/vendor/leanblas/c/levelone.c\n", ""), encoding="utf-8")
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_missing_licence_is_rejected(self) -> None:
        (self.root / "vendor/scilean/LICENSE").unlink()
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_forbidden_import_is_rejected_even_with_refreshed_hash(self) -> None:
        manifest = self.manifest()
        entry = next(item for item in manifest["files"] if item["package"] == "SciLean" and item["path"].endswith(".lean"))
        path = self.root / entry["path"]
        payload = path.read_bytes() + b"\nimport SciLean.Analysis.Scalar.FloatAsReal\n"
        path.write_bytes(payload)
        entry["sha256"] = hashlib.sha256(payload).hexdigest()
        self.save_manifest(manifest)
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_native_link_configuration_is_rejected(self) -> None:
        path = self.root / "lakefile.toml"
        path.write_text(path.read_text(encoding="utf-8") + "\nprecompileModules = true\n", encoding="utf-8")
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_symlinked_source_is_rejected(self) -> None:
        path = self.root / "vendor/scilean/SciLean/FFI/FloatArray.lean"
        target = self.root / "saved.lean"
        path.rename(target)
        path.symlink_to(target)
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)

    def test_ffi_import_into_mathematical_tree_is_rejected(self) -> None:
        (self.root / "ProjectKoios.lean").write_text("import LeanBLAS.FFI.FloatArray\n", encoding="utf-8")
        with self.assertRaises(AssertionError):
            CHECKER.check(self.root)


if __name__ == "__main__":
    unittest.main()
