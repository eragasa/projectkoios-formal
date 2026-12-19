/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Integer-displacement aliasing on a uniform momentum mesh

Integer-period shifts preserve unshifted mesh samples but need not preserve their extension.

## i. Overview

Ordinary-lattice synthesis uses the positive phase of an integer displacement at a
fractional momentum. Changing a representative by mesh-period multiples leaves the phase
unchanged at the unshifted mesh samples. Between samples those representatives need not
agree. This separates equality of a sampled transform from equality of a chosen extension.

Ownership is local BandGauge Fourier support over Mathlib's real/complex exponential APIs.
This is not a replacement transform or a proposed upstream port. The bridge uses native
complex exponential periodicity. It does
not identify a runtime ordering, select a Nyquist conversion, or bound a material error.

## ii. Key results

- `integerLatticePhase_add_period_on_uniformMesh`: a period change leaves sampled phases unchanged.
- `uniformMesh_synthesis_eq_of_displacement_shifts`: the same holds for finite weighted synthesis.
- `oneDimensional_uniformMesh_alias_separates_at_halfStep`: the two extensions can disagree.

## iii. Table of contents

- A. Proof schematic

## iv. References

Pinned Mathlib `Analysis/SpecialFunctions/Trigonometric/Basic.lean`, specifically
`Complex.exp_int_mul_two_pi_mul_I` and `Complex.exp_pi_mul_I`.
A complete local proof companion is
`proofs/BandGauge/Fourier/BG-FOURIER-ALIAS-THM-002-uniform-mesh-aliasing.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    D[Period change of integer displacement] --> P[Integer change of paired phase at mesh samples]
    P --> E[Complex exponential periodicity]
    E --> S[Termwise equality of finite synthesis]
    D --> H[Half-step away from the mesh]
    H --> W[Distinct phases from the same samples]
```
-/

@[expose] public section

open scoped BigOperators

namespace ProjectKoios.BandGauge.Fourier.Support

variable {d : Type*} [Fintype d]

/--
positive-phase ordinary-lattice character of an integer
 displacement at fractional reciprocal coordinates, with cycles converted by `2π`.

Project Koios declaration ID: `BG-FOURIER-ALIAS-DEF-001`.
-/
noncomputable def integerLatticePhase (k : d → ℝ) (R : d → ℤ) : ℂ :=
  Complex.exp ((2 * (Real.pi : ℂ) * Complex.I) * ((∑ i, k i * (R i : ℝ) : ℝ) : ℂ))

/--
shifting each integer displacement component by a multiple
of the positive mesh count is invisible at the unshifted uniform-mesh samples.

Project Koios declaration ID: `BG-FOURIER-ALIAS-LEM-001`.
-/
lemma integerLatticePhase_add_period_on_uniformMesh
    (N : ℕ) (hN : 0 < N) (j R q : d → ℤ) :
    integerLatticePhase (fun i => (j i : ℝ) / (N : ℝ)) (fun i => R i + (N : ℤ) * q i) =
      integerLatticePhase (fun i => (j i : ℝ) / (N : ℝ)) R := by
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have hdot : (∑ i, ((j i : ℝ) / (N : ℝ)) * ((R i + (N : ℤ) * q i : ℤ) : ℝ)) =
      (∑ i, ((j i : ℝ) / (N : ℝ)) * (R i : ℝ)) + ((∑ i, j i * q i : ℤ) : ℝ) := by
    push_cast
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    field_simp
  unfold integerLatticePhase
  rw [hdot, Complex.ofReal_add, mul_add, Complex.exp_add, Complex.ofReal_intCast,
    mul_comm (2 * (Real.pi : ℂ) * Complex.I) ((∑ i, j i * q i : ℤ) : ℂ),
    Complex.exp_int_mul_two_pi_mul_I, mul_one]

/--
moving any finite collection of coefficient blocks between
congruent displacement representatives preserves the samples of the unshifted finite mesh.
Representatives need not remain distinct; summing over the original terms includes their
combined contributions.

The identity is not asserted for off-mesh synthesis.

Project Koios declaration ID: `BG-FOURIER-ALIAS-THM-001`.
-/
theorem uniformMesh_synthesis_eq_of_displacement_shifts
    {ι V : Type*} [AddCommMonoid V] [Module ℂ V]
    (s : Finset ι) (c : ι → V) (N : ℕ) (hN : 0 < N) (j : d → ℤ)
    (R q : ι → d → ℤ) :
    (∑ a ∈ s, integerLatticePhase (fun i => (j i : ℝ) / (N : ℝ))
      (fun i => R a i + (N : ℤ) * q a i) • c a) =
      ∑ a ∈ s, integerLatticePhase (fun i => (j i : ℝ) / (N : ℝ)) (R a) • c a := by
  apply Finset.sum_congr rfl
  intro a _
  rw [integerLatticePhase_add_period_on_uniformMesh N hN j (R a) (q a)]

/--
the one-dimensional zero and period displacements agree
on every mesh sample, but at the half-step they give phases `1` and `-1`.

Even one
coefficient therefore suffices for nonuniqueness of the ordinary-lattice extension.

Project Koios declaration ID: `BG-FOURIER-ALIAS-THM-002`.
-/
theorem oneDimensional_uniformMesh_alias_separates_at_halfStep
    (N : ℕ) (hN : 0 < N) :
    (∀ j : ℤ, integerLatticePhase (fun _ : Unit => (j : ℝ) / (N : ℝ)) (fun _ => (N : ℤ)) =
      integerLatticePhase (fun _ : Unit => (j : ℝ) / (N : ℝ)) (fun _ => 0)) ∧
    integerLatticePhase (fun _ : Unit => 1 / (2 * (N : ℝ))) (fun _ => (N : ℤ)) = -1 ∧
    integerLatticePhase (fun _ : Unit => 1 / (2 * (N : ℝ))) (fun _ => 0) = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · intro j
    simpa only [mul_one, zero_add] using integerLatticePhase_add_period_on_uniformMesh
      N hN (fun _ : Unit => j) (fun _ => 0) (fun _ => 1)
  · have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    have hhalf : (1 / (2 * (N : ℝ))) * (N : ℝ) = 1 / 2 := by field_simp
    simp only [integerLatticePhase, Fintype.sum_unique, Int.cast_natCast, hhalf,
      Complex.ofReal_div, Complex.ofReal_one, Complex.ofReal_ofNat]
    rw [show 2 * (Real.pi : ℂ) * Complex.I * (1 / 2) = (Real.pi : ℂ) * Complex.I by ring,
      Complex.exp_pi_mul_I]
  · simp [integerLatticePhase]

end ProjectKoios.BandGauge.Fourier.Support
