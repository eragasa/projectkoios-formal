"""Untrusted diagonal-Gram witness proposal for the two fixed capture fixtures."""

import argparse
import hashlib
import json
import re
from fractions import Fraction as F
from math import isfinite
from pathlib import Path
from struct import iter_unpack, pack

CASE_NAMES = ("gapped", "tied_cutoff")
MATRIX_SHAPES = {
    "outer": (5, 4),
    "neighbor-u": (5, 5),
    "neighbor-v": (5, 5),
    "weights": (1, 2),
    "candidate": (4, 3),
    "backend-operand": (4, 4),
}

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--capture", required=True, type=Path)
parser.add_argument("--output", required=True, type=Path)
args = parser.parse_args()
root = args.capture.resolve()
destination = args.output.resolve()
if destination.exists():
    parser.error("output must not already exist")
if destination.is_relative_to(root) or destination.is_relative_to(
    Path(__file__).resolve().parents[3]
):
    parser.error(
        "replay output must be outside the input capture and Formal repository"
    )


def checked_snapshots(receipt):
    """Require the fixed identity/extents and return the exact verified buffers.

    Additional producer diagnostics are not authenticated. These structural and
    byte checks supply no claim about who produced the files or their physical
    meaning. Matrix names are closed, so metadata cannot select another path.
    """
    if type(receipt) is not dict:
        raise ValueError("capture record must be a JSON object")
    if receipt.get("owner_commit") != "8d0ef5ee92f703685b7093ac5feee654a5be5711":
        raise ValueError("unsupported owner revision")
    if receipt.get("fixture_sha256") != (
        "10925dfe6b58e9b1482bfc8463dffee5c46080fab89575a952aae86c12dd8852"
    ):
        raise ValueError("unsupported fixed fixture identity")
    if receipt.get("coordinate_basis") != ["e1", "e2", "e3", "e4", "e5"]:
        raise ValueError("unexpected fixed coordinate order")
    if type(receipt.get("retained_rank")) is not int or receipt["retained_rank"] != 3:
        raise ValueError("unexpected retained rank")
    if (
        receipt.get("gram_tolerance_squared") != "1/2^72"
        or receipt.get("score_deficit_tolerance") != "1/2^36"
    ):
        raise ValueError("unexpected frozen budget")
    cases = receipt.get("cases")
    if type(cases) is not list or len(cases) != len(CASE_NAMES):
        raise ValueError("expected exactly two case records")
    snapshots = {}
    for case in cases:
        if type(case) is not dict or type(case.get("case")) is not str:
            raise ValueError("case record must have a literal name")
        name = case["case"]
        if name not in CASE_NAMES or name in snapshots:
            raise ValueError("expected one gapped and one tied_cutoff case")
        matrices = case.get("matrices")
        if type(matrices) is not dict or set(matrices) != set(MATRIX_SHAPES):
            raise ValueError("case must contain the complete fixed matrix inventory")
        buffers = {}
        for label, (rows, columns) in MATRIX_SHAPES.items():
            record = matrices[label]
            if type(record) is not dict:
                raise ValueError("matrix record must be a JSON object")
            size = rows * columns * 16
            for key, expected in [
                ("rows", rows),
                ("columns", columns),
                ("bytes", size),
            ]:
                if type(record.get(key)) is not int or record[key] != expected:
                    raise ValueError("matrix record has an inconsistent extent")
            digest = record.get("sha256")
            if type(digest) is not str or re.fullmatch("[0-9a-f]{64}", digest) is None:
                raise ValueError("matrix record requires its SHA256 identity")
            with (root / name / (label + ".bin")).open("rb") as stream:
                data = stream.read(size + 1)
            if len(data) != size or hashlib.sha256(data).hexdigest() != digest:
                raise ValueError("captured data identity mismatch")
            buffers[label] = data
        snapshots[name] = buffers
    return snapshots


def unique_json_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError("capture JSON must not repeat object fields")
        result[key] = value
    return result


