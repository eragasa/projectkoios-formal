"""Deterministic synthetic replay regressions; never call a numerical producer."""

import copy
import hashlib
import json
import math
import os
import re
import struct
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
EMITTER = ROOT / "tests/native/frozen-selection/render_replay.py"
SHAPES = {
    "outer": (5, 4),
    "neighbor-u": (5, 5),
    "neighbor-v": (5, 5),
    "weights": (1, 2),
    "candidate": (4, 3),
    "backend-operand": (4, 4),
}


def payload(rows):
    return b"".join(
        struct.pack("<dd", complex(value).real, complex(value).imag)
        for row in rows
        for value in row
    )


def synthetic_capture(root, *, gapped_mode="exact", tied_mode="e4"):
    """Author tiny dyadic fixtures, not saved or simulated eigensolver returns."""
    outer = [[complex(i == j) for j in range(4)] for i in range(5)]
    u = [
        [1, 0, 0, 0, 0],
        [0, 1, 0, 0, 0],
        [0, 0, 0.5, -0.5j, 0],
        [0, 0, 0.5j, 0.5, 0],
        [0, 0, 0, 0, 0],
    ]
    v = [
        [0.5, 0, 0, 0, 0.5],
        [0, 1, 0, 0, 0],
        [0, 0, 0.5, 0.5j, 0],
        [0, 0, -0.5j, 0.5, 0],
        [0.5, 0, 0, 0, 0.5],
    ]
    gapped = [[0j, 1, 0j], [1, 0j, 0j], [0j, 0j, 0.5 + 0.5j], [0j, 0j, -0.5 + 0.5j]]
    if gapped_mode == "scaled":
        scale = math.nextafter(1.0, 0.0)
        for row in gapped:
            row[2] *= scale
    elif gapped_mode == "perturbed":
        gapped[2][2] = complex(math.nextafter(0.5, 1.0), 0.5)
    elif gapped_mode != "exact":
        raise ValueError("unsupported synthetic gapped mode")
    tied = [[0j, 1, 0j], [1, 0j, 0j], [0j, 0j, 0j], [0j, 0j, 0j]]
    if tied_mode == "same":
        tied = copy.deepcopy(gapped)
    elif tied_mode in {"e3", "e4"}:
        tied[2 if tied_mode == "e3" else 3][2] = 1
    else:
        raise ValueError("unsupported synthetic tied mode")
    receipt = {
        "control_kind": "SYNTHETIC REGRESSION INPUT; no numerical call or observation",
        "owner_commit": "8d0ef5ee92f703685b7093ac5feee654a5be5711",
        "fixture_sha256": (
            "10925dfe6b58e9b1482bfc8463dffee5c46080fab89575a952aae86c12dd8852"
        ),
        "coordinate_basis": ["e1", "e2", "e3", "e4", "e5"],
        "retained_rank": 3,
        "gram_tolerance_squared": "1/2^72",
        "score_deficit_tolerance": "1/2^36",
        "cases": [],
    }
    for name, weights, candidate in [
        ("gapped", (0.75, 0.25), gapped),
        ("tied_cutoff", (0.5, 0.5), tied),
    ]:
        folder = root / name
        folder.mkdir(parents=True)
        score = [
            [weights[0] * u[i][j] + weights[1] * v[i][j] for j in range(4)]
            for i in range(4)
        ]
        matrices = {
            "outer": outer,
            "neighbor-u": u,
            "neighbor-v": v,
            "weights": [weights],
            "candidate": candidate,
            "backend-operand": score,
        }
        records = {}
        for label, matrix in matrices.items():
            data = payload(matrix)
            (folder / (label + ".bin")).write_bytes(data)
            rows, columns = SHAPES[label]
            records[label] = {
                "rows": rows,
                "columns": columns,
                "bytes": len(data),
                "sha256": hashlib.sha256(data).hexdigest(),
            }
        receipt["cases"].append({"case": name, "matrices": records})
    return receipt


