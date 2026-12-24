"""Untrusted diagonal-Gram witness proposal for the two fixed captured controls."""

import argparse
import hashlib
import json
from fractions import Fraction as F
from pathlib import Path
from struct import iter_unpack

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
receipt = json.loads((root / "capture.json").read_bytes())
if {case["case"] for case in receipt["cases"]} != {"gapped", "tied_cutoff"}:
    raise ValueError("expected exactly the two fixed cases")
if receipt["owner_commit"] != "8d0ef5ee92f703685b7093ac5feee654a5be5711":
    raise ValueError("unsupported owner revision")
if (
    receipt["gram_tolerance_squared"] != "1/2^72"
    or receipt["score_deficit_tolerance"] != "1/2^36"
):
    raise ValueError("unexpected frozen budget")
for case in receipt["cases"]:
    for label, record in case["matrices"].items():
        data = (root / case["case"] / (label + ".bin")).read_bytes()
        if (
            hashlib.sha256(data).hexdigest() != record["sha256"]
            or len(data) != record["bytes"]
        ):
            raise ValueError("captured data identity mismatch")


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


def decode(folder, name, cols):
    pairs = [
        (F(re), F(im))
        for re, im in iter_unpack("<dd", (folder / (name + ".bin")).read_bytes())
    ]
    return [pairs[i : i + cols] for i in range(0, len(pairs), cols)]


def rat(q):
    return (
        str(q.numerator) if q.denominator == 1 else f"({q.numerator} / {q.denominator})"
    )


def exact(q):
    return f"⟨{rat(q[0])}, {rat(q[1])}⟩"


def matrix(A):
    return "!![" + ";\n    ".join(", ".join(exact(x) for x in row) for row in A) + "]"


def words(folder, name, rows, cols):
    data = (folder / (name + ".bin")).read_bytes()
    pairs = [
        (
            int.from_bytes(data[i : i + 8], "little"),
            int.from_bytes(data[i + 8 : i + 16], "little"),
        )
        for i in range(0, len(data), 16)
    ]
    assert len(pairs) == rows * cols
    return (
        "!!["
        + ";\n    ".join(
            ", ".join(f"({a}, {b})" for a, b in pairs[i : i + cols])
            for i in range(0, len(pairs), cols)
        )
        + "]"
    )


