/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.Data.Matrix.Basic

/-!
# Cartesian derivatives of finite hopping symbols

## i. Overview

The positive phase uses the Cartesian pairing `k · R`, where momentum and displacement have
reciprocal units. No factor of `2π` remains when the reciprocal basis already includes that
factor. The first and mixed second derivatives of a matrix entry are finite hopping sums with
the same phases and displacement-weighted coefficients. They are derivatives of the matrix
field, not Hessians of eigenvalues or of a moving spectral cluster.

Unlike the one-dimensional reduced-coordinate scalar dispersion, this symbol accepts
rectangular blocks and real Cartesian displacements. It does not pick a lattice basis
or bind a runtime Fourier convention.

## ii. Key results

- `deriv_cartesianHoppingSymbol_entry`: first derivative by one Cartesian component.
- `deriv_cartesianHoppingSymbol_mixed_entry`: any mixed second derivative, including repetition.

## iii. Table of contents

- A. Proof schematic
- B. Cartesian finite synthesis and differentiated coefficients

## iv. References

Mathlib `HasDerivAt.cexp`, `HasDerivAt.sum`, and `Complex.I_sq`.

## A. Proof schematic

```mermaid
flowchart TD
    K[Cartesian phase pairing] --> S[One-coordinate shift multiplies the phase]
    S --> D[First derivative of one hopping term]
    D --> F[Finite sum of displacement-weighted terms]
    F --> M[Second derivative in another coordinate]
    I[Square of the imaginary unit] --> M
```
-/

@[expose] public section

open scoped BigOperators

namespace ProjectKoios.CondensedMatter.Bloch

/-! ### B. Cartesian finite synthesis and differentiated coefficients -/

variable {d ι m n : Type*} [Fintype d] [DecidableEq d]

omit [DecidableEq d] in
/-- `CM-BLOCH-JET-DEF-001`: positive complex hopping phase for Cartesian momentum and
Cartesian displacement in reciprocal units. -/
noncomputable def cartesianHoppingPhase (k R : d → ℝ) : ℂ :=
  Complex.exp (((∑ a, k a * R a : ℝ) : ℂ) * Complex.I)

omit [DecidableEq d] in
/-- `CM-BLOCH-JET-DEF-002`: finite Cartesian matrix symbol with an explicit term inventory.
Repeated displacements are allowed and each occurrence contributes its own block. -/
noncomputable def cartesianHoppingSymbol (s : Finset ι) (R : ι → d → ℝ)
    (C : ι → Matrix m n ℂ) (k : d → ℝ) : Matrix m n ℂ :=
  ∑ r ∈ s, cartesianHoppingPhase k (R r) • C r

private lemma phase_add_single (k R : d → ℝ) (a : d) (t : ℝ) :
    cartesianHoppingPhase (k + Pi.single a t) R =
      cartesianHoppingPhase k R * Complex.exp ((t : ℂ) * ((R a : ℂ) * Complex.I)) := by
  have hs : (∑ b, (k + Pi.single a t : d → ℝ) b * R b) =
      (∑ b, k b * R b) + t * R a := by
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
    congr 1
    rw [Finset.sum_eq_single a]
    · simp
    · intro b _ hb
      simp [Pi.single_eq_of_ne hb]
    · simp
  rw [cartesianHoppingPhase, cartesianHoppingPhase, hs, Complex.ofReal_add, Complex.ofReal_mul,
    add_mul, Complex.exp_add, mul_assoc]

private lemma hasDerivAt_phase_entry (k R : d → ℝ) (a : d) :
    HasDerivAt (fun t : ℝ => cartesianHoppingPhase (k + Pi.single a t) R)
      (cartesianHoppingPhase k R * ((R a : ℂ) * Complex.I)) 0 := by
  simp_rw [phase_add_single]
  have h : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 0 := (hasDerivAt_id 0).ofReal_comp
  simpa using ((h.mul_const ((R a : ℂ) * Complex.I)).cexp).const_mul (cartesianHoppingPhase k R)

/-- `CM-BLOCH-JET-LEM-001`: the first derivative of an entry in coordinate `a` is obtained
by multiplying each original coefficient block by `i * R_a`, without differentiating
any eigenvectors or selecting a band. -/
lemma deriv_cartesianHoppingSymbol_entry (s : Finset ι) (R : ι → d → ℝ)
    (C : ι → Matrix m n ℂ) (k : d → ℝ) (a : d) (i : m) (j : n) :
    deriv (fun t : ℝ => cartesianHoppingSymbol s R C (k + Pi.single a t) i j) 0 =
      cartesianHoppingSymbol s R (fun r => ((R r a : ℂ) * Complex.I) • C r) k i j := by
  have h := HasDerivAt.sum (u := s) fun r _ => (hasDerivAt_phase_entry k (R r) a).mul_const (C r i j)
  have he : (fun t : ℝ => cartesianHoppingSymbol s R C (k + Pi.single a t) i j) =
      ∑ r ∈ s, (fun t : ℝ => cartesianHoppingPhase (k + Pi.single a t) (R r) * C r i j) := by
    funext t
    simp only [cartesianHoppingSymbol, Finset.sum_apply, Matrix.sum_apply, Matrix.smul_apply,
      smul_eq_mul]
  rw [he]
  simpa only [cartesianHoppingSymbol, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, mul_assoc]
    using h.deriv

/-- `CM-BLOCH-JET-THM-001`: the derivative of the first Cartesian entry derivative is
obtained by multiplying each hopping block by the negative displacement product
`-R_a * R_b`. This includes diagonal second derivatives and assumes only finite synthesis. -/
theorem deriv_cartesianHoppingSymbol_mixed_entry (s : Finset ι) (R : ι → d → ℝ)
    (C : ι → Matrix m n ℂ) (k : d → ℝ) (a b : d) (i : m) (j : n) :
    deriv (fun t : ℝ => deriv (fun u : ℝ =>
      cartesianHoppingSymbol s R C ((k + Pi.single b t) + Pi.single a u) i j) 0) 0 =
      cartesianHoppingSymbol s R (fun r => (-((R r a * R r b : ℝ) : ℂ)) • C r) k i j := by
  simp_rw [deriv_cartesianHoppingSymbol_entry]
  have hc : (fun r => ((R r b : ℂ) * Complex.I) • (((R r a : ℂ) * Complex.I) • C r)) =
      fun r => (-((R r a * R r b : ℝ) : ℂ)) • C r := by
    funext r
    rw [smul_smul, Complex.ofReal_mul]
    congr 1
    calc
      _ = (R r a : ℂ) * (R r b : ℂ) * Complex.I ^ 2 := by ring
      _ = _ := by rw [Complex.I_sq]; ring
  rw [hc]

end ProjectKoios.CondensedMatter.Bloch
