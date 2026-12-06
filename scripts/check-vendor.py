#!/usr/bin/env python3
"""Check the bounded vendored FFI inventory, provenance and import/linking policy.

This is a source-integrity check, not a scientific certificate validator, upstream
identity authenticator, native ABI proof or licence opinion. It performs no network
requests, native compilation, FFI calls or metadata updates.
"""

from __future__ import annotations

import hashlib
import json
import re
import tomllib
from pathlib import Path

UPSTREAMS = {
    "SciLean": "95f8119a2884e9c41f82136523bd5568ea7075c5",
    "LeanBLAS": "926cd897a7d2f403d6a0e2c5600adcf573e22b42",
}
MODULES = {
    "SciLean": {"SciLean.FFI.FloatArray"},
    "LeanBLAS": {
        "LeanBLAS.FFI.FloatArray",
        "LeanBLAS.FFI.CBLASLevelOneFloat64",
        "LeanBLAS.FFI.CBLASLevelTwoFloat64",
        "LeanBLAS.FFI.CBLASLevelThreeFloat64",
    },
}
EXTERNS = {
    "scilean_float_array_to_byte_array",
    "scilean_byte_array_to_float_array",
    "leanblas_float_array_to_byte_array",
    "leanblas_byte_array_to_float_array",
    "leanblas_cblas_ddot",
    "leanblas_cblas_dgemv",
    "leanblas_cblas_dgemm",
}


def checked_path(root: Path, relative: str) -> Path:
    """Resolve an inventory path without accepting traversal or symlinks."""
    path = Path(relative)
    assert not path.is_absolute() and ".." not in path.parts, relative
    assert path.parts and path.parts[0] == "vendor", relative
    dest = root / path
    for parent in [dest, *dest.parents]:
        if parent == root:
            break
        assert not parent.is_symlink(), f"vendored symlink: {relative}"
    assert dest.is_file(), f"missing vendored file: {relative}"
    return dest


def check(root: Path) -> tuple[int, int]:
    """Verify this deliberately small source-only profile against its inventory."""
    root = root.resolve()
    manifest = json.loads((root / "vendor/upstream.json").read_text(encoding="utf-8"))
    assert manifest["schema_version"] == 1
    upstreams = manifest["upstreams"]
    assert len(upstreams) == len(UPSTREAMS)
    assert {item["package"]: item["commit"] for item in upstreams} == UPSTREAMS
    for item in upstreams:
        assert item["repository"] == f"https://github.com/lecopivo/{item['package']}"
        assert item["license"] == "Apache-2.0"
        assert item["upstream_notice_files"] == []

    entries = manifest["files"] + manifest["licenses"]
    paths = [item["path"] for item in entries]
    assert len(paths) == len(set(paths)), "duplicate inventory path"
    total = 0
    externs: list[str] = []
    modules: set[str] = set()
    for item in entries:
        package = item["package"]
        assert package in UPSTREAMS
        assert item["path"].startswith(f"vendor/{package.lower()}/")
        path = checked_path(root, item["path"])
        payload = path.read_bytes()
        assert hashlib.sha256(payload).hexdigest() == item["sha256"], item["path"]
        total += len(payload)
        if "upstream_path" not in item:
            assert path.name == "LICENSE"
            assert b"Apache License" in payload and b"Version 2.0" in payload
            continue
        assert re.fullmatch(r"[0-9a-f]{40}", item["upstream_git_blob"])
        assert re.fullmatch(r"[0-9a-f]{64}", item["upstream_sha256"])
        text = payload.decode("utf-8")
        assert UPSTREAMS[package] in text and item["upstream_path"] in text
        assert "Modified for Project Koios:" in text and "Apache-2.0" in text
        if path.suffix == ".lean":
            module = ".".join(path.relative_to(root / "vendor" / package.lower()).with_suffix("").parts)
            modules.add(module)
            assert module in MODULES[package], module
            assert not re.search(r"\b(sorry|admit|axiom|sorry_proof|sorry_data|silentSorry)\b", text), module
            for imported in re.findall(r"^(?:(?:public|meta) )?import\s+(\S+)", text, re.MULTILINE):
                assert imported == "LeanBLAS.FFI.FloatArray", (module, imported)
            externs.extend(re.findall(r'@\[extern "([^"]+)"\]', text))

    assert modules == set().union(*MODULES.values()), modules
    assert len(externs) == len(EXTERNS) and set(externs) == EXTERNS, externs
    ignore_lines = set((root / ".gitignore").read_text(encoding="utf-8").splitlines())
    for item in manifest["files"]:
        if item["path"].endswith(".c"):
            assert f"!/{item['path']}" in ignore_lines, f"vendored C source lacks an ignore exception: {item['path']}"
    expected = set(paths) | {
        "vendor/upstream.json", "vendor/README.md",
        "vendor/scilean/NOTICE", "vendor/leanblas/NOTICE",
    }
    actual = {str(p.relative_to(root)) for p in (root / "vendor").rglob("*") if p.is_file()}
    assert actual == expected, f"unlisted/missing vendored files: {actual ^ expected}"
    for package in UPSTREAMS:
        notice = (root / "vendor" / package.lower() / "NOTICE").read_text(encoding="utf-8")
        assert UPSTREAMS[package] in notice and "Apache-2.0" in notice

    config = tomllib.loads((root / "lakefile.toml").read_text(encoding="utf-8"))
    assert config["defaultTargets"] == ["ProjectKoios"]
    assert not config.get("moreLinkArgs") and not config.get("moreLinkObjs")
    libraries = {item["name"]: item for item in config["lean_lib"]}
    for package in UPSTREAMS:
        library = libraries[package]
        assert library["srcDir"] == f"vendor/{package.lower()}"
        assert set(library["roots"]) == MODULES[package]
        assert set(library) == {"name", "srcDir", "roots"}, "native/excess vendored build settings"
    for path in [root / "ProjectKoios.lean", *(root / "ProjectKoios").rglob("*.lean")]:
        if not path.exists():
            continue
        for imported in re.findall(r"^(?:(?:public|meta) )?import\s+(\S+)", path.read_text(encoding="utf-8"), re.MULTILINE):
            assert imported.split(".")[0] not in UPSTREAMS, f"FFI entered mathematical imports: {path}"
    return len(manifest["files"]), total


if __name__ == "__main__":
    count, size = check(Path(__file__).resolve().parents[1])
    print(f"vendor check passed: {count} source files; {size} bytes including licences; seven opaque FFI interfaces; no native linking")