source = """import ProjectKoios.Numerics.Certificates.FrozenSelection

open scoped Matrix Matrix.Norms.Frobenius
open Matrix
open ProjectKoios.Numerics.Certificates.ComplexBinary64
open ProjectKoios.Numerics.Certificates.FrozenSelection
namespace FrozenSelectionCapture
"""
records = []
for case, prefix in [("gapped", "gapped"), ("tied_cutoff", "tied")]:
    folder = root / case
    C = decode(folder, "candidate", 3)
    G = mm(adj(C), C)
    assert all(G[i][j] == z() for i in range(3) for j in range(3) if i != j)
    assert all(G[i][i][1] == 0 and G[i][i][0] > 0 for i in range(3))
    W = [
        [tuple(v / G[i][i][0] for v in conj(C[j][i])) for j in range(4)]
        for i in range(3)
    ]
    P = mm(C, W)
    B = decode(folder, "outer", 4)
    U = decode(folder, "neighbor-u", 5)
    V = decode(folder, "neighbor-v", 5)
    w = [F(3, 4), F(1, 4)] if case == "gapped" else [F(1, 2)] * 2
    if decode(folder, "weights", 2) != [[z(value) for value in w]]:
        raise ValueError("captured weights differ from the fixed input")
    K = [
        [
            add(tuple(t * w[0] for t in U[i][j]), tuple(t * w[1] for t in V[i][j]))
            for j in range(5)
        ]
        for i in range(5)
    ]
    Z = mm(mm(adj(B), K), B)
    assert Z == decode(folder, "backend-operand", 4)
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
    assert all(
        Z[i][j] == add(rr[i][j], z(t if i == j else 0))
        for i in range(4)
        for j in range(4)
    )
    selected = sum(mm(P, Z)[i][i][0] for i in range(4))
    rawscore = sum(mm(mm(adj(C), Z), C)[i][i][0] for i in range(3))
    upper = 3 * t + sum(rr[i][i][0] for i in range(4))
    gram = sum(
        (G[i][j][0] - (i == j)) ** 2 + G[i][j][1] ** 2
        for i in range(3)
        for j in range(3)
    )
    budget = abs(rawscore - selected) + upper - selected
    assert gram <= F(1, 2**72) and budget <= F(1, 2**36)
    records.append(
        {
            "case": case,
            "raw_gram_defect_squared": str(gram),
            "selected_projector_score": str(selected),
            "dual_upper": str(upper),
            "raw_score": str(rawscore),
            "combined_score_budget_used": str(budget),
            "projector": [[[str(x), str(y)] for x, y in row] for row in P],
        }
    )
    source += f"""\nprivate def {prefix} : Certificate 5 4 3 2 6 0 where
  outerFrame := {words(folder, "outer", 5, 4)}
  neighbor := ![{words(folder, "neighbor-u", 5, 5)},
    {words(folder, "neighbor-v", 5, 5)}]
  weight := ![{rat(w[0])}, {rat(w[1])}]
  candidate := {words(folder, "candidate", 4, 3)}
  projector := {matrix(P)}
  leftInverse := {matrix(W)}
  upperFactor := {matrix(R)}
  lowerFactor := fun i => Fin.elim0 i
  shift := {rat(t)}
  gramToleranceSq := 1 / 2 ^ 72
  scoreTolerance := 1 / 2 ^ 36

 theorem {prefix}_accepted : {prefix}.check = true := by decide +kernel
 theorem {prefix}_sound : {prefix}.Sound := Certificate.check_sound {prefix}_accepted
#print axioms {prefix}_accepted
#print axioms {prefix}_sound
"""
other = 3 if P[2][2] == z(1) else 2
oneword = (4607182418800017408, 0)
OC = [[(0, 0)] * 3 for _ in range(4)]
OC[0][0] = OC[1][1] = OC[other][2] = oneword
OP = [[z(int(i == j and i in (0, 1, other))) for j in range(4)] for i in range(4)]
OW = [[z(int(j == i)) for j in range(4)] for i in (0, 1, other)]
other_words = (
    "!![" + "; ".join(", ".join(f"({x}, {y})" for x, y in row) for row in OC) + "]"
)
source += """

theorem gapped_matches_authored_projector :
    gapped.projector = !![1, 0, 0, 0; 0, 1, 0, 0;
      0, 0, ⟨1 / 2, 0⟩, ⟨0, -(1 / 2)⟩; 0, 0, ⟨0, 1 / 2⟩, ⟨1 / 2, 0⟩] := by
  decide +kernel

theorem gapped_not_exact_raw_gram :
    (decode gapped.candidate)ᴴ * decode gapped.candidate ≠ 1 := by decide +kernel

theorem gapped_zero_gram_budget_rejected :
    ({ gapped with gramToleranceSq := 0 }).check = false := by decide +kernel

theorem forged_inverse_rejected :
    ({ gapped with leftInverse := 0 }).check = false := by decide +kernel

theorem invalid_candidate_rejected :
    ({ gapped with candidate := fun _ _ => (9218868437227405312, 0) }).check =
      false := by
  decide +kernel

private def tiedOther : Certificate 5 4 3 2 6 0 :=
  { tied with
    candidate := @OTHER_WORDS@
    projector := @OTHER_PROJECTOR@
    leftInverse := @OTHER_INVERSE@ }

theorem tied_other_range_accepted : tiedOther.check = true := by decide +kernel
theorem tied_ranges_differ : tiedOther.projector ≠ tied.projector := by decide +kernel

-- Synthetic feasible but suboptimal range; not a substituted numerical return.
private def wrongGapped : Certificate 5 4 3 2 6 0 :=
  { gapped with
    candidate := tied.candidate
    projector := tied.projector
    leftInverse := tied.leftInverse }

theorem gapped_wrong_range_rejected : wrongGapped.check = false := by decide +kernel

#print axioms gapped_matches_authored_projector
#print axioms gapped_not_exact_raw_gram
#print axioms gapped_zero_gram_budget_rejected
#print axioms forged_inverse_rejected
#print axioms invalid_candidate_rejected
#print axioms tied_other_range_accepted
#print axioms tied_ranges_differ
#print axioms gapped_wrong_range_rejected

end FrozenSelectionCapture
"""
source = (
    source.replace("@OTHER_WORDS@", other_words)
    .replace("@OTHER_PROJECTOR@", matrix(OP))
    .replace("@OTHER_INVERSE@", matrix(OW))
)
destination.mkdir(parents=True, exist_ok=False)
(destination / "Replay.lean").write_text(source)
(destination / "proposed-witnesses.json").write_text(
    json.dumps(records, indent=2) + "\n"
)
print(json.dumps(records, indent=2))
