/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Physlib.QuantumMechanics.FiniteTarget
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SpectralDecomposition

/-!
# Spatially discrete time evolution of the infinite square well

## i. Overview

Construction now owns the unchanged Hermiticity lemma; the canonical mode/eigen-equation API is
owned by `SpectralDecomposition`. This module explicitly imports that analysis for its mode-phase
results. Separating core dynamics from spectral evolution is deliberately not part of this pass.

The finite Dirichlet Hamiltonian acts on Euclidean amplitudes in the ordered interior-node basis.
Its Hermiticity lets it serve as the self-adjoint Hamiltonian of Physlib's `FiniteTarget`. Time
remains continuous, and the same adopted `ℏ` enters the kinetic matrix and the time generator.
The proof concerns the exact finite-dimensional model, not time-stepping or convergence to a
continuum solution.

The finite-matrix owner is local; prospective reusable placement is PhyslibAlpha,
`QuantumMechanics/InfiniteSquareWell/FiniteDifference/TimeEvolution.lean`, namespace
`QuantumMechanics.InfiniteSquareWell`. No upstream transfer or continuum adoption is performed.

## ii. Key results

- `finiteTarget`: the well Hamiltonian transported to the finite Hilbert space.
- `evolutionMatrix`: Physlib's evolution written in the original grid coordinates.
- `evolutionMatrix_mulVec`: the matrix represents the actual Physlib evolution on that target.
- `evolutionMatrix_zero`: the identity initial condition in grid coordinates.
- `timeEvolution_hasDerivAt`: the exact spatially discrete time-dependent Schrödinger equation.
- `evolutionMatrix_mulVec_mode` and `evolutionMatrix_mulVec_modeSum`: exact phases on individual
  finite TISE modes and their supplied superpositions.

## iii. Table of contents

- A. Self-adjoint finite Hamiltonian
- B. Proof schematic
- C. Phase on a finite energy mode

## iv. References

- Pinned Physlib `QuantumMechanics/FiniteTarget.lean`, `unitaryTimeEvolution` and
  `unitaryTimeEvolution_generator`.
- Pinned Mathlib `Matrix.toEuclideanCLM`, the star algebra equivalence for the standard basis.
- `FM-ISW-DEF-006` for the exact finite Dirichlet Hamiltonian.
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid

open ProjectKoios.QuantumMechanics.Piab1d

variable {well : _root_.QuantumMechanics.InfiniteSquareWell 1} (grid : DirichletGrid well)

/-! ## A. Self-adjoint finite Hamiltonian -/

/-- The Physlib finite target with the actual Dirichlet Hamiltonian, not a second generator.

Project Koios declaration ID: `FM-ISW-EVOLUTION-DEF-001`. The state space is Euclidean space on the ordered
interior nodes, with its standard complex Hilbert-space inner product. -/
noncomputable def finiteTarget :
    _root_.QuantumMechanics.FiniteTarget (EuclideanSpace ℂ (Fin grid.interiorCount))
      grid.interiorCount where
  hdim := finrank_euclideanSpace_fin
  Ham := (Matrix.toEuclideanCLM (n := Fin grid.interiorCount) (𝕜 := ℂ)) grid.hamiltonianMatrix
  Ham_selfAdjoint := grid.hamiltonianMatrix_isHermitian.isSelfAdjoint.map
    (Matrix.toEuclideanCLM (n := Fin grid.interiorCount) (𝕜 := ℂ))

/-!
## B. Proof schematic

```mermaid
flowchart LR
    stencil["Existing Hermitian Dirichlet matrix"]
    target["Use the same matrix as the self-adjoint FiniteTarget Hamiltonian"]
    evolution["Physlib supplies the unitary one-parameter group"]
    coordinates["Transport evolution back to the same grid coordinates"]
    derivative["Evaluate the group derivative on the initial state"]
    stencil --> target --> evolution --> coordinates
    evolution --> derivative
```
-/

/-- Exact evolution in the interior-node basis, for time in seconds in the SI convention.

