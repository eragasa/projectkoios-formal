"""Read the existing declaration ledger and its explicitly linked source mirrors.

This reader creates no registry or proof status. Unlinked Markdown files are not
silently promoted into the authoritative declaration inventory.
"""

from __future__ import annotations

import re
from pathlib import Path

MIRROR_ROW = re.compile(
    r"^\| `(?P<source>ProjectKoios/[^`]+\.lean)` "
    r"\| \[[^\]]+\]\((?P<target>[^)]+)\) \|$"
)


def read_manifest_sources(manifest: Path) -> dict[Path, str]:
    """Read the root and exact source-mirrored paths declared in its module table.

    Missing documents, repeated links, mismatched source headers and paths outside
    the declared mirror layout fail closed. Legacy flat rows remain in the root.
    Returned keys are resolved filesystem paths, including on symlinked temp roots.
    """
    root = manifest.resolve()
    documents = {root: root.read_text(encoding="utf-8")}
    mirror_root = (root.parent / "theorem-manifest").resolve()
    if not mirror_root.is_relative_to(root.parent):
        raise ValueError(f"source-mirror path escapes its directory: {mirror_root}")
    for line_number, line in enumerate(documents[root].splitlines(), start=1):
        if not line.startswith("| `ProjectKoios/"):
            continue
        match = MIRROR_ROW.fullmatch(line)
        if match is None:
            raise ValueError(f"malformed source-mirror row at {root}:{line_number}")
        source = Path(match.group("source"))
        target = Path(match.group("target"))
        expected = Path("theorem-manifest") / source.with_suffix(".md")
        if ".." in source.parts or target != expected:
            raise ValueError(f"invalid source-mirror path at {root}:{line_number}")
        path = (root.parent / target).resolve()
        if not path.is_relative_to(mirror_root):
            raise ValueError(f"source-mirror path escapes its directory: {path}")
        if path in documents:
            raise ValueError(f"duplicate source-mirror link: {path}")
        text = path.read_text(encoding="utf-8")
        if not text.splitlines() or text.splitlines()[0] != f"# `{source.as_posix()}`":
            raise ValueError(f"source-mirror header does not identify {source}: {path}")
        documents[path] = text
    return documents
