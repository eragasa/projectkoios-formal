/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.CondensedMatter.Bloch.ScalarDispersion
public import PhyslibAlpha.CondensedMatter.Bloch.TightBindingChain

/-!
# Curvature of the existing tight-binding chain

The adopted chain Hamiltonian and eigenstates supply the scalar Bloch curvature benchmark.

## i. Overview

The physical model is core Physlib's `CondensedMatter.TightBindingChain`: nonzero finite site
count, positive spacing, real on-site energy and real hopping parameter. Alpha's existing
`hopping_hoppingMatrix` connects that Hamiltonian to its finite periodic hopping operator.
This module adds no Hilbert space, Hamiltonian, boundary condition or spectral assumption.
The intended upstream home is `PhyslibAlpha/CondensedMatter/TightBindingChain/Dispersion.lean`,
namespace `CondensedMatter.TightBindingChain`, mirrored locally under `ProjectKoios`.

The construction places the chain's on-site and nearest-neighbour coefficients in Alpha's
existing finitely supported lattice/matrix carrier. Its continuous symbol is
`E0 - 2 t cos (2πκ)`. At the core quantized wavenumbers, `κ = k a/(2π)`, it equals the existing
energy eigenvalue; the actual finite hopping action is proved through the existing operator
bridge. Continuous off-grid values are a Bloch dispersion extension, not additional eigenvalues
of the finite chain. The symmetric real nearest-neighbour coefficients make the two Fourier
sign conventions agree here; no such identification is asserted for a general hopping family.

The reciprocal scale is `G = 2π/a`, hence the physical curve is `E0 - 2 t cos (k a)` and the
physical zone-center curvature is `2 t a²`. Positivity of spacing is inherited from the existing
model. The hopping may have either sign: no band-minimum, positive-mass, nondegenerate-material
or calibrated-unit conclusion follows. The KSD rounded complex coefficients are not silently
replaced by this exactly symmetric real family. Their representation/model errors, numerical
execution, truncation and physical applicability remain separate from this exact benchmark.

## ii. Key results

- `scalarDispersion_eq_energyEigenvalue`: the symbol matches existing quantized eigenvalues.
- `hopping_energyEigenstate_eq_scalarDispersion`: the actual adopted finite hopping action.
- `physicalScalarDispersion_latticeHoppings`: the explicit reciprocal-coordinate conversion.
- `physical_curvature_zero`: the principal physical-coordinate curvature benchmark.

## iii. Table of contents

- A. Existing chain embedded in the hopping carrier
- B. Existing eigenvalues and finite hopping action
- C. Reduced and physical curvature
- D. Proof schematic

## iv. References

- Core Physlib `CondensedMatter/TightBindingChain/Basic.lean`, `energyEigenvalue` and
  `hamiltonian_energyEigenstate`; Alpha `CondensedMatter/Bloch/TightBindingChain.lean`,
  `hopping_hoppingMatrix`, all at `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`.
- `ProjectKoios/CondensedMatter/Bloch/ScalarDispersion.lean`, the adopted finite-symbol derivatives.
- Complete companion: `proofs/CondensedMatter/CM-TB-DISP-THM-001-chain-curvature.tex`.

## D. Proof schematic

```mermaid
flowchart TD
    model["Existing core TightBindingChain<br/>Hamiltonian and eigenstates"] --> family["CM-TB-DISP-DEF-001<br/>Adopted finite-support hopping family"]
    family --> cosine["CM-TB-DISP-LEM-001/002<br/>Cosine symbol and quantized energies"]
    model --> action["CM-TB-DISP-LEM-005<br/>Existing Alpha finite hopping action"]
    cosine --> action
    generic["CM-BLOCH-SCALAR-THM-001<br/>General scalar curvature"] --> reduced["CM-TB-DISP-LEM-004<br/>Reduced chain curvature"]
    family --> reduced
    reduced --> physical["CM-TB-DISP-THM-001<br/>Physical curvature 2 t a squared"]
    scale["CM-TB-DISP-LEM-006<br/>Reciprocal scale 2 pi / a"] --> physical
```
-/

@[expose] public section

open scoped BigOperators Matrix

