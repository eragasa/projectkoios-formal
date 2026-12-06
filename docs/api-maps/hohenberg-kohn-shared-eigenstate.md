# Hohenberg–Kohn shared-eigenstate support

This map records a bounded operator/measure-theoretic milestone toward the shared-state step of
Hohenberg and Kohn (1964). The established `DFT-HK-THM-001` statement and proof are unchanged.
The new supporting lemmas do not establish the full continuum HK theorem.

## 1. Exact source and dependency identities

- Source: P. Hohenberg and W. Kohn, *Inhomogeneous Electron Gas*, Physical Review 136(3B),
  B864–B871 (1964), DOI `10.1103/PhysRev.136.B864`.
- Locator: Part I, §1, B865/PDF2, the shared-Schrödinger-state argument immediately before the
  two strict variational inequalities. Neither response kernels nor partial summation are used.
- Candidate scan: SHA-256 `d241218df9578242dd461101f369c4a7d3ed58388567897a53f2e885a1be8a97`;
  current candidate basename `HohenbergKohn1964.pdf`. The historical acquisition observation
  remains under its original basename in `AUD-SRC-030`.
- Source inspection and ownership limits: [`AUD-SRC-034`](../audit/source-literature.md#aud-src-034).
  References-owned canonical reference/authority/evidence identifiers remain unresolved.
- Lean 4.36.0; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`;
  Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. No pin or dependency source changes.

## 2. Layering and adopted APIs

| Owning module | New supporting IDs | Role |
|---|---|---|
| `ProjectKoios/Mathematics/ForMathlib/MeasureTheory/Constructions/Pi.lean` | `MEASURE-SEPARATED-LEM-001`–`003` | source-neutral finite-product measure rigidity |
| `ProjectKoios/QuantumMechanics/Operator/SharedEigenstate.lean` | `QM-SHARED-EIGENSTATE-LEM-001`–`003` | actual partial-map cancellation, a.e. residual, and cancellation under explicit nonvanishing |
| `ProjectKoios/DensityFunctionalTheory/Foundations/SharedEigenstate.lean` | `DFT-HK-SHARED-LEM-001/002` | separated one-body potential shifts and their operator-bound composition |

All eight declarations are supporting `lemma`s. No new state, Hilbert-space, operator,
Hamiltonian, unit, or potential-registry abstraction is introduced.

The first module's path now mirrors its reviewed Mathlib `MeasureTheory/Constructions/Pi.lean`
home; its semantic namespace `ProjectKoios.MeasureTheory`, all three declarations and the a.e.
HK binding are unchanged. [`AUD-SRC-044`](../audit/source-library-provenance.md#aud-src-044)
records the path-only alignment. Earlier source/validation receipts retain their original paths.

The first layer reuses `Measure.pi`, `measurePreserving_piFinSuccAbove`, product swapping,
`Measure.ae_ae_of_ae_prod`, and `Measure.ae_eq_pi`. The operator layer reuses Physlib
`SpaceDHilbertSpace d ν`, maximal `mulOperator`, and `mulOperator_apply_ae`, together with
Mathlib `LinearPMap` and `Lp.coeFn_sub`. The latter is used directly because the inspected
Physlib `coeFn_sub` wrapper states the equality through its underlying a.e.-function values;
the actual `Lp` subtraction representative is the required left side here.

## 3. Separated-coordinate lemma

Let `μ` be a nonzero sigma-finite measure, `N > 0`, and let `μᴺ` denote the finite product.
Assume

\[
 \sum_{i=1}^{N}w(x_i)=C\qquad\text{for }\mu^N\text{-a.e. }X.
\]

Then the new lemma proves

\[
 \exists c\in\mathbb R:\quad w=c\quad\mu\text{-a.e.},\qquad C=Nc.
\]

Proof: split off one coordinate by the measure-preserving finite-product equivalence. Product
swapping and the a.e. section lemma supply a fixed remaining configuration `Y` for which

\[
 w(x)+\sum_{j=1}^{N-1}w(Y_j)=C
\]

holds for a.e. `x`. Thus `w` is a.e. constant. Lifting that equality to all coordinates and
comparing the resulting sum with the assumed identity gives `C = N c`. The argument forms no
integral of `w`, so no integrability hypothesis is silently supplied.

The full product-measure hypothesis is essential to this proof; an identity on a diagonal or
at one chosen configuration is insufficient. The `N = 0` empty sum cannot determine `w`.

## 4. Domain-aware operator cancellation

Let `T` be a supplied complex partial linear map on the adopted Hilbert space, and write

\[
 H_1=T+M(W_1),\qquad H_2=T+M(W_2).
\]

The vector must belong to `T.domain` and to both maximal multiplication domains. These are
exactly the memberships needed to apply the two partial sums. Assume actual vector equalities

\[
 H_1\psi=E_1\psi,\qquad H_2\psi=E_2\psi.
\]

Cancelling the common `T ψ` proves a Hilbert-space equality. The adopted multiplication action
and a.e. representative identities then give

\[
 (W_1-W_2)\psi=(E_1-E_2)\psi\qquad\nu\text{-a.e.}
\]

This residual does not require normalization or nonvanishing. Only after the explicit hypothesis

\[
 \psi(X)\ne0\qquad\nu\text{-a.e.}
\]

is supplied does the next lemma cancel the scalar wavefunction and conclude

\[
 W_1-W_2=E_1-E_2\qquad\nu\text{-a.e.}
\]

The proof subtracts actual operator actions on a common vector. It does not formally subtract
unbounded differential expressions or identify an operator sum with a closure/form sum.

## 5. One-body potential and energy shifts

The caller supplies a quasi-measure-preserving coordinate map from the product configurations
into the adopted `Space d`, with the explicit a.e. action binding

\[
 W_1(\operatorname{coordinates}(X))-W_2(\operatorname{coordinates}(X))
 =\sum_{i=1}^{N}\bigl(v_1(x_i)-v_2(x_i)\bigr).
\]

Pull back the operator conclusion, apply the separated-coordinate lemma to `w = v₁ - v₂`, and
obtain one witness satisfying

\[
 v_1=v_2+c\quad\mu\text{-a.e.},\qquad E_1-E_2=Nc.
\]

Here `d` and `N` are independent parameters. No canonical flattening, spatial dimension,
particle-number normalization, or electronic spin/antisymmetry sector is inferred from their
names. Quasi-measure preservation is the exact a.e.-transfer hypothesis used by this proof;
a coordinate equivalence or other stronger physical identification must be established by the
chosen concrete model.

## 6. Preserved boundary and remaining gates

- `HohenbergKohn.lean`, `Variational.lean`, their historical IDs, and their propositions are
  byte-preserved by this milestone.
- The old shared-ground-state premise is pointwise and model-wide. The new result is an a.e.
  conclusion for two supplied actual operator sums. It is not silently substituted for that premise.
- A concrete many-electron internal Hamiltonian and admissible-potential class still need a checked
  domain/action realization. The currently supplied `T` is not automatically a Coulomb operator.
- Unique continuation or another suitable nonvanishing theorem remains unproved here. Unit norm
  does not imply a.e. nonvanishing.
- Normalized states, physical phase identification, density construction, and the external-energy
  pairing still need a concrete variational binding. No ground-state existence theorem is needed
  merely to state a conditional HK theorem, but its supplied states must satisfy all actual premises.
- A pointwise potential conclusion needs additional regularity and a proved representative bridge.
- No source-only reading note, bibliography identity, numerical evidence, solver, or publication
  status is changed by this formal milestone.

Validation is recorded in [`AUD-VAL-119`](../audit/trusted-base-audit.md#aud-val-119) through
[`AUD-VAL-121`](../audit/trusted-base-audit.md#aud-val-121). It is **affected-target evidence**,
not a new repository-wide build or a physical HK-completion claim.