snapshots = checked_snapshots(
    json.loads(
        (root / "capture.json").read_bytes(), object_pairs_hook=unique_json_object
    )
)


def z(a=0, b=0):
    return (F(a), F(b))


def add(x, y):
    return (x[0] + y[0], x[1] + y[1])


def mul(x, y):
    return (x[0] * y[0] - x[1] * y[1], x[0] * y[1] + x[1] * y[0])


def conj(x):
    return (x[0], -x[1])


def mm(A, B):
    return [
        [
            sumz(mul(x, y) for x, y in zip(row, col, strict=True))
            for col in zip(*B, strict=True)
        ]
        for row in A
    ]


def sumz(xs):
    r = z()
    for x in xs:
        r = add(r, x)
    return r


def adj(A):
    return [[conj(x) for x in col] for col in zip(*A, strict=True)]


def decode(data, cols):
    pairs = []
    for real, imag in iter_unpack("<dd", data):
        if not (isfinite(real) and isfinite(imag)):
            raise ValueError("proposal input must contain finite binary64 entries")
        pairs.append((F(real), F(imag)))
    return [pairs[i : i + cols] for i in range(0, len(pairs), cols)]


def rat(q):
    return (
        str(q.numerator) if q.denominator == 1 else f"({q.numerator} / {q.denominator})"
    )


def exact(q):
    return f"⟨{rat(q[0])}, {rat(q[1])}⟩"


def matrix(A):
    return "!![" + ";\n    ".join(", ".join(exact(x) for x in row) for row in A) + "]"


def words(data, rows, cols):
    if len(data) != rows * cols * 16:
        raise ValueError("logical-word literal requires the exact rectangular extent")
    pairs = list(iter_unpack("<QQ", data))
    return (
        "!!["
        + ";\n    ".join(
            ", ".join(f"({a}, {b})" for a, b in pairs[i : i + cols])
            for i in range(0, len(pairs), cols)
        )
        + "]"
    )


def synthetic_words(A):
    """Encode only an explicitly synthetic exact dyadic control, never a return."""
    data = b""
    for row in A:
        for real, imag in row:
            re, im = float(real), float(imag)
            if F(re) != real or F(im) != imag:
                raise ValueError(
                    "synthetic control must have exact binary64 components"
                )
            data += pack("<dd", re, im)
    return words(data, len(A), len(A[0]))


