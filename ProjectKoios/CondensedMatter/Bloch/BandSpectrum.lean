/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Spectrum

/-!
# Ordered bands of the fixed represented Hamiltonian

Exact unitary coordinate changes preserve descending eigenenergy arrays, including multiplicities.

## i. Overview

Read each sampled Hermitian Hamiltonian by its ordered eigenvalues, including multiplicity.
An exact pointwise right gauge preserves these entire arrays, not just the set of energies.
An energy-reference shift cancels in any difference of labeled samples, even if two gauges
are displayed relative to different constant reference energies.

Intended semantic target: PhyslibAlpha, proposed file
`PhyslibAlpha/CondensedMatter/Bloch/BandSpectrum.lean`, namespace `CondensedMatter.Bloch`.
This is prospective placement of a local adapter, not a claim that the target file exists
or an upstream port, submission or acceptance.
This local adapter works on an arbitrary index of samples, using the native Mathlib Hermitian
spectrum. It does not assert smooth band labels, interpolation fidelity, or a calculation
with a changed Hamiltonian. The sample type needs no finiteness or topology. Native
`eigenvalues₀` is descending and is not the ascending prescribed-mode convention of the
finite-well API. Plotting-reference cancellation does not identify absolute energy zeros
or authorize shifting an operator/observable comparison to fit an error budget.

## ii. Key results

- `orderedBandEnergies_rightConjugation`: identical ordered bands under an exact pointwise gauge.
- `orderedBandEnergyDifference_rightConjugation_sub_reference`: common within-field reference
  shifts do not affect labeled differences.

## iii. Table of contents

- A. Proof schematic

## iv. References

Pinned Mathlib `Matrix.charpoly_mul_comm`,
`Matrix.IsHermitian.eigenvalues_eq_eigenvalues_iff` and `eigenvalues₀_antitone`.
The complete local companion is
`proofs/CondensedMatter/CM-BLOCH-BANDS-THM-001-ordered-gauge-spectrum.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    U[Exact pointwise unitary] --> P[Same characteristic polynomial]
    P --> E[Same ordered spectrum with multiplicity]
    H[Hermitian Hamiltonian] --> E
    E --> F[Same energy field on the supplied samples]
    F --> D[Same labeled energy differences]
    R[Constant energy reference within each field] --> D
```
-/

@[expose] public section

open scoped Matrix

namespace ProjectKoios.CondensedMatter.Bloch

variable {K n : Type*} [Fintype n] [DecidableEq n]

/--
descending eigenenergies at each sample of a Hermitian
field.

All multiplicities are retained; no tracking of eigenvectors through crossings
or occupation of bands is part of this definition.

Project Koios declaration ID: `CM-BLOCH-BANDS-DEF-001`.
-/
noncomputable def orderedBandEnergies
    (H : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian) :
    K → Fin (Fintype.card n) → ℝ := fun k => (hH k).eigenvalues₀

/--
the complete, untruncated ordered band field agrees after
pointwise unitary right conjugation.

The result includes degenerate levels with their
multiplicities, requires no isolated-band hypothesis, and applies on the same samples.

Project Koios declaration ID: `CM-BLOCH-BANDS-THM-001`.
-/
theorem orderedBandEnergies_rightConjugation
    (H : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian)
    (U : K → Matrix.unitaryGroup n ℂ) :
    orderedBandEnergies
      (fun k => (U k : Matrix n n ℂ)ᴴ * H k * (U k : Matrix n n ℂ))
      (fun k => Matrix.isHermitian_conjTranspose_mul_mul (U k : Matrix n n ℂ) (hH k)) =
      orderedBandEnergies H hH := by
  funext k j
  let V : Matrix n n ℂ := U k
  have hV : V * Vᴴ = 1 := Matrix.mem_unitaryGroup_iff.mp (U k).property
  have hP : (Vᴴ * H k * V).charpoly = (H k).charpoly := by
    rw [Matrix.charpoly_mul_comm (Vᴴ * H k) V, ← Matrix.mul_assoc, hV, Matrix.one_mul]
  have hA := Matrix.isHermitian_conjTranspose_mul_mul V (hH k)
  have he := (hA.eigenvalues_eq_eigenvalues_iff (hH k)).2 hP
  let e := Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card n))
  simpa only [orderedBandEnergies, Matrix.IsHermitian.eigenvalues, Equiv.symm_apply_apply, e]
    using congrFun he (e j)

/--
a difference of two labeled samples is invariant under the
pointwise unitary even if the two band plots use different additive energy references.

Within each plot, one energy reference is subtracted at both samples.

Project Koios declaration ID: `CM-BLOCH-BANDS-LEM-001`.
-/
lemma orderedBandEnergyDifference_rightConjugation_sub_reference
    (H : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian)
    (U : K → Matrix.unitaryGroup n ℂ) (a b : K) (i j : Fin (Fintype.card n))
    (μ ν : ℝ) :
    let E := orderedBandEnergies
      (fun k => (U k : Matrix n n ℂ)ᴴ * H k * (U k : Matrix n n ℂ))
      (fun k => Matrix.isHermitian_conjTranspose_mul_mul (U k : Matrix n n ℂ) (hH k))
    (E a i - μ) - (E b j - μ) =
      (orderedBandEnergies H hH a i - ν) - (orderedBandEnergies H hH b j - ν) := by
  dsimp only
  rw [orderedBandEnergies_rightConjugation H hH U]
  abel

end ProjectKoios.CondensedMatter.Bloch
