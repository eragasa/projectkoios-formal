/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.Foundations.HohenbergKohn
public import ProjectKoios.DensityFunctionalTheory.Foundations.ConstrainedSearch
public import ProjectKoios.DensityFunctionalTheory.KohnSham.FunctionalDecomposition
public import ProjectKoios.DensityFunctionalTheory.KohnSham.OccupiedOrbitals
public import ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumDensity
public import ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity
public import ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisDensity
public import ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity
public import ProjectKoios.DensityFunctionalTheory.KohnSham.LocalDensity
public import ProjectKoios.DensityFunctionalTheory.KohnSham.AtomicOperator
public import ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteOperator
public import ProjectKoios.DensityFunctionalTheory.PAW.FiniteTransformation
public import ProjectKoios.DensityFunctionalTheory.PAW.ProjectorAugmentation

/-!
Narrow root for implemented density-functional, Kohn--Sham, and finite PAW mathematics.

This root re-exports the abstract scalar variational, constrained-search, exact functional remainder,
pointwise and representative-safe `L¹` orbital densities, spinor-to-scalar binding, and finite-basis
density convergence. The source-specific local-density layer adds explicit Hartree/XC expressions,
checked local directional differentiation, an atomic-unit Schwartz-core operator, a selected-closure
quantum system conditional on essential self-adjointness, supplied self-consistency equations, and
exact finite weak Hamiltonian/overlap matrices. It does not identify the local approximation with
the exact XC remainder or prove general KS existence, ground-state filling, or SCF convergence.
Finite PAW transformations and projector augmentation remain separate. No runtime solver, numerical
basis implementation, PAW dataset, or augmentation implementation is exposed.
-/