source = """import ProjectKoios.Numerics.Certificates.FrozenSelection

open scoped Matrix Matrix.Norms.Frobenius
open Matrix
open ProjectKoios.Numerics.Certificates.ComplexBinary64
open ProjectKoios.Numerics.Certificates.FrozenSelection
namespace FrozenSelectionCapture
"""
records = []
report_names = []
reference = [
    [z(1), z(), z(), z()],
    [z(), z(1), z(), z()],
    [z(), z(), z(F(1, 2)), z(0, F(-1, 2))],
    [z(), z(), z(0, F(1, 2)), z(F(1, 2))],
]
for case, prefix in [("gapped", "gapped"), ("tied_cutoff", "tied")]:
    buffers = snapshots[case]
    C = decode(buffers["candidate"], 3)
    G = mm(adj(C), C)
    if any(G[i][j] != z() for i in range(3) for j in range(3) if i != j):
        raise ValueError("proposal requires a diagonal column Gram")
    if any(G[i][i][1] != 0 or G[i][i][0] <= 0 for i in range(3)):
        raise ValueError("proposal requires a positive column Gram")
    W = [
        [tuple(v / G[i][i][0] for v in conj(C[j][i])) for j in range(4)]
        for i in range(3)
    ]
    P = mm(C, W)
    B = decode(buffers["outer"], 4)
    U = decode(buffers["neighbor-u"], 5)
    V = decode(buffers["neighbor-v"], 5)
    w = [F(3, 4), F(1, 4)] if case == "gapped" else [F(1, 2)] * 2
    if decode(buffers["weights"], 2) != [[z(value) for value in w]]:
        raise ValueError("captured weights differ from the fixed input")
    K = [
        [
            add(tuple(t * w[0] for t in U[i][j]), tuple(t * w[1] for t in V[i][j]))
            for j in range(5)
        ]
        for i in range(5)
    ]
    Z = mm(mm(adj(B), K), B)
    if Z != decode(buffers["backend-operand"], 4):
        raise ValueError("backend operand differs from the exact fixed score")
    R = [[z() for _ in range(4)] for _ in range(6)]
    if case == "gapped":
        t = F(1, 4)
        R[0][0] = z(F(3, 4))
        R[1][0] = z(F(1, 4))
        R[2][1] = R[3][1] = R[4][1] = z(F(1, 2))
        R[5][2] = z(F(1, 2))
        R[5][3] = z(0, F(-1, 2))
    else:
        t = F(1, 2)
        R[0][0] = z(F(1, 2))
        R[1][1] = R[2][1] = z(F(1, 2))
    rr = mm(adj(R), R)
    if any(
        Z[i][j] != add(rr[i][j], z(t if i == j else 0))
        for i in range(4)
        for j in range(4)
    ):
        raise ValueError("fixed dual identity does not match the input")
    selected = sum(mm(P, Z)[i][i][0] for i in range(4))
    rawscore = sum(mm(mm(adj(C), Z), C)[i][i][0] for i in range(3))
    upper = 3 * t + sum(rr[i][i][0] for i in range(4))
    gram = sum(
        (G[i][j][0] - (i == j)) ** 2 + G[i][j][1] ** 2
        for i in range(3)
        for j in range(3)
    )
    budget = abs(rawscore - selected) + upper - selected
    if gram > F(1, 2**72) or budget > F(1, 2**36):
        raise ValueError("proposal does not meet the unchanged fixed budgets")
    records.append(
        {
            "case": case,
            "raw_gram_defect_squared": str(gram),
            "selected_projector_score": str(selected),
            "dual_upper": str(upper),
            "raw_score": str(rawscore),
            "combined_score_budget_used": str(budget),
            "projector": [[[str(x), str(y)] for x, y in row] for row in P],
            "raw_gram_is_exact": gram == 0,
            "projector_matches_reference": P == reference if case == "gapped" else None,
        }
    )
    source += f"""\nprivate def {prefix} : Certificate 5 4 3 2 6 0 where
  outerFrame := {words(buffers["outer"], 5, 4)}
  neighbor := ![{words(buffers["neighbor-u"], 5, 5)},
    {words(buffers["neighbor-v"], 5, 5)}]
  weight := ![{rat(w[0])}, {rat(w[1])}]
  candidate := {words(buffers["candidate"], 4, 3)}
  projector := {matrix(P)}
  leftInverse := {matrix(W)}
  upperFactor := {matrix(R)}
  lowerFactor := fun i => Fin.elim0 i
  shift := {rat(t)}
  gramToleranceSq := 1 / 2 ^ 72
  scoreTolerance := 1 / 2 ^ 36

theorem {prefix}_accepted : {prefix}.check = true := by decide +kernel
theorem {prefix}_sound : {prefix}.Sound := Certificate.check_sound {prefix}_accepted
"""
    report_names.extend([prefix + "_accepted", prefix + "_sound"])
    if case == "gapped":
        same = P == reference
        projector_name = (
            "gapped_matches_authored_projector"
            if same
            else "gapped_differs_from_authored_projector"
        )
        relation = "=" if same else "≠"
        gram_exact = gram == 0
        gram_name = (
            "gapped_exact_raw_gram" if gram_exact else "gapped_not_exact_raw_gram"
        )
        gram_relation = "=" if gram_exact else "≠"
        budget_name = (
            "gapped_zero_gram_budget_accepted"
            if gram_exact
            else "gapped_zero_gram_budget_rejected"
        )
        budget_result = "true" if gram_exact else "false"
        observations = f"""
-- These are checked observations of the supplied gapped words, not preconditions.
theorem {projector_name} : gapped.projector {relation} {matrix(reference)} := by
  decide +kernel

theorem {gram_name} :
    (decode gapped.candidate)ᴴ * decode gapped.candidate {gram_relation} 1 := by
  decide +kernel

theorem {budget_name} :
    ({{ gapped with gramToleranceSq := 0 }}).check = {budget_result} := by
  decide +kernel
"""
        observation_names = [projector_name, gram_name, budget_name]

