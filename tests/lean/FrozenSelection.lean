import ProjectKoios.Numerics.Certificates.FrozenSelection

open scoped Matrix Matrix.Norms.Frobenius
open Matrix
open ProjectKoios.Numerics.Certificates.ComplexBinary64
open ProjectKoios.Numerics.Certificates.FrozenSelection

namespace FrozenSelectionControls

-- The trace-constrained projector contract covers every orthonormal coefficient frame.
example {d m r k a b : ℕ} {c : Certificate d m r k a b} (h : c.Sound)
    (F : Matrix (Fin m) (Fin r) ℂ) (hF : Fᴴ * F = 1) :
    (trace (Fᴴ * c.scoreMatrix.map embed * F)).re ≤
      (trace (c.projector.map embed * c.scoreMatrix.map embed)).re + c.scoreTolerance := by
  have hQQ : (F * Fᴴ) * (F * Fᴴ) = F * Fᴴ := by
    calc
      _ = F * (Fᴴ * F) * Fᴴ := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hF, Matrix.mul_one]
  have hTr : (trace (F * Fᴴ)).re = r := by
    rw [trace_mul_comm, hF, Matrix.trace_one]
    simp
  have ht : trace ((F * Fᴴ) * c.scoreMatrix.map embed) =
      trace (Fᴴ * c.scoreMatrix.map embed * F) := by
    rw [Matrix.mul_assoc, trace_mul_comm]
  have hs := h.score_comparison (F * Fᴴ) (isHermitian_mul_conjTranspose_self F) hQQ hTr
  rwa [ht] at hs

private def zero : ℕ × ℕ := (0, 0)
private def one : ℕ × ℕ := (4607182418800017408, 0)

-- Synthetic controls only. Actual numerical captures are opt-in and separately identified.
private def selected : Certificate 3 2 1 1 1 0 where
  outerFrame := !![one, zero; zero, one; zero, zero]
  neighbor := ![!![one, zero, zero; zero, zero, zero; zero, zero, zero]]
  weight := ![1]
  candidate := !![one; zero]
  projector := !![1, 0; 0, 0]
  leftInverse := !![1, 0]
  upperFactor := !![1, 0]
  lowerFactor := fun i => Fin.elim0 i
  shift := 0
  gramToleranceSq := 0
  scoreTolerance := 0

example : selected.check = true := by decide +kernel
example : selected.Sound := Certificate.check_sound (by decide +kernel)
example : (selected.projector.map embed).rank = 1 :=
  (Certificate.check_sound (by decide +kernel : selected.check = true)).projector_rank

private def wrongRange : Certificate 3 2 1 1 1 0 :=
  { selected with
    candidate := !![zero; one]
    projector := !![0, 0; 0, 1]
    leftInverse := !![0, 1] }

-- The wrong range is feasible but loses one unit of score, so the zero budget rejects it.
example : wrongRange.check = false := by decide +kernel
example : ({ selected with leftInverse := 0 }).check = false := by decide +kernel
example : ({ selected with upperFactor := (0 : Matrix (Fin 1) (Fin 2) Exact) }).check =
    false := by decide +kernel
example : ({ selected with weight := ![-1] }).check = false := by decide +kernel
example : ({ selected with scoreTolerance := -1 }).check = false := by decide +kernel
example : ({ selected with gramToleranceSq := -1 }).check = false := by decide +kernel
example : ({ selected with neighbor := ![0] }).check = false := by decide +kernel
example : ({ selected with candidate := fun _ _ => (9218868437227405312, 0) }).check = false := by
  decide +kernel

private def tied : Certificate 3 2 1 1 1 0 :=
  { selected with
    neighbor := ![!![one, zero, zero; zero, one, zero; zero, zero, zero]]
    upperFactor := (0 : Matrix (Fin 1) (Fin 2) Exact)
    shift := 1 }
private def tiedOther : Certificate 3 2 1 1 1 0 :=
  { tied with
    candidate := wrongRange.candidate
    projector := wrongRange.projector
    leftInverse := wrongRange.leftInverse }

-- A tied optimum accepts distinct ranges, not a unique reference projector.
example : tied.check = true := by decide +kernel
example : tiedOther.check = true := by decide +kernel
example : tied.projector ≠ tiedOther.projector := by decide +kernel

private def empty : Certificate 0 0 0 0 0 0 where
  outerFrame := fun i => Fin.elim0 i
  neighbor := fun i => Fin.elim0 i
  weight := fun i => Fin.elim0 i
  candidate := fun i => Fin.elim0 i
  projector := fun i => Fin.elim0 i
  leftInverse := fun i => Fin.elim0 i
  upperFactor := fun i => Fin.elim0 i
  lowerFactor := fun i => Fin.elim0 i
  shift := 0
  gramToleranceSq := 0
  scoreTolerance := 0

example : empty.check = true := by decide +kernel
example : empty.Sound := Certificate.check_sound (by decide +kernel)

end FrozenSelectionControls
