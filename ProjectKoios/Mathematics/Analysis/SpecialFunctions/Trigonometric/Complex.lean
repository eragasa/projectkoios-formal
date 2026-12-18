/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# Finite trigonometric normalization

Integral equally spaced angles give an exact finite cosine sum and squared-sine sum.

## i. Overview

These additions belong to the real finite-sum portion of Mathlib's
`Analysis/SpecialFunctions/Trigonometric/Complex.lean`, in semantic namespace `ProjectKoios.Real`.
They reuse native `Real.sin_mul_sum_cos`, integral multiples of pi, and the double-angle identity.
The actual downstream consumer is `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean`; no model or paper is
imported here. No dimension, norm, Fourier-transform or operator framework is introduced.

For natural `N` and `k` with `0 < k ≤ N`, let `θ = kπ/(N+1)`. Then `0 < θ < π`, so the
finite-sum multiplier `sin θ` is nonzero. The resulting identities use ordinary unweighted counting
sums over `i = 0, ..., N-1`; the sine argument is `(i+1)θ`. Indices `k = 0` and `k = N+1` are
excluded, and the hypotheses have no instance when `N = 0`.

## ii. Key results

- `sum_range_cos_dirichlet`: the sum of `cos (2(i+1)θ)` is `-1`.
- `sum_range_sin_sq_dirichlet`: the sum of `sin ((i+1)θ)^2` is `(N+1)/2`.

## iii. Table of contents

- A. Proof schematic
- B. Finite sums

## iv. References

- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `Analysis/SpecialFunctions/Trigonometric/Complex.lean`, `Real.sin_mul_sum_cos`;
  `Trigonometric/Basic.lean`, `sin_nat_mul_pi_sub`, `cos_nat_mul_pi`, and `cos_two_mul`.
- Native API/adaptation observation: `AUD-SRC-068`.

## A. Proof schematic

```mermaid
flowchart TD
    angles["Natural indices: 0 < k ≤ N<br/>θ = kπ/(N+1), sin θ nonzero"]
    native["Native finite cosine-sum identity<br/>sin θ times the sum"]
    cos["MATH-TRIG-FINITE-LEM-001<br/>Double-angle cosine sum = -1"]
    squares["sin² x = (1 - cos 2x)/2"]
    norm["MATH-TRIG-FINITE-LEM-002<br/>Squared-sine sum = (N+1)/2"]
    angles --> cos
    native --> cos
    cos --> norm
    squares --> norm
```

## B. Finite sums
-/

@[expose] public section

namespace ProjectKoios.Real

open scoped BigOperators

/--
The double-angle cosine sum at an admissible integral Dirichlet angle equals minus one.

Project Koios declaration ID: `MATH-TRIG-FINITE-LEM-001`.

The positive index lies at most at `N`, excluding the zero and endpoint aliases where cancellation
of `sin θ` would fail. The argument is a finite counting sum, not an integral or quadrature rule.
-/
lemma sum_range_cos_dirichlet (N k : ℕ) (hk : 0 < k) (hkN : k ≤ N) :
    ∑ i ∈ Finset.range N,
      Real.cos (2 * (((i : ℝ) + 1) * ((k : ℝ) * Real.pi / (N + 1)))) = -1 := by
  let θ : ℝ := (k : ℝ) * Real.pi / (N + 1)
  have hden : 0 < (N : ℝ) + 1 := by positivity
  have hθpos : 0 < θ := div_pos (mul_pos (by exact_mod_cast hk) Real.pi_pos) hden
  have hθlt : θ < Real.pi := by
    dsimp [θ]
    rw [div_lt_iff₀ hden]
    have hklt : (k : ℝ) < (N : ℝ) + 1 := by exact_mod_cast Nat.lt_succ_of_le hkN
    nlinarith [Real.pi_pos]
  have hsin : Real.sin θ ≠ 0 := ne_of_gt (Real.sin_pos_of_pos_of_lt_pi hθpos hθlt)
  have hphase : ((N : ℝ) + 1) * θ = (k : ℝ) * Real.pi := by
    dsimp [θ]
    field_simp
  have hsum := Real.sin_mul_sum_cos N (2 * θ) (2 * θ)
  have h₁ : (2 * θ) / 2 = θ := by ring
  have h₂ : (N : ℝ) * (2 * θ) / 2 = (N : ℝ) * θ := by ring
  have h₃ : ((N : ℝ) - 1) * (2 * θ) / 2 + 2 * θ = ((N : ℝ) + 1) * θ := by ring
  have h₄ (i : ℕ) : (2 * θ) * (i : ℝ) + 2 * θ = 2 * (((i : ℝ) + 1) * θ) := by ring
  simp only [h₁, h₂, h₃, h₄] at hsum
  rw [show (N : ℝ) * θ = (k : ℝ) * Real.pi - θ by linarith,
    hphase, Real.sin_nat_mul_pi_sub, Real.cos_nat_mul_pi] at hsum
  have hp : (-1 : ℝ) ^ k * (-1) ^ k = 1 := by rw [← mul_pow]; norm_num
  have hr : -((-1 : ℝ) ^ k * Real.sin θ) * (-1) ^ k = -Real.sin θ := by
    calc
      -((-1 : ℝ) ^ k * Real.sin θ) * (-1) ^ k =
          -((-1 : ℝ) ^ k * (-1) ^ k) * Real.sin θ := by ring
      _ = -Real.sin θ := by rw [hp]; ring
  rw [hr] at hsum
  apply mul_left_cancel₀ hsin
  simpa only [mul_neg, mul_one] using hsum

/--
The squared sines at an admissible integral angle sum to half the doubled endpoint count.

Project Koios declaration ID: `MATH-TRIG-FINITE-LEM-002`.

Explicitly the unweighted sum is `(N+1)/2`; multiplying its vector entries by
`sqrt (2/(N+1))` will therefore give unit Euclidean length. Only the scalar sum is proved here.
-/
lemma sum_range_sin_sq_dirichlet (N k : ℕ) (hk : 0 < k) (hkN : k ≤ N) :
    ∑ i ∈ Finset.range N,
      Real.sin (((i : ℝ) + 1) * ((k : ℝ) * Real.pi / (N + 1))) ^ 2 =
        ((N : ℝ) + 1) / 2 := by
  have hc := sum_range_cos_dirichlet N k hk hkN
  have hid (x : ℝ) : Real.sin x ^ 2 = (1 - Real.cos (2 * x)) / 2 := by
    nlinarith [Real.cos_two_mul x, Real.sin_sq_add_cos_sq x]
  simp only [div_eq_mul_inv] at hc
  simp_rw [hid, div_eq_mul_inv]
  rw [← Finset.sum_mul, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul, mul_one, hc]
  ring

end ProjectKoios.Real
