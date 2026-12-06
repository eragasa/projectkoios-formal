# Hohenberg–Kohn 1964: original proof-method implementation

The operator-selected paper folder is
`ProjectKoios/DensityFunctionalTheory/HohenbergKohn1964/`. It imports the reusable foundations;
it neither moves their declarations nor changes their established IDs or propositions.

## 1. Source and exact boundary

- Hohenberg and Kohn, *Inhomogeneous Electron Gas*, Physical Review 136(3B), B864–B871 (1964),
  DOI `10.1103/PhysRev.136.B864`.
- Part I §1, B865/PDF2: the shared-state assertion immediately before the two strict variational
  inequalities and equations (5)–(8).
- Part I §2, B865/PDF2: the associated-ground-state functional, fixed-number variation and trial
  state comparison, equations (9)–(13), with the representability limitation in footnote 12.
- Candidate scan: 838879 bytes, SHA-256
  `d241218df9578242dd461101f369c4a7d3ed58388567897a53f2e885a1be8a97`.
- Source-owner identity and inspection limits: [`AUD-SRC-035`](../audit/source-literature.md#aud-src-035).
  Canonical reference, authority and evidence bindings remain unresolved. These links are
  provisional `adapts` relations, not completed governed publication crosswalks.

The mathematical source account and private transcript guided this development; neither their
existence nor compilation establishes source fidelity by itself. The source PDF remains the
reading authority. The operator-requested private reading copies are ignored local snapshots,
not tracked publication assets or a new References catalog. No PDF, source-image or full-transcript
asset is included in the paper modules or dossiers.

## 2. Declaration ownership

| Module | Declarations | Source-method role |
|---|---|---|
| `DensityPotential.lean` | `DFT-HK1964-LEM-001`, `THM-001` | equal-density state determination; potential uniqueness a.e. by the original reductio with actual operator bindings |
| `DensityFunctional.lean` | `DFT-HK1964-DEF-001`–`006`, `LEM-002`–`009`, `THM-002` | nondegenerate v-representable domain, associated state, original internal functional, state-energy substitution and density minimum |

There are six definitions, nine supporting lemmas, and two principal theorems. No new state,
Hilbert-space, unbounded-operator, unit or general variational-model carrier is introduced.
No namespace initializer or Lake/dependency configuration changes are required.

## 3. First theorem: retain the reductio

The proof of `potentialShift_of_same_density` assumes that no a.e. one-body constant shift exists.
If the two supplied states were equal, their representative map would give the same vector.
The existing [shared-state bridge](hohenberg-kohn-shared-eigenstate.md) subtracts its actual
partial-sum eigenvalue equations, cancels only under explicit a.e. nonvanishing, transports
along the supplied coordinates and applies separated-coordinate rigidity. That would give the
excluded shift, so the states must differ.

The existing `density_ne_of_strictGroundStates` then supplies the contradiction from their equal
density: apply each strict variational inequality to the other state and cancel the external
terms. This is the algebra of the two inequalities and their sum, not an assumed potential-
uniqueness predicate. In particular, the new principal theorem does **not** take the older
`SharedGroundStateDeterminesPotentialModuloConstant` condition as an input.

Its eigenvalues are explicitly the supplied model's total energies. The common partial operator
is arbitrary data; it has not been identified with a Coulomb kinetic-plus-interaction operator.
The coordinate count and adopted configuration dimension are independent parameters. The source's
potential conclusion is encoded a.e., not silently promoted to pointwise equality.

## 4. Second theorem: retain the original functional domain

`IsNondegenerateVRepresentable model density` means that some potential has a strict ground state
with that density. The corresponding subtype is the domain of `universalFunctional`.
It is not the subtype of densities represented by arbitrary states, and it can be empty.

A density's witness supplies an associated state. `state_eq_of_same_density` proves that every
other representing strict ground state is that same state. Thus

\[
 F(n)=I(\Psi[n]),\qquad E_v(n)=A(v,n)+F(n)
\]

are well-defined relative to the supplied model, with no target-potential argument in `F`.
The chosen representative is noncomputable; classical selection does not establish existence
for an arbitrary density or potential.

For any admissible trial density, `densityEnergy_eq_totalEnergy` identifies its energy with the
energy of its associated state in the **target**, not necessarily representing, potential.
The ordinary state variational inequality now gives the lower bound. Equality at the correct
density identifies the minimum value; strictness for a different density proves the equality
characterization. `density_variational_principle` packages the minimum as Mathlib `IsMinOn` on
the subtype. The supporting equality and strict-comparison results retain `LEM` presentation.

No `sInf` or constrained-search module enters this construction. The older Levy–Lieb modules
remain separate. The strict comparison explicitly requires a different density; a different
potential alone can merely change the energy reference without changing the state.

## 5. Assumption delta: source statements versus remaining realization

| Item | Source / checked implementation | Remaining physical obligation |
|---|---|---|
| Electronic setting | source: large box, Coulomb repulsion, atomic units, nondegenerate ground state | choose positive particle sector, spin/antisymmetry and boundary realization; do not overwrite upstream constants |
| State comparison | checked strict-minimum algebra on the existing abstract state carrier | normalized physical-ray semantics and a checked Rayleigh–Ritz/energy-form binding; strictness is not valid against phase copies of raw vectors |
| Energy and density | supplied finite real internal/external data and density map | actual many-electron density, particle-number integral and external-energy pairing; both cross-energy evaluations must be justified |
| Shared state | checked cancellation for actual adopted partial sums | concrete internal operator, domains, potential class, geometry and sufficient nonvanishing; no inference from normalization |
| Potential equality | checked a.e. one-body shift for the supplied pair | regular-representative theorem if a pointwise result is desired; not the old model-wide pointwise premise |
| Functional domain | checked associated-state functional on nondegenerate v-representable densities | no arbitrary positive-density representability or independent ground-state existence theorem |

The analytic obligations in the last column are formalization requirements, not additional results
proved in the paper. The implementation keeps them visible rather than replacing HK's proof
method or presenting them as discharged.

## 6. Adopted APIs and proof companions

- Existing `VariationalDensityModel`, `IsGroundState`, `IsStrictGroundState`, and the strict
  density-separation theorem own the variational algebra.
- The previous bridge owns `LinearPMap` sums, Physlib maximal multiplication and a.e. action;
  Mathlib owns finite product measures and a.e. sections. No adopted carrier is duplicated.
- Mathlib `IsMinOn` / `isMinOn_univ_iff` in `Mathlib/Order/Filter/Extr.lean` packages the minimum;
  ordinary subtype and existential-choice APIs construct the source density domain.
- Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and
  Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` are unchanged.

Complete, source-matched `amsthm` companions:

- [Potential uniqueness](../../proofs/DensityFunctionalTheory/HohenbergKohn1964/DFT-HK1964-THM-001-density-potential-uniqueness.tex).
- [Density variational principle](../../proofs/DensityFunctionalTheory/HohenbergKohn1964/DFT-HK1964-THM-002-density-variational-principle.tex).

Their shared `.bib` is an explicitly non-authoritative display projection, not accepted reference
identity. The existing DFT eight-dossier compendium remains its bounded older selection; both new
standalone companions are registered in the whole-repository dossier manifest.

## 7. Validation

[`AUD-VAL-122`](../audit/trusted-base-audit.md#aud-val-122) through
[`AUD-VAL-124`](../audit/trusted-base-audit.md#aud-val-124) distinguish affected-target compilation,
admission/pin/axiom coverage, contract checks, source/diagram/dossier review and prior-work
preservation. They are not a new repository-wide build, publication snapshot, independent expert
acceptance, canonical reference promotion or scientific-validation claim.