Project Koios declaration ID: `FM-ISW-EVOLUTION-DEF-002`. This uses Physlib's unitary group and does not
introduce a time mesh or a second implementation of time evolution. -/
noncomputable def evolutionMatrix (t : ℝ) : Matrix (Fin grid.interiorCount) (Fin grid.interiorCount) ℂ :=
  (Matrix.toEuclideanCLM (n := Fin grid.interiorCount) (𝕜 := ℂ)).symm
    (grid.finiteTarget.timeEvolution t)

/-- Multiplying the evolution matrix gives exactly Physlib's evolved finite state.

Project Koios declaration ID: `FM-ISW-EVOLUTION-THM-001`. The `WithLp` maps only change the carrier used for
these same ordered amplitudes. -/
theorem evolutionMatrix_mulVec (t : ℝ) (u : Fin grid.interiorCount → ℂ) :
    (grid.evolutionMatrix t).mulVec u =
      WithLp.ofLp (grid.finiteTarget.timeEvolution t (WithLp.toLp 2 u)) := by
  simpa only [evolutionMatrix, StarAlgEquiv.apply_symm_apply] using
    (Matrix.ofLp_toEuclideanCLM (grid.evolutionMatrix t) (WithLp.toLp 2 u)).symm

/-- The evolution in the standard interior-node coordinates is unitary.

Project Koios declaration ID: `FM-ISW-EVOLUTION-LEM-002`. Unitarity is inherited from the actual Physlib target. -/
lemma evolutionMatrix_mem_unitary (t : ℝ) :
    grid.evolutionMatrix t ∈ Matrix.unitaryGroup (Fin grid.interiorCount) ℂ :=
  Unitary.map_mem (Matrix.toEuclideanCLM (n := Fin grid.interiorCount) (𝕜 := ℂ)).symm
    (grid.finiteTarget.unitaryTimeEvolution.mem_unitary t)

/-- At time zero, the evolution matrix leaves every initial grid state unchanged.

Project Koios declaration ID: `FM-ISW-EVOLUTION-LEM-003`. -/
lemma evolutionMatrix_zero : grid.evolutionMatrix 0 = 1 := by
  rw [evolutionMatrix, grid.finiteTarget.timeEvolution_eq_exp]
  simp

/-- The evolved finite state has derivative `(-i/ℏ) H_h` applied to that same state.

Project Koios declaration ID: `FM-ISW-EVOLUTION-THM-002`. This is the spatially discrete TDSE for every real
`t` and every initial state in the finite Hilbert space, with no time-discretization error claim. -/
theorem timeEvolution_hasDerivAt (u : EuclideanSpace ℂ (Fin grid.interiorCount)) (t : ℝ) :
    HasDerivAt (fun s => grid.finiteTarget.timeEvolution s u)
      ((-Complex.I / (Constants.ℏ : ℂ)) •
        grid.finiteTarget.Ham (grid.finiteTarget.timeEvolution t u)) t := by
  let U := grid.finiteTarget.unitaryTimeEvolution
  have hc : Commute grid.finiteTarget.Ham (U t) := by
    change Commute grid.finiteTarget.Ham (grid.finiteTarget.timeEvolution t)
    rw [grid.finiteTarget.timeEvolution_eq_exp]
    exact ((Commute.refl _).smul_right _).exp_right
  have hgen : U.generator = ((Constants.ℏ : ℂ)⁻¹) • grid.finiteTarget.Ham :=
    grid.finiteTarget.unitaryTimeEvolution_generator
  have hact : (U t * (-(Complex.I • U.generator))) u =
      (-Complex.I / (Constants.ℏ : ℂ)) • grid.finiteTarget.Ham (U t u) := by
    rw [hgen, smul_smul, ← neg_smul, ← neg_mul, ← div_eq_mul_inv, mul_smul_comm, hc.eq.symm]
    rfl
  let eval :=
    (ContinuousLinearMap.apply ℂ (EuclideanSpace ℂ (Fin grid.interiorCount)) u).restrictScalars ℝ
  have h := eval.hasFDerivAt.comp_hasDerivAt t (U.hasDerivAt t)
  change HasDerivAt (fun s => grid.finiteTarget.timeEvolution s u)
    ((U t * (-(Complex.I • U.generator))) u) t at h
  rwa [hact] at h

/-!
## C. Phase on a finite energy mode

