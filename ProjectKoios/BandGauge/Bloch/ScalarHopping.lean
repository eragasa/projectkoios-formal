/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.CondensedMatter.Bloch.ScalarDispersion

/-!
# Ordered scalar hopping and KSD range truncation

An ordered coefficient inventory determines the adopted Alpha symbol and its finite-range
curvature error without assuming exact Hermiticity or numerical execution.

## i. Overview

KSD's `BlockHoppingModel1D` stores one block per strictly increasing integer representative.
In its scalar case, exact coefficients `c i` and representatives `m i` are embedded into the
existing Alpha finite-support matrix carrier, not a second Hamiltonian or Fourier framework.
The same index selects both representative and coefficient. Injectivity identifies the actual
coefficient at each displacement; without it, the constructor sums collisions rather than
silently choosing a block. The mathematical sums do not authenticate wire order or Float bits.

The runtime retains the positions with `|m i| ≤ R`, preserves their source order and uses their
unchanged blocks. `retainedIndices` encodes exactly this finite predicate with nonnegative `R`.
The complex and real-projected curvature errors are bounded by the omitted coefficients with
squared integer weights. The bound compares one finite represented model with its restriction;
it is not a bound against a continuum/infinite band or a direct least-squares refit. Exact
coefficients are supplied parameters, not reconstructed runtime numbers.

The inspected retained M1 package has the 64 representatives `-32,…,31`. The explicit inventory
below selects positions `31,32,33` at range one, hence representatives `-1,0,1`. Its coefficients
remain arbitrary exact complex parameters; the identity is not an authenticated JSON parser or
certificate for the retained output. No Nyquist re-lifting, modular Hermitian completion, edge
half-weight, unit conversion or assumed imaginary cancellation is introduced.

## ii. Key results

- `scalarHoppingFamily_at`: exact representative/coefficient correspondence under injectivity.
- `scalarHoppingFamily_filter_image`: the selected positional inventory is the actual Alpha mask.
- `range_curvature_error_le`: finite omitted-hopping error for the actual range predicate.
- `range_re_curvature_error_le`: the same bound for the real-projected diagnostic.
- `isolatedBand_range_one_re_curvature`: the selected 64-to-three-term exact formula.

## iii. Contents

- Ordered inventory and finite masks
- Curvature and omitted-coefficient bounds
- Inspected M1 representative specialization

## iv. Sources and authority

Koios-only source/API binding, not an upstream generic-module proposal. Owner `ksdft2effmass`,
branch `work/monograph-current-library-capabilities`, inspected HEAD
`4835e7bf9161729cc8f0537bcc13db083896a6ae`; repository dirty limits remain in the source audit.
`python/src/ksdft2effmass/solid_state/hopping_transforms.py:118–160,279–315,399–499` gives ordered
unique representatives, positive phase and the range predicate. The analyzer at
`analysis/hopping_diagnostics.py:312–328` reports the real zone-center moment;
`periodic1d/isolated_band/calculate.py:192–265` distinguishes truncation from direct refitting.
The monograph `chapters/isolated-band-fourier-reduction.tex:581–599` supplies the derivative
formula; the finite-tail inequality is a local corollary, not an attributed source theorem.

The retained `calculations/ICMSEP2026/conference/paper_1/isolated-band/result.json` has SHA-256
`c7262e3527a58dfd8fe237fa495549c53a1a65f3e46a98ed6d40673f14b6a394`. Only its integer inventory
is specialized. Missing execution words and historical source correlation remain unresolved.
The abstract mathematics also allows empty selections, which the Python constructor rejects;
using it for an actual runtime object additionally requires that object's nonempty contract.
See the expanded existing scalar-curvature dossier and `docs/api-maps/tight-binding-curvature.md`.

```mermaid
flowchart TD
    input["Fixed strictly increasing integer labels<br/>and paired exact complex coefficients"] --> family["BG-KSD-SCALAR-DEF-001 / LEM-002<br/>Existing Alpha carrier, coefficient binding"]
    mask["Actual source predicate abs(m) <= R"] --> selected["BG-KSD-SCALAR-LEM-003<br/>Position selection equals Alpha filter"]
    family --> selected
    bound["CM-BLOCH-SCALAR-THM-002<br/>Finite omitted-coefficient bound"] --> range["BG-KSD-SCALAR-THM-001<br/>Range curvature error"]
    selected --> range
    range --> real["BG-KSD-SCALAR-LEM-006<br/>Reported real curvature bound"]
    inventory["Inspected M1 labels -32 to 31"] --> case["BG-KSD-SCALAR-LEM-008/009<br/>Range-one positions and exact formula"]
    selected --> case
```
-/

@[expose] public section
open scoped BigOperators Matrix
namespace ProjectKoios.BandGauge.Bloch
open ProjectKoios.CondensedMatter.Bloch
/-- Embed corresponding positions of the supplied exact scalar inventory in the existing Alpha
hopping carrier. Coincident labels are summed; coefficient extraction requires injectivity.

