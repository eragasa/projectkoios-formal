/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Fourier.Support.IntegerMeshAliasing
public import Mathlib.LinearAlgebra.Matrix.Hermitian

/-!
# Weighted lifts of finite momentum-mesh coefficients

Supplied congruent weighted lifts preserve mesh samples; explicit adjoint pairing gives Hermiticity.

## i. Overview

A finite cyclic coefficient can be distributed over more than one ordinary integer displacement.
If its real weights sum to one and its displacements stay in the same residue class, the lift
preserves every original mesh sample. A pairing of the flattened lifted terms by inversion and
adjoint preserves Hermiticity even off mesh.

Ownership is local BandGauge Fourier support over the existing aliasing adapter and native
Mathlib finite sums and matrix adjoints. The two results have independent premises:
per-original-term weight normalization for mesh preservation, and a supplied bijective
reindexing for Hermiticity. Involutivity is not assumed of that reindexing. Matrix-entry
indices need not be finite in the second result: Hermiticity there is the entrywise
adjoint equality, not a claim about bounded or unbounded operator realization.

This local module characterizes sufficient conditions on a supplied lift. It does
not choose shortest representatives, certify a real-space metric, or establish a crystal action on
Wannier orbitals. No equality to the original off-mesh extension is claimed.

## ii. Key results

- `weightedLift_synthesis_eq_on_uniformMesh`: normalized lifts retain the sampled field.
- `weightedIntegerSynthesis_isHermitian_of_inversionPairing`: inversion-paired lifts are Hermitian.

## iii. Table of contents

- A. Proof schematic

## iv. References

`integerLatticePhase_add_period_on_uniformMesh`, `Complex.exp_conj`, and `Equiv.sum_comp`.
The complete local companion is
`proofs/BandGauge/Fourier/BG-FOURIER-LIFT-THM-002-weighted-mesh-lifts.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    A[Common displacement residues] --> P[Identical phases on the mesh]
    N[Weights sum to one in each class] --> S[Original sampled synthesis]
    P --> S
    C[Real weights and inversion paired adjoints] --> H[Hermitian off mesh synthesis]
    F[Conjugate phases under inversion] --> H
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate Matrix

namespace ProjectKoios.BandGauge.Fourier.Support

variable {d : Type*} [Fintype d]

/--
any finite lift among congruent displacements with unit
weight sum per original term preserves its synthesis at every unshifted mesh sample.

Neither nonnegativity nor shortest-distance selection is needed for this identity.

Project Koios declaration ID: `BG-FOURIER-LIFT-THM-001`.
-/
theorem weightedLift_synthesis_eq_on_uniformMesh
    {ι κ V : Type*} [AddCommMonoid V] [Module ℂ V]
    (s : Finset ι) (lifts : ι → Finset κ) (c : ι → V)
    (N : ℕ) (hN : 0 < N) (p : d → ℤ) (R : ι → d → ℤ)
    (q : ι → κ → d → ℤ) (w : ι → κ → ℝ)
    (hw : ∀ a ∈ s, ∑ b ∈ lifts a, w a b = 1) :
    (∑ a ∈ s, ∑ b ∈ lifts a, ((w a b : ℂ) *
      integerLatticePhase (fun i => (p i : ℝ) / (N : ℝ))
        (fun i => R a i + (N : ℤ) * q a b i)) • c a) =
      ∑ a ∈ s, integerLatticePhase (fun i => (p i : ℝ) / (N : ℝ)) (R a) • c a := by
  apply Finset.sum_congr rfl
  intro a ha
  simp_rw [integerLatticePhase_add_period_on_uniformMesh N hN p (R a)]
  rw [← Finset.sum_smul, ← Finset.sum_mul, ← Complex.ofReal_sum, hw a ha,
    Complex.ofReal_one, one_mul]

/-- Conjugating the supplied positive phase reverses its integer displacement. -/
private lemma conj_integerLatticePhase (k : d → ℝ) (R : d → ℤ) :
    conj (integerLatticePhase k R) = integerLatticePhase k (-R) := by
  rw [integerLatticePhase, integerLatticePhase, ← Complex.exp_conj]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat,
    Pi.neg_apply, Int.cast_neg, mul_neg, Finset.sum_neg_distrib, Complex.ofReal_neg, neg_mul]

/--
the lifted matrix synthesis is Hermitian at every real
fractional momentum if the flattened finite term inventory has a bijective inversion
pairing with matching real weights and adjoint blocks.

Self-paired terms must themselves
meet the displayed conditions; no pairing is inferred from support size.

Project Koios declaration ID: `BG-FOURIER-LIFT-THM-002`.
-/
theorem weightedIntegerSynthesis_isHermitian_of_inversionPairing
    {ι n : Type*} [Fintype ι] (k : d → ℝ) (R : ι → d → ℤ)
    (C : ι → Matrix n n ℂ) (w : ι → ℝ) (e : ι ≃ ι)
    (hR : ∀ a, R (e a) = -R a) (hw : ∀ a, w (e a) = w a)
    (hC : ∀ a, C (e a) = (C a)ᴴ) :
    (∑ a, ((w a : ℂ) * integerLatticePhase k (R a)) • C a).IsHermitian := by
  rw [Matrix.IsHermitian, Matrix.conjTranspose_sum]
  calc
    _ = ∑ a, ((w (e a) : ℂ) * integerLatticePhase k (R (e a))) • C (e a) := by
      apply Finset.sum_congr rfl
      intro a _
      simp only [Matrix.conjTranspose_smul, ← starRingEnd_apply, map_mul, Complex.conj_ofReal,
        conj_integerLatticePhase, hR, hw, hC]
    _ = _ := e.sum_comp fun a => ((w a : ℂ) * integerLatticePhase k (R a)) • C a

end ProjectKoios.BandGauge.Fourier.Support