namespace ProjectKoios.CondensedMatter.TightBindingChain

/-- The existing chain parameters determine an infinite-lattice finite-support family: on-site energy at zero and negative hopping amplitude at both nearest neighbours.
This is an embedding into the adopted Alpha hopping carrier, not a new chain or state model.

Project Koios declaration ID: `CM-TB-DISP-DEF-001`. -/
noncomputable def latticeHoppings (T : _root_.CondensedMatter.TightBindingChain) :
    (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ :=
  Finsupp.single 0 ((T.E0 : ℂ) • 1) +
    Finsupp.single (fun _ => 1) (-(T.t : ℂ) • 1) +
    Finsupp.single (fun _ => -1) (-(T.t : ℂ) • 1)

/-- The adopted scalar symbol of the chain family is the continuous cosine dispersion in the reduced coordinate.

Project Koios declaration ID: `CM-TB-DISP-LEM-001`. -/
lemma scalarDispersion_latticeHoppings (T : _root_.CondensedMatter.TightBindingChain) (k : ℝ) :
    ProjectKoios.CondensedMatter.Bloch.scalarDispersion (latticeHoppings T) k = ((T.E0 - 2 * T.t * Real.cos (2 * Real.pi * k) : ℝ) : ℂ) := by
  unfold ProjectKoios.CondensedMatter.Bloch.scalarDispersion _root_.CondensedMatter.Bloch.hoppingSymbol latticeHoppings
  simp only [Finsupp.sum_add_index, smul_zero, smul_add, implies_true,
    Finsupp.sum_single_index, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.one_apply_eq, mul_one, _root_.CondensedMatter.Crystal.brillouinPoint_apply, Fin.sum_univ_one]
  simp only [Pi.zero_apply, Int.cast_one, Int.cast_neg, mul_one, mul_neg, Circle.coe_exp]
  simp only [Complex.ofReal_neg, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg]
  push_cast
  ring_nf
  simp

/-- At the existing quantized wavenumbers, the continuous symbol equals the already-proved core Physlib chain eigenvalue.
This does not make every continuous momentum an eigenvalue of a finite chain.

Project Koios declaration ID: `CM-TB-DISP-LEM-002`. -/
lemma scalarDispersion_eq_energyEigenvalue (T : _root_.CondensedMatter.TightBindingChain) (k : T.QuantaWaveNumber) :
    ProjectKoios.CondensedMatter.Bloch.scalarDispersion (latticeHoppings T) ((k : ℝ) * T.a / (2 * Real.pi)) = (T.energyEigenvalue k : ℂ) := by
  rw [scalarDispersion_latticeHoppings, _root_.CondensedMatter.TightBindingChain.energyEigenvalue]
  congr 3
  have hp : 2 * Real.pi ≠ 0 := by positivity
  field_simp

/-- The scalar coefficients of the embedded chain are the on-site coefficient and the two negative nearest-neighbour amplitudes.

Project Koios declaration ID: `CM-TB-DISP-LEM-003`. -/
lemma entry_latticeHoppings (T : _root_.CondensedMatter.TightBindingChain) :
    _root_.CondensedMatter.Bloch.entry (latticeHoppings T) 0 0 = Finsupp.single 0 (T.E0 : ℂ) +
      Finsupp.single (fun _ => 1) (-(T.t : ℂ)) +
      Finsupp.single (fun _ => -1) (-(T.t : ℂ)) := by
  classical
  ext r
  change (latticeHoppings T r) 0 0 = _
  simp [latticeHoppings, Finsupp.single_apply]
  split_ifs <;> simp_all

/-- The reduced-coordinate zone-center curvature of the existing chain parameters is twice the hopping amplitude times the squared two-pi factor.

Project Koios declaration ID: `CM-TB-DISP-LEM-004`. -/
lemma reduced_curvature_zero (T : _root_.CondensedMatter.TightBindingChain) :
    deriv (deriv (fun k => (ProjectKoios.CondensedMatter.Bloch.scalarDispersion (latticeHoppings T) k).re)) 0 =
      2 * T.t * (2 * Real.pi)^2 := by
  rw [ProjectKoios.CondensedMatter.Bloch.re_scalarDispersion_curvature_zero]
  rw [entry_latticeHoppings]
  simp only [Finsupp.sum_add_index, Complex.zero_re, mul_zero, implies_true,
    Complex.add_re, mul_add, Finsupp.sum_single_index, Pi.zero_apply,
    Int.cast_zero, Int.cast_one, Int.cast_neg, one_pow,
    Complex.ofReal_re, Complex.neg_re, one_mul]
  ring

/-- The existing Alpha finite hopping operator acts on the core chain eigenstate coordinates with the continuous-symbol value at the corresponding quantized momentum.
This uses the existing hopping-to-Hamiltonian and Hamiltonian-to-eigenstate proofs, not a second spectral realization.

Project Koios declaration ID: `CM-TB-DISP-LEM-005`. -/
lemma hopping_energyEigenstate_eq_scalarDispersion (T : _root_.CondensedMatter.TightBindingChain) (k : T.QuantaWaveNumber) :
    _root_.CondensedMatter.FiniteBloch.hopping T.hoppingMatrix
      (fun x (_ : Fin 1) => inner ℂ (_root_.CondensedMatter.TightBindingChain.localizedState x) (T.energyEigenstate k)) =
    ProjectKoios.CondensedMatter.Bloch.scalarDispersion (latticeHoppings T) ((k : ℝ) * T.a / (2 * Real.pi)) •
      (fun x (_ : Fin 1) => inner ℂ (_root_.CondensedMatter.TightBindingChain.localizedState x) (T.energyEigenstate k)) := by
  rw [T.hopping_hoppingMatrix, T.hamiltonian_energyEigenstate, scalarDispersion_eq_energyEigenvalue]
  ext x i
  change inner ℂ (_root_.CondensedMatter.TightBindingChain.localizedState x : T.HilbertSpace)
    ((T.energyEigenvalue k : ℝ) • T.energyEigenstate k) =
      (T.energyEigenvalue k : ℂ) * inner ℂ
        (_root_.CondensedMatter.TightBindingChain.localizedState x : T.HilbertSpace) (T.energyEigenstate k)
  rw [← Complex.coe_smul, inner_smul_right]

/-- The explicit reciprocal scale two-pi divided by site spacing recovers the physical-wavenumber cosine formula for the existing chain.

Project Koios declaration ID: `CM-TB-DISP-LEM-006`. -/
lemma physicalScalarDispersion_latticeHoppings (T : _root_.CondensedMatter.TightBindingChain) (k : ℝ) :
    ProjectKoios.CondensedMatter.Bloch.physicalScalarDispersion (latticeHoppings T) (2 * Real.pi / T.a) k =
      ((T.E0 - 2 * T.t * Real.cos (k * T.a) : ℝ) : ℂ) := by
  rw [ProjectKoios.CondensedMatter.Bloch.physicalScalarDispersion, scalarDispersion_latticeHoppings]
  congr 3
  have hp : 2 * Real.pi ≠ 0 := by positivity
  have ha := T.a_pos.ne'
  field_simp

/-- The physical-wavenumber zone-center curvature of the existing tight-binding chain is twice its hopping amplitude times the squared site spacing.
No positivity of the hopping amplitude, effective-mass interpretation or empirical calibration is asserted.

Project Koios declaration ID: `CM-TB-DISP-THM-001`. -/
theorem physical_curvature_zero (T : _root_.CondensedMatter.TightBindingChain) :
    deriv (deriv (fun k => (ProjectKoios.CondensedMatter.Bloch.physicalScalarDispersion (latticeHoppings T) (2 * Real.pi / T.a) k).re)) 0 =
      2 * T.t * T.a^2 := by
  rw [ProjectKoios.CondensedMatter.Bloch.deriv_deriv_re_physicalScalarDispersion, zero_div, ← ProjectKoios.CondensedMatter.Bloch.deriv_deriv_re_scalarDispersion, reduced_curvature_zero]
  have hp : 2 * Real.pi ≠ 0 := by positivity
  have ha := T.a_pos.ne'
  field_simp

end ProjectKoios.CondensedMatter.TightBindingChain