Project Koios declaration ID: `BG-KSD-SCALAR-DEF-001`. -/
noncomputable def scalarHoppingFamily {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (A : Finset (Fin n)) : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ :=
  ∑ i ∈ A, Finsupp.single (fun _ => m i) (Matrix.of fun _ _ => c i)

/-- The source range predicate on positions, without reordering or modifying coefficients.

Project Koios declaration ID: `BG-KSD-SCALAR-DEF-002`. -/
def retainedIndices {n : ℕ} (m : Fin n → ℤ) (R : ℕ) : Finset (Fin n) :=
  Finset.univ.filter fun i => |m i| ≤ (R : ℤ)

/-- Unique integer labels remain unique in the adopted one-coordinate lattice.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-001`. -/
lemma coordinate_injective {n : ℕ} (m : Fin n → ℤ) (hm : Function.Injective m) :
    Function.Injective (fun i : Fin n => (fun _ : Fin 1 => m i)) := by
  intro i j h
  exact hm (congrFun h 0)

/-- Every selected position supplies exactly its paired scalar block at its integer displacement.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-002`. -/
lemma scalarHoppingFamily_at {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : Function.Injective m) (A : Finset (Fin n)) (i : Fin n) (hi : i ∈ A) :
    (scalarHoppingFamily m c A (fun _ => m i)) 0 0 = c i := by
  classical
  unfold scalarHoppingFamily
  simp only [Finset.sum_apply', Matrix.sum_apply]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hji
    have hne : (fun _ : Fin 1 => m j) ≠ (fun _ => m i) :=
      fun h => hji (coordinate_injective m hm h)
    simp [hne]
  · exact fun hn => (hn hi).elim

/-- Selecting positions is exactly the existing family's finite displacement filter; uniqueness
prevents an unselected colliding position from leaking into the selected family.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-003`. -/
lemma scalarHoppingFamily_filter_image {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : Function.Injective m) (A : Finset (Fin n)) :
    (scalarHoppingFamily m c Finset.univ).filter
      (· ∈ A.image (fun i => (fun _ : Fin 1 => m i))) = scalarHoppingFamily m c A := by
  classical
  unfold scalarHoppingFamily
  rw [Finsupp.filter_sum]
  have hf (i : Fin n) :
      (Finsupp.single (fun _ : Fin 1 => m i) (Matrix.of fun _ _ : Fin 1 => c i)).filter
        (· ∈ A.image (fun j => (fun _ : Fin 1 => m j))) =
      if i ∈ A then Finsupp.single (fun _ => m i) (Matrix.of fun _ _ => c i) else 0 := by
    have hi : (fun _ : Fin 1 => m i) ∈ A.image (fun j => (fun _ : Fin 1 => m j)) ↔ i ∈ A := by
      simp only [Finset.mem_image]
      constructor
      · rintro ⟨j, hj, he⟩
        exact (coordinate_injective m hm he) ▸ hj
      · intro h; exact ⟨i, h, rfl⟩
    by_cases h : i ∈ A
    · rw [ite_eq_left h, Finsupp.filter_single_of_pos _ (hi.mpr h)]
    · rw [ite_eq_right h, Finsupp.filter_single_of_neg _ (fun h' => h (hi.mp h'))]
  simp_rw [hf]
  rw [← Finset.sum_filter]
  simp

/-- The adopted derivative formula uses the paired coefficient and squared integer of each
selected source position, without a modular representative substitution.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-004`. -/
lemma scalarHoppingFamily_curvature_zero {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : Function.Injective m) (A : Finset (Fin n)) :
    deriv (deriv (scalarDispersion (scalarHoppingFamily m c A))) 0 =
      -((2 * Real.pi : ℝ) : ℂ)^2 * ∑ i ∈ A, (m i : ℂ)^2 * c i := by
  classical
  rw [← scalarHoppingFamily_filter_image m c hm A, curvature_zero_filter]
  rw [Finset.sum_image (coordinate_injective m hm).injOn]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [scalarHoppingFamily_at m c hm _ i (Finset.mem_univ _)]

/-- Nested selections of the same exact inventory obey the adopted finite-tail curvature bound.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-005`. -/
lemma norm_scalarHoppingFamily_curvature_sub_le {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : Function.Injective m) (F S : Finset (Fin n)) (h : S ⊆ F) :
    ‖deriv (deriv (scalarDispersion (scalarHoppingFamily m c F))) 0 -
      deriv (deriv (scalarDispersion (scalarHoppingFamily m c S))) 0‖ ≤
      (2 * Real.pi)^2 * ∑ i ∈ F \ S, (m i : ℝ)^2 * ‖c i‖ := by
  classical
  rw [← scalarHoppingFamily_filter_image m c hm F, ← scalarHoppingFamily_filter_image m c hm S]
  have hb := norm_curvature_zero_filter_sub_le (scalarHoppingFamily m c Finset.univ)
    (F.image (fun i => (fun _ : Fin 1 => m i)))
    (S.image (fun i => (fun _ : Fin 1 => m i))) (Finset.image_subset_image h)
  have he : F.image (fun i => (fun _ : Fin 1 => m i)) \ S.image (fun i => (fun _ : Fin 1 => m i)) =
      (F \ S).image (fun i => (fun _ : Fin 1 => m i)) := by
    exact (Finset.image_sdiff F S (coordinate_injective m hm)).symm
  rw [he, Finset.sum_image (coordinate_injective m hm).injOn] at hb
  simpa only [scalarHoppingFamily_at m c hm _ _ (Finset.mem_univ _)] using hb

/-- KSD's actual range predicate has curvature error controlled by the omitted squared-label
absolute coefficients of the same finite model, not by a sampled energy error or refit residual.

Project Koios declaration ID: `BG-KSD-SCALAR-THM-001`. -/
theorem range_curvature_error_le {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : StrictMono m) (R : ℕ) :
    ‖deriv (deriv (scalarDispersion (scalarHoppingFamily m c Finset.univ))) 0 -
      deriv (deriv (scalarDispersion (scalarHoppingFamily m c (retainedIndices m R)))) 0‖ ≤
      (2 * Real.pi)^2 * ∑ i ∈ Finset.univ.filter (fun i => (R : ℤ) < |m i|),
        (m i : ℝ)^2 * ‖c i‖ := by
  classical
  have h := norm_scalarHoppingFamily_curvature_sub_le m c hm.injective
    Finset.univ (retainedIndices m R) (Finset.subset_univ _)
  have he : Finset.univ \ retainedIndices m R = Finset.univ.filter (fun i => (R : ℤ) < |m i|) := by
    ext i
    simp [retainedIndices]
  rw [he] at h
  exact h

/-- The real-projected diagnostic obeys the same omitted-coefficient bound, without silently
promoting approximate conjugate pairing to exact Hermiticity.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-006`. -/
lemma range_re_curvature_error_le {n : ℕ} (m : Fin n → ℤ) (c : Fin n → ℂ)
    (hm : StrictMono m) (R : ℕ) :
    |deriv (deriv (fun k => (scalarDispersion (scalarHoppingFamily m c Finset.univ) k).re)) 0 -
      deriv (deriv (fun k =>
        (scalarDispersion (scalarHoppingFamily m c (retainedIndices m R)) k).re)) 0| ≤
      (2 * Real.pi)^2 * ∑ i ∈ Finset.univ.filter (fun i => (R : ℤ) < |m i|),
        (m i : ℝ)^2 * ‖c i‖ := by
  rw [deriv_deriv_re_scalarDispersion, deriv_deriv_re_scalarDispersion]
  calc
    _ ≤ ‖scalarCurvature (scalarHoppingFamily m c Finset.univ) 0 -
        scalarCurvature (scalarHoppingFamily m c (retainedIndices m R)) 0‖ := by
      simpa using Complex.abs_re_le_norm
        (scalarCurvature (scalarHoppingFamily m c Finset.univ) 0 -
          scalarCurvature (scalarHoppingFamily m c (retainedIndices m R)) 0)
    _ ≤ _ := by
      simpa only [deriv_deriv_scalarDispersion] using range_curvature_error_le m c hm R

/-- The literal fixed integer inventory of the inspected retained M1 complete transform.
Only labels are instantiated; exact coefficients and their runtime authentication remain separate.

Project Koios declaration ID: `BG-KSD-SCALAR-DEF-003`. -/
def isolatedBandRepresentatives64 (i : Fin 64) : ℤ := (i.val : ℤ) - 32

/-- The inspected 64 representative labels have the source's strictly increasing order.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-007`. -/
lemma strictMono_isolatedBandRepresentatives64 : StrictMono isolatedBandRepresentatives64 := by
  intro i j h
  unfold isolatedBandRepresentatives64
  exact sub_lt_sub_right (by exact_mod_cast h) 32

/-- Range one selects precisely positions 31, 32 and 33 of the fixed 64-label inventory.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-008`. -/
lemma retainedIndices_isolatedBandRepresentatives64_one :
    retainedIndices isolatedBandRepresentatives64 1 = {31, 32, 33} := by decide +kernel

/-- With the actual fixed range-one labels, the real diagnostic is the negative squared two-pi
factor times the two nonzero-displacement real coefficients; the on-site term drops out.

Project Koios declaration ID: `BG-KSD-SCALAR-LEM-009`. -/
lemma isolatedBand_range_one_re_curvature (c : Fin 64 → ℂ) :
    deriv (deriv (fun k => (scalarDispersion
      (scalarHoppingFamily isolatedBandRepresentatives64 c
        (retainedIndices isolatedBandRepresentatives64 1)) k).re)) 0 =
      -(2 * Real.pi)^2 * ((c 31).re + (c 33).re) := by
  have hc := scalarHoppingFamily_curvature_zero isolatedBandRepresentatives64 c
    strictMono_isolatedBandRepresentatives64.injective (retainedIndices isolatedBandRepresentatives64 1)
  rw [deriv_deriv_re_scalarDispersion, ← deriv_deriv_scalarDispersion, hc]
  rw [retainedIndices_isolatedBandRepresentatives64_one]
  norm_num [isolatedBandRepresentatives64, pow_two]
end ProjectKoios.BandGauge.Bloch