# Choose a distinct synthetic tied optimum without prescribing the actual tie.
other = 3 if P[2][2] == z(1) else 2
OC = [[z() for _ in range(3)] for _ in range(4)]
OC[0][0] = OC[1][1] = OC[other][2] = z(1)
OP = mm(OC, adj(OC))
OW = adj(OC)
# Fixed opposite-cutoff-line foil, independent of either actual returned candidate.
wrong_columns = [
    [z(1), z(), z()],
    [z(), z(1), z()],
    [z(), z(), z(F(1, 2), F(1, 2))],
    [z(), z(), z(F(1, 2), F(-1, 2))],
]
wrong_inverse = adj(wrong_columns)
wrong_projector = mm(wrong_columns, wrong_inverse)
source += observations
report_names.extend(observation_names)
source += f"""
theorem forged_inverse_rejected :
    ({{ gapped with leftInverse := 0 }}).check = false := by decide +kernel

theorem invalid_candidate_rejected :
    ({{ gapped with candidate := fun _ _ => (9218868437227405312, 0) }}).check =
      false := by
  decide +kernel

private def tiedOther : Certificate 5 4 3 2 6 0 :=
  {{ tied with
    candidate := {synthetic_words(OC)}
    projector := {matrix(OP)}
    leftInverse := {matrix(OW)} }}

theorem tied_other_range_accepted : tiedOther.check = true := by decide +kernel
theorem tied_ranges_differ : tiedOther.projector ≠ tied.projector := by decide +kernel

-- Synthetic feasible but suboptimal opposite-line frame, never a returned payload.
private def wrongGapped : Certificate 5 4 3 2 6 0 :=
  {{ gapped with
    candidate := {synthetic_words(wrong_columns)}
    projector := {matrix(wrong_projector)}
    leftInverse := {matrix(wrong_inverse)} }}

-- Verify that rejection is an objective failure, not a malformed range witness.
example :
    wrongGapped.leftInverse * decode wrongGapped.candidate = 1 ∧
    decode wrongGapped.candidate * wrongGapped.leftInverse = wrongGapped.projector ∧
    wrongGapped.projector.IsHermitian ∧
    exactFrobeniusPower ((decode wrongGapped.candidate)ᴴ *
      decode wrongGapped.candidate - 1) = 0 := by decide +kernel

example :
    wrongGapped.shift * 3 +
      (trace (wrongGapped.upperFactorᴴ * wrongGapped.upperFactor)).re -
      (trace (wrongGapped.projector * wrongGapped.scoreMatrix)).re =
      (1 / 2 : ℚ) := by decide +kernel

theorem gapped_wrong_range_rejected : wrongGapped.check = false := by decide +kernel
"""
report_names.extend(
    [
        "forged_inverse_rejected",
        "invalid_candidate_rejected",
        "tied_other_range_accepted",
        "tied_ranges_differ",
        "gapped_wrong_range_rejected",
    ]
)
source += "\n" + "\n".join("#print axioms " + name for name in report_names)
source += "\n\nend FrozenSelectionCapture\n"
destination.mkdir(parents=True, exist_ok=False)
(destination / "Replay.lean").write_text(source)
(destination / "proposed-witnesses.json").write_text(
    json.dumps(records, indent=2) + "\n"
)
print(json.dumps(records, indent=2))
