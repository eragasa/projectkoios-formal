# Documentation

These files record policy, provenance, status, and plans. They do not establish theorem or evidence status by themselves.

## Authoritative ledgers

Five ledgers control status and provenance.

- `theorem-manifest.md`: declarations and proof status.
- `audit/source-audit.md`: stable source-record inventory; detailed identities and byte hashes are
  split across the linked `audit/source-*.md` records.
- `publication-crosswalk.md`: source claims and formalization mapping.
- `audit/trusted-base-audit.md`: audit requirements and current recorded checks;
  `audit/validation-history.md` preserves older tranche evidence.
- `audit/dependency-audit.md`: Lean, Mathlib, and Physlib evaluation.

The audit directory is indexed at [`audit/index.md`](audit/index.md).

## Scientific architecture

The [scientific layer cake](architecture/scientific-layers.md) separates mathematics, continuum and finite physical models, exact representations, numerical analysis, finite-precision semantics and application/evidence bindings. The [current operator-reduction slice](architecture/scientific-layers.md#current-operator-reduction-slice) drives this work; DFT is future/deferred. The [deferred Kohn–Sham map](architecture/scientific-layers.md#kohnsham-worked-example) distinguishes the reusable theory family from the 1965 source and later extensions. The repository-wide [Papers directory](../ProjectKoios/Papers/README.md) is the common work-specific argument layer for all authors, with fidelity/adaptations and original contributions retained as provenance; no declarations are migrated or renamed, and the [architecture index](architecture/index.md) separately describes implementation-language roles.

## Policy

Policy files define evidence and workflow boundaries.

- `authority-boundaries.md`: proof, certificate, numerical, and runtime authority.
- `formal-vs-numerical-evidence.md`: permitted bridges and prohibited status transfers.
- `certificates.md`: certificate classes and lifecycle.
- `BandGauge/publication-evidence-contract.md`: publication-package acceptance requirements.
- `reference-crosswalk-policy.md`: literature identity and relation policy.
- `conventions.md`: required theorem-family conventions.
- `lean-code-standards.md`: Lean module and declaration documentation standards.
- [Lean source placement](policy/lean/index.md): what `ForMathlib` means and how to choose a semantic home.
- `agent-workflow.md`: bounded development and promotion procedure.

## Derived audit views

Derived audit views inspect existing formal state without changing theorem or evidence status.

- `audit/declaration-dependency-graph.md`: optional non-building graph generation from an already validated compiled audit environment.
- `api-maps/quantum-mechanics-operators.md`: declaration-level overlap and gap map for Project Koios test-space operators and the adopted Physlib operator stack.
- `api-maps/continuum-schrodinger.md`: adopted `SpaceDQuantumSystem` carrier, Sobolev and multiplication APIs, Schwartz-core and singular hydrogenic Hamiltonian bridges, and self-adjointness gates.
- [`api-maps/harmonic-oscillator.md`](api-maps/harmonic-oscillator.md): pinned oscillator reuse map, domain/carrier distinctions, checked Alpha ladder/vacuum API probes, legacy Hermite duplication candidate, and private sequence-API limitations.
- [`api-maps/garrigue-2018-scalar-ucp.md`](api-maps/garrigue-2018-scalar-ucp.md): selected scalar three-dimensional Coulomb UCP target, corrected-source locators, pinned APIs, global H²/Laplacian and ordinary weak-local localization support, guarded potential products, explicit Mathlib/Physlib promotion destinations, and remaining local-equivalence/fractional/Carleman/physical-domain obligations; no UCP theorem or external PF dependency.

The source-facing [`Analysis/UniqueContinuation/Garrigue.lean`](../ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean)
now owns the proved corrected-source Step 2 opening equivalence: finite inverse-power-weighted
L² integrals exactly characterize an integral-mass infinite-order zero. It also owns proved
first-order preparation: quantitative cutoffs, unit-ball potential-form closure to actual H¹ and
weighted-difference convergence. The explicit local-first-weak-derivative cutoff bridge now
constructs actual global Bessel-H¹ states. Complex potential pairing on global H¹ now has actual
integrability, a weighted Cauchy–Schwarz bound and fixed-first-slot convergence. Proved Bessel-norm
smooth density, actual weak products and continuous residuals now justify the η²ψ cutoff test
in the explicit first-order complex weak formulation, with genuine term integrability and its
weak gradient formula. The original function needs no global L²/H¹ or H² assumption. Generic
support lives in reusable staging with real consumers; the source assembly stays in Garrigue.
Actual H¹ Green, the ordinary half square-Laplacian correction and exact real weak energy now
yield Garrigue's local gradient-energy estimate with a radius-independent constant, including
r = 1/2 and an explicit actual B1 mass guard. Choosing original decay order k+2 now proves
the first-derivative infinite-order mass-decay conclusion of Lemma 2.2(i) for the explicit
first-order weak formulation. Alternate equation-encoding compatibility, full printed
Proposition 2.1 dimensions/encodings, Carleman and UCP remain separate. A critical Sobolev prerequisite for n > 2 now
extends native smooth GNS to actual cutoff H¹ inputs, with genuine Lq/power integrability and
the nonnegative cutoff kinetic correction. It does not give the uncut function a global H¹
premise or zero boundary trace, and does not finish Proposition 2.1. Exact status is in the
manifest, owning docstrings and
[supplementary map, section 21](api-maps/garrigue-2018-scalar-ucp.md#21-critical-sobolev-on-actual-local-cutoffs).
Uniform actual cutoff kinetic control and the critical a.e. zero-set doubled-ball mass bound
are now proved, with exact signed-correction cancellation and actual finite-set Hölder guards:
[supplementary map, section 22](api-maps/garrigue-2018-scalar-ucp.md#22-cutoff-kinetic-control-and-ae-zero-set-holder).
Native Haar normalization, selection of one fixed density point, and arbitrarily small mass
doubling at a supplied origin density point are now proved:
[supplementary map, section 23](api-maps/garrigue-2018-scalar-ucp.md#23-volume-normalization-fixed-density-point-and-origin-contraction).
The selected scalar n > 2 positive-measure implication is now proved under the explicit
first-order complex weak equation, with real locally L¹ V and actual ordinary derivative
representatives: one density point precedes every order and radius. The critical q is constructed;
a larger original-coordinate form window and proved compact-test restriction avoid a PDE
translation layer. Actual norm-valued centered mass monotonicity and finite dyadic iteration
supply all real nonnegative orders, retaining actual terminal mass and the r=1 endpoint:
[supplementary map, section 24](api-maps/garrigue-2018-scalar-ucp.md#24-centered-norm-mass-finite-iteration-and-the-selected-scalar-reduction).
The generic mass core supports native spin Hilbert codomains; scalar energy is not a coupled
Pauli/SOC theorem or matrix-potential uniqueness. The full printed proposition's lower dimensions/
alternate weak encodings, Carleman, propagation/UCP/nonvanishing and physical HK remain open.
The selected corrected-v7 Lemma 2.2(ii) derivative-mass implication is now proved in the
ordinary weak-H² interface at an arbitrary fixed center, with `closedBall x₀ 1 ⊆ Ω`:
[supplementary map, section 25](api-maps/garrigue-2018-scalar-ucp.md#25-actual-weak-local-h2-derivative-mass-transfer).
Three native constructions and 31 supporting lemmas prove actual same-state H² localization,
one simultaneous original/Laplacian approximation, signed squared-form closure, Green/Young
interpolation and strictly positive absorption. Both derivative masses cover all real k≥0
and 0<r≤1 without original global regularity, outside measurability or pointwise vanishing.
The gradient route does not assume the unproved unbounded form-order bridge; Laplacian
localization proves coefficient eight rather than certifying the p. 6 printed four. The exact
scalar diagnostic is not a PDE/source-lemma counterexample. Five complete proof companions,
source/library fit and separate bounded evidence are `AUD-SRC-054` and `AUD-VAL-173`–`175`.
This dimension-free supporting step does not broaden the earlier n>2 theorem or establish
coupled Pauli/SOC continuation, Carleman/UCP, physical electronic HK or scientific validation.
Historical HK1964, independent strict-state equality and both reusable HK interfaces are unchanged.

Generic integral and finite-product helpers now use their reviewed Mathlib-shaped source paths;
see [module layout](module-layout.md#mathematics-and-promotion-staging) and
[`AUD-SRC-044`](audit/source-library-provenance.md#aud-src-044). This path-only alignment changes
no declarations, theorem status or mathematical proof.

## Architecture and planning

Planning files organize work without changing formal status.

- [`proposed_proofs/`](proposed_proofs/README.md): candidate mathematical statements, relative usefulness priorities and selection gates; not another execution queue or proof-status ledger.
- `effort-portfolio.md`: active, ready, blocked, deferred, and completed work.
- `module-layout.md`: semantic ownership and import direction.
- `definition-and-lemma-inventory.md`: implemented and candidate mathematics.
- `roadmap.md`: dependency-ordered future work.
- `architecture/index.md`: co-located Lean, Rust, Mojo, and Python verification-sidecar architecture, language authority, and current implementation status.
- `architecture/repo-layout.md`: target source, fixture, manifest, dependency-direction, and cross-language completion layout.
- `ecosystem-architecture.md`: repository boundaries.
- `BandGauge/ksdft2effmass/mathematical-representation-class-architecture-plan.md`: verification-side recommendation for owner-controlled computational representation classes and certificate boundaries.
- `BandGauge/ksdft2effmass/authenticated-external-matrix-frame-binding-contract.md`: candidate fail-closed contract for binding immutable external matrices, frames, bases, meshes, and conventions to exact theorem-application profiles without treating runtime arrays as formal evidence.
- [`../specification/certificates/exact-direct-matrix/`](../specification/certificates/exact-direct-matrix/index.md): source-neutral Formal-owned v1 and v2 exact direct-matrix certificate schemas.
- `BandGauge/ksdft2effmass/exact-synthetic-direct-matrix-pilot-plan.md`: KSD-facing motivation, ownership crosswalk, implementation gates, and nonclaims; it does not own schema bytes.
- `BandGauge/ksdft2effmass/finite-fourier-least-squares-crosswalk.md`: immutable-source motivation and applicability boundary for exact finite-abelian truncation optimality.
- `BandGauge/ksdft2effmass/finite-periodic-lattice-matrix-least-squares-crosswalk.md`: explicit periodic 1-D/2-D/3-D and arbitrary-rank lattice least-squares and onsite/nononsite power-partition layers, immutable source locators, and remaining owner-specific bindings.
- `BandGauge/ksdft2effmass/finite-rank-analytic-parent-crosswalk.md`: provisional exact-mathematics crosswalk for the Periodic2D/3D rank-N parent formulas, with dirty-source limitations and runtime nonclaims.
- `BandGauge/ksdft2effmass/exact-gauge-construction-crosswalk.md`: provisional exact-mathematics crosswalk for the Periodic2D/3D rank-N construction `F'=F₀G`, `H'=GᴴDG`, and known inverse `Gᴴ`.
- `BandGauge/ksdft2effmass/conjugate-linear-coordinate-algebra-crosswalk.md`: provisional Chapter 9 crosswalk for conjugate-linear basis change, algebraic metric compatibility, and composition, with the untracked dirty-source limitation explicit.
- `BandGauge/ksdft2effmass/lattice-shell-radius-crosswalk.md`: source-neutral bridge from exact square, triangular, simple-cubic, and normalized FCC squared indices to subadditive integer-lattice radii, with the finite-character quotient seam left explicit.
- `tasks/ksdft2effmass/inventory.md`: calculation-to-formal-support assessment.
- `witness-catalog.md`: candidate exact examples.
- `BandGauge/Geometry/witness-separation-statement-selection.md`: `BG-PLAN-001` decision record.
- `BandGauge/higher-rank-composite-band-formalization-plan.md`: higher-rank D1 plan.
- `BandGauge/Papers/`: series and per-paper plans.
- `BandGauge/Papers/Ragasa2026A/diagnostic-mathematical-specification.md`: proposed mathematical semantics for the Paper A diagnostic registry.
- `BandGauge/Papers/Ragasa2026A/diagnostic-python-interface-recommendation.md`: owner-side diagnostic naming and immutable-record recommendation.
- `papers/`: Formal-owned, publication-quality proof companions and their publication boundaries.
- `SolidState/TightBinding/vogl-sp3s-star-formalization.md`: Vogl exact-algebra scope.

## Structural migrations and tasks

- `migrations/fourier-domain-hierarchy.md`: complete stable-ID crosswalk from the former flat Fourier namespace to the `FiniteAbelian`, `Gauge`, `Support`, `Torus`, and `Residual` families.
- `tasks/lean-docstrings-update/`: module-by-module checklist for migration to the Lean documentation standard.

## User guide

- `user-guide/index.md`: local environment guidance.
- `user-guide/installation/index.md`: audit-first Lean, Rust, Mojo, Python, platform, and Gate 0 installation qualification.

## Related indexes

These indexes point to explanatory material.

- `../proofs/README.md`: proof-dossier policy.
- `papers/README.md`: Formal-owned proof-companion policy and index.
- `../papers/README.md`: legacy synthesis-manuscript policy.
- Module README files: local scope and exclusions.

## Status terms

Status terms have fixed meanings.

- **metadata:** traceability only.
- **planned:** no declaration exists.
- **implemented:** a declaration exists.
- **proved:** Lean accepts the declaration without admissions and the audit record exists.
- **blocked:** a required source, convention, dependency, or authority decision is unresolved.

Only `theorem-manifest.md` assigns formal status.