class TestFrozenSelectionReplay(unittest.TestCase):
    """Input contracts, exact literal binding and admissible optimizer choices."""

    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory(prefix="koios-replay-regression-")
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        self.environment = {
            **os.environ,
            "PYTHONDONTWRITEBYTECODE": "1",
            "LEAN_NUM_THREADS": "1",
        }

    def emit(self, capture, receipt, *, output=None, optimized=False, wire=None):
        (capture / "capture.json").write_text(
            wire if wire is not None else json.dumps(receipt) + "\n"
        )
        destination = output if output is not None else self.root / "replay"
        command = [sys.executable, "-B"]
        if optimized:
            command.append("-O")
        command += [
            str(EMITTER),
            "--capture",
            str(capture),
            "--output",
            str(destination),
        ]
        result = subprocess.run(
            command, cwd=ROOT, env=self.environment, capture_output=True, text=True
        )
        return result, destination

    def assert_rejected(self, capture, receipt, **kwargs):
        result, destination = self.emit(capture, receipt, **kwargs)
        self.assertNotEqual(result.returncode, 0, result.stdout)
        self.assertFalse(destination.exists())
        return result

    def test_literal_words_bind_exact_input_and_candidate_bytes(self):
        capture = self.root / "capture"
        receipt = synthetic_capture(capture)
        file = capture / "gapped/candidate.bin"
        data = bytearray(file.read_bytes())
        # Preserve an explicit negative zero as words even though its value is zero.
        data[0:8] = (1 << 63).to_bytes(8, "little")
        file.write_bytes(data)
        receipt["cases"][0]["matrices"]["candidate"]["sha256"] = hashlib.sha256(
            data
        ).hexdigest()
        result, destination = self.emit(capture, receipt)
        self.assertEqual(result.returncode, 0, result.stderr)
        source = (destination / "Replay.lean").read_text()
        for case, prefix in [("gapped", "gapped"), ("tied_cutoff", "tied")]:
            block = source.split(f"private def {prefix} :", 1)[1].split(
                "\ntheorem ", 1
            )[0]
            for field, following, labels in [
                ("outerFrame", "neighbor", ["outer"]),
                ("neighbor", "weight", ["neighbor-u", "neighbor-v"]),
                ("candidate", "projector", ["candidate"]),
            ]:
                literal = block.split(f"  {field} := ", 1)[1].split(
                    f"\n  {following} := ", 1
                )[0]
                pairs = re.findall(r"\((\d+), (\d+)\)", literal)
                emitted = b"".join(struct.pack("<QQ", int(a), int(b)) for a, b in pairs)
                expected = b"".join(
                    (capture / case / (label + ".bin")).read_bytes() for label in labels
                )
                self.assertEqual(emitted, expected)

    def test_missing_candidate_record_rejects_before_emission(self):
        capture = self.root / "capture"
        receipt = synthetic_capture(capture)
        receipt["cases"][0]["matrices"].pop("candidate")
        self.assert_rejected(capture, receipt)

    def test_incomplete_or_duplicate_case_inventory_rejects(self):
        for mode in [
            "missing",
            "extra",
            "duplicate",
            "wrong-name",
            "not-list",
            "bad-case",
        ]:
            with self.subTest(mode=mode):
                capture = self.root / mode
                receipt = synthetic_capture(capture)
                if mode == "missing":
                    receipt["cases"].pop()
                elif mode == "extra":
                    receipt["cases"].append(copy.deepcopy(receipt["cases"][0]))
                elif mode == "duplicate":
                    receipt["cases"][1] = copy.deepcopy(receipt["cases"][0])
                elif mode == "wrong-name":
                    receipt["cases"][1]["case"] = "other"
                elif mode == "not-list":
                    receipt["cases"] = {}
                else:
                    receipt["cases"][0] = "gapped"
                self.assert_rejected(capture, receipt)

    def test_duplicate_json_fields_reject(self):
        for mode in ["top-level", "matrix-label"]:
            with self.subTest(mode=mode):
                capture = self.root / mode
                receipt = synthetic_capture(capture)
                wire = json.dumps(receipt)
                if mode == "top-level":
                    wire = wire.replace(
                        '"retained_rank": 3',
                        '"retained_rank": 3, "retained_rank": 3',
                        1,
                    )
                else:
                    wire = wire.replace(
                        '"candidate": {', '"candidate": {}, "candidate": {', 1
                    )
                self.assert_rejected(capture, receipt, wire=wire)

    def test_matrix_inventory_is_closed_and_complete(self):
        for mode in ["missing", "extra", "path-like", "not-object", "bad-record"]:
            with self.subTest(mode=mode):
                capture = self.root / mode
                receipt = synthetic_capture(capture)
                matrices = receipt["cases"][0]["matrices"]
                if mode == "missing":
                    matrices.pop("outer")
                elif mode in {"extra", "path-like"}:
                    matrices["extra" if mode == "extra" else "../../outside"] = (
                        matrices["outer"]
                    )
                elif mode == "not-object":
                    receipt["cases"][0]["matrices"] = []
                else:
                    matrices["candidate"] = []
                self.assert_rejected(capture, receipt)

    def test_extent_fields_are_required_exact_integers(self):
        for field in ["rows", "columns", "bytes"]:
            for value in [None, True, 0, 4.0, "4"]:
                with self.subTest(field=field, value=value):
                    capture = self.root / f"{field}-{value}"
                    receipt = synthetic_capture(capture)
                    record = receipt["cases"][0]["matrices"]["candidate"]
                    if value is None:
                        record.pop(field)
                    else:
                        record[field] = value
                    self.assert_rejected(capture, receipt)

    def test_identity_fields_are_required(self):
        mutations = [
            ("owner_commit", None),
            ("fixture_sha256", "0" * 64),
            ("coordinate_basis", ["e2", "e1", "e3", "e4", "e5"]),
            ("retained_rank", True),
            ("gram_tolerance_squared", "1/2^70"),
            ("score_deficit_tolerance", "1/2^30"),
        ]
        for field, value in mutations:
            with self.subTest(field=field):
                capture = self.root / field
                receipt = synthetic_capture(capture)
                if value is None:
                    receipt.pop(field)
                else:
                    receipt[field] = value
                self.assert_rejected(capture, receipt)

    def test_matrix_identity_field_is_required(self):
        for value in [None, 7, "not-a-digest", "A" * 64, "0" * 64]:
            with self.subTest(value=value):
                capture = self.root / str(value)
                receipt = synthetic_capture(capture)
                record = receipt["cases"][0]["matrices"]["candidate"]
                if value is None:
                    record.pop("sha256")
                else:
                    record["sha256"] = value
                self.assert_rejected(capture, receipt)

    def test_payload_extent_and_identity_must_match(self):
        for mode in ["short", "long", "different"]:
            with self.subTest(mode=mode):
                capture = self.root / mode
                receipt = synthetic_capture(capture)
                file = capture / "gapped/candidate.bin"
                data = file.read_bytes()
                changed = data[:-1] if mode == "short" else data + b"\x00"
                if mode == "different":
                    changed = (1 << 63).to_bytes(8, "little") + data[8:]
                file.write_bytes(changed)
                self.assert_rejected(capture, receipt)

    def test_nonfinite_declared_payload_rejects_before_emission(self):
        for word in [0x7FF0000000000000, 0x7FF8000000000000]:
            with self.subTest(word=word):
                capture = self.root / str(word)
                receipt = synthetic_capture(capture)
                file = capture / "gapped/candidate.bin"
                data = word.to_bytes(8, "little") + file.read_bytes()[8:]
                file.write_bytes(data)
                receipt["cases"][0]["matrices"]["candidate"]["sha256"] = hashlib.sha256(
                    data
                ).hexdigest()
                self.assert_rejected(capture, receipt)

    def test_nonobject_top_level_record_rejects(self):
        for value in [None, [], 1, "capture"]:
            with self.subTest(value=value):
                capture = self.root / str(value)
                synthetic_capture(capture)
                self.assert_rejected(capture, value)

    def test_optimized_python_does_not_remove_input_validation(self):
        capture = self.root / "capture"
        receipt = synthetic_capture(capture)
        receipt["cases"][0]["matrices"].pop("candidate")
        self.assert_rejected(capture, receipt, optimized=True)

    def test_output_must_be_new_and_outside_capture(self):
        capture = self.root / "capture"
        receipt = synthetic_capture(capture)
        existing = self.root / "exists"
        existing.mkdir()
        result, destination = self.emit(capture, receipt, output=existing)
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(list(destination.iterdir()), [])
        self.assert_rejected(capture, receipt, output=capture / "output")
        self.assert_rejected(
            capture, receipt, output=ROOT / (".replay-rejected-" + self.root.name)
        )

    def test_observations_follow_exact_or_nonexact_geometry(self):
        for mode, exact, matches in [
            ("exact", True, True),
            ("scaled", False, True),
            ("perturbed", False, False),
        ]:
            with self.subTest(mode=mode):
                capture = self.root / mode
                receipt = synthetic_capture(capture, gapped_mode=mode)
                result, destination = self.emit(
                    capture, receipt, output=self.root / (mode + "-out")
                )
                self.assertEqual(result.returncode, 0, result.stderr)
                proposal = json.loads(
                    (destination / "proposed-witnesses.json").read_bytes()
                )
                self.assertEqual(proposal[0]["raw_gram_is_exact"], exact)
                self.assertEqual(proposal[0]["projector_matches_reference"], matches)
                self.assertIsNone(proposal[1]["projector_matches_reference"])
                source = (destination / "Replay.lean").read_text()
                gram_name = (
                    "gapped_exact_raw_gram" if exact else "gapped_not_exact_raw_gram"
                )
                self.assertIn("theorem " + gram_name, source)
                self.assertNotIn("candidate := tied.candidate", source)

    def test_entire_replay_kernel_checks_valid_optimizer_alternatives(self):
        variants = [
            ("exact", "e4"),
            ("exact", "e3"),
            ("exact", "same"),
            ("scaled", "e4"),
            ("perturbed", "e4"),
        ]
        for gapped_mode, tied_mode in variants:
            with self.subTest(gapped=gapped_mode, tied=tied_mode):
                name = gapped_mode + "-" + tied_mode
                capture = self.root / name
                receipt = synthetic_capture(
                    capture, gapped_mode=gapped_mode, tied_mode=tied_mode
                )
                result, destination = self.emit(
                    capture, receipt, output=self.root / (name + "-out")
                )
                self.assertEqual(result.returncode, 0, result.stderr)
                run = subprocess.run(
                    [
                        "lake",
                        "env",
                        "lean",
                        "-j",
                        "1",
                        "-DwarningAsError=true",
                        str(destination / "Replay.lean"),
                    ],
                    cwd=ROOT,
                    env=self.environment,
                    capture_output=True,
                    text=True,
                )
                self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
                reports = re.findall(
                    r"'([^']+)' depends on axioms: \[([^\]]*)\]", run.stdout, re.S
                )
                self.assertEqual(len(reports), 12, run.stdout)
                self.assertEqual(len({name for name, _ in reports}), 12)
                self.assertNotIn("sorryAx", run.stdout + run.stderr)
                for _, axioms in reports:
                    self.assertEqual(
                        {value.strip() for value in axioms.split(",")},
                        {"propext", "Classical.choice", "Quot.sound"},
                    )


if __name__ == "__main__":
    unittest.main()