```mermaid
flowchart LR
    mode["Exact Dirichlet matrix eigen-equation"]
    eigen["Same mode for the scaled Physlib generator"]
    powers["Each generator power multiplies the mode by the scalar power"]
    phase["The exponential series gives the physical time phase"]
    mode --> eigen --> powers --> phase
```
-/

private lemma exp_apply_of_eigen_equation {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] [CompleteSpace E] (A : E →L[ℂ] E) (v : E) (e : ℂ)
    (h : A v = e • v) : (NormedSpace.exp A) v = Complex.exp e • v := by
  have hpow (n : ℕ) : (A ^ n) v = e ^ n • v := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', pow_succ', mul_apply_eq_comp, ih, map_smul, h, smul_smul]
      rw [mul_comm e]
  let eval := ContinuousLinearMap.apply ℂ E v
  have hA := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) A).map eval eval.continuous
  have hA' : HasSum (fun n : ℕ => ((↑n.factorial : ℂ)⁻¹ * e ^ n) • v)
      ((NormedSpace.exp A) v) := by
    simpa only [Function.comp_def, eval, ContinuousLinearMap.apply_apply,
      smul_apply, hpow, smul_smul] using hA
  rw [Complex.exp_eq_exp_ℂ]
  apply hA'.unique
  simpa only [smul_eq_mul] using (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) e).smul_const v

/-- Each finite Dirichlet TISE mode evolves by its scalar phase in the same nodal coordinates.

Project Koios declaration ID: `FM-ISW-EVOLUTION-THM-003`.

The mode and energy are those of the existing Dirichlet matrix. The theorem does not assert
completeness of the modes or bound error in numerical phase evaluation. -/
theorem evolutionMatrix_mulVec_mode (t : ℝ) (k : Fin grid.interiorCount) :
    (grid.evolutionMatrix t).mulVec (grid.mode k) =
      Complex.exp (-Complex.I * (grid.modeEnergy k : ℂ) * (t : ℂ) / (Constants.ℏ : ℂ)) •
        grid.mode k := by
  rw [grid.evolutionMatrix_mulVec, grid.finiteTarget.timeEvolution_eq_exp]
  let α := -(t : ℂ) * Complex.I / (Constants.ℏ : ℂ)
  have hHam : grid.finiteTarget.Ham (WithLp.toLp 2 (grid.mode k)) =
      (grid.modeEnergy k : ℂ) • WithLp.toLp 2 (grid.mode k) := by
    change (Matrix.toEuclideanCLM (𝕜 := ℂ) (n := Fin grid.interiorCount) grid.hamiltonianMatrix)
      (WithLp.toLp 2 (grid.mode k)) = _
    rw [Matrix.toEuclideanCLM_toLp, grid.hamiltonianMatrix_mulVec_mode, WithLp.toLp_smul]
  have hgen : (α • grid.finiteTarget.Ham) (WithLp.toLp 2 (grid.mode k)) =
      (α * (grid.modeEnergy k : ℂ)) • WithLp.toLp 2 (grid.mode k) := by
    rw [smul_apply, hHam, smul_smul]
  rw [exp_apply_of_eigen_equation _ _ _ hgen, WithLp.ofLp_smul, WithLp.ofLp_toLp]
  congr 2
  dsimp [α]
  ring

/-- A supplied superposition of finite modes evolves by phasing each coefficient separately.

Project Koios declaration ID: `FM-ISW-EVOLUTION-THM-004`.

The coefficients refer to the declared modes, which need not be unit-normalized for this
identity. The theorem does not identify coefficients of an arbitrary input state. -/
theorem evolutionMatrix_mulVec_modeSum (t : ℝ) (c : Fin grid.interiorCount → ℂ) :
    (grid.evolutionMatrix t).mulVec (∑ k, c k • grid.mode k) =
      ∑ k, (c k * Complex.exp (-Complex.I * (grid.modeEnergy k : ℂ) * (t : ℂ) /
        (Constants.ℏ : ℂ))) • grid.mode k := by
  rw [Matrix.mulVec_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Matrix.mulVec_smul, grid.evolutionMatrix_mulVec_mode, smul_smul]

end ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid
