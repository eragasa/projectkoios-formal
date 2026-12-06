# Formalization conventions

Every theorem family must state the conventions relevant to its claim. Module and declaration
presentation follows the [Lean code standards](lean-code-standards.md).

## Required record

Record every convention that affects a proposition.

| Topic | Record explicitly | Never infer |
|---|---|---|
| Scalars | field and order assumptions | real-to-complex generalization |
| Dimension | spatial dimension, rank, finiteness | arbitrary rank or dimension |
| Momentum | mesh, interval, torus, endpoints, measure | endpoint identification |
| Weights | normalized counting, geometric, moment, or certified optimized rule | post-hoc evaluation weights |
| Fourier | sign, normalization, group, inversion, finite/continuum domain | interchange of conventions |
| Special functions | exact library function, order, phase sign, coordinate scaling, and measure normalization | equality of differently normalized integral formulas |
| Operators | spaces, basis/frame, adjoint, norm | matrix/operator identity without a map |
| Evolution | Hamiltonian units, `ℏ` normalization, exponential sign, and time parameter | `exp(±itH)` convention from an unqualified one-parameter group |
| Support | indices, metric, shells, closure, finite/decaying semantics | physical range from coordinate cutoff |
| Gauge | group family, represented finite dimension, action side, inner-product or metric convention, and global/pointwise dependence | group family from metric, represented dimension from spatial dimension, or a larger alignment family |
| Spectrum | multiplicity, ordering, gaps, retained subspace | canonical eigenvectors at degeneracy |
| Parameters | domains, positivity, compactness, units | bounded conclusions from unbounded formulas |
| Evidence | equality, bound, tolerance, or external obligation | approximate-to-exact promotion |

## Declaration IDs

IDs classify declarations without changing status.

- `DEF`: definition, abbreviation, structure, or construction.
- `LEM`: supporting identity or intermediate result.
- `THM`: principal theorem.
- Existing IDs are append-only; a changed proposition receives a new ID.
- The hierarchical Fourier migration retains historical `BG-FOURIER-DEF-*` and
  `BG-FOURIER-THM-*` IDs. New declarations use family-scoped streams:
  `BG-FOURIER-FINITE-*`, `BG-FOURIER-GAUGE-*`, `BG-FOURIER-SUPPORT-*`,
  `BG-FOURIER-TORUS-*`, or `BG-FOURIER-RESIDUAL-*`.

## Adopted-library namespace mirroring

Project Koios extensions of adopted Physlib, PhyslibAlpha, and QuantumInfo concepts mirror the
upstream semantic declaration namespace beneath the `ProjectKoios` root.

- `_root_.QuantumMechanics.SpaceDQuantumSystem` extensions use
  `ProjectKoios.QuantumMechanics.SpaceDQuantumSystem`.
- `_root_.QuantumMechanics.HydrogenAtom` extensions use
  `ProjectKoios.QuantumMechanics.HydrogenAtom`.
- A genuinely generic extension of `_root_.LinearPMap` uses the corresponding
  `ProjectKoios.LinearPMap` namespace.
- Package and maturity labels such as `Physlib` and `PhyslibAlpha` are not inserted into declaration
  namespaces when the adopted declaration itself uses a semantic namespace such as
  `QuantumMechanics`.

Mirroring is intentional preparation for promotion to the appropriate upstream semantic space,
not merely a visual resemblance. New reusable extensions must identify their intended library,
source-file home and declaration namespace in the module overview. Keep declaration namespaces
semantic: `Physlib` and `PhyslibAlpha` are repository/library destinations, not extra namespace
components beneath `ProjectKoios`.

| Local semantic space | Intended promotion home | Boundary |
|---|---|---|
| `ProjectKoios/Mathematics/ForMathlib/` | Mathlib; an interim Physlib `Mathematics/ForMathlib` placement may support physics consumers | generic mathematics; local dependencies stay in this staging space, and at least one real consumer must live outside it |
| Matching subject paths such as `ProjectKoios/QuantumMechanics/HilbertSpaces/SpaceD/` | corresponding Physlib file, preferably an existing one | reuse adopted carriers; avoid thin duplicate modules or competing state/operator systems |
| A matching physics subject path with an explicit PhyslibAlpha target | corresponding `PhyslibAlpha` subject/file | Alpha is a stated review/maintenance tier, not a new mathematical namespace; record the exact destination rather than silently treating Alpha and core as interchangeable |
| Paper-specific leaves and Koios evidence/audit metadata | Project Koios only | do not export application assumptions, stable-ID governance or publication authority as generic upstream mathematics |

For new generic staging files and explicitly authorized path alignments, mirror the **intended
Mathlib subject/file path** below `ProjectKoios/Mathematics/ForMathlib/`, including the filename.
A staged file owns only the local additions; do not copy the upstream file or leave an old-path
forwarding facade. Declaration namespaces remain semantic: `ProjectKoios.MeasureTheory` may live
under `Analysis/SpecialFunctions/Pow/Integral.lean`, just as Mathlib's `MeasureTheory` declarations
do. A namespace alone does not determine a source directory. Review the precise destination of
older helpers before moving them; this is not a direction to mass-migrate all established APIs.
Current selected alignments and preserved historical paths are recorded in
[`AUD-SRC-044`](audit/source-library-provenance.md#aud-src-044).

The generic Sobolev/Laplacian and localization candidates target Mathlib's
`Analysis/Distribution/{Sobolev,TemperedDistribution}.lean`; their Physlib carrier bindings target
`QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`. A future physical operator belongs
in the upstream-shaped `QuantumMechanics/Operators/` space, not in a carrier-regularity file.
No such operator is defined merely by recording that target.

Promotion intent does not establish readiness or upstream acceptance. An actual port must check
the then-current target toolchain, APIs, contribution and AI-disclosure rules, statement scope,
imports, tests and human review obligations. This intent does not authorize modifying dependency
checkouts, forking, committing, pushing, contacting maintainers or submitting contributions.
Dependency and Alpha-stability status remain explicit in imports and audit documentation.
Established Project Koios names/IDs remain stable unless a separately reviewed migration authorizes
a change. Apply the layout prospectively; align new uncommitted candidates before freezing them,
without mass-renaming established work or leaving forwarding compatibility facades.

## Scientific layers and work-specific attribution

Apply the [scientific layer cake](architecture/scientific-layers.md) prospectively: distinguish generic mathematics, exact physical models, actual representations/approximation bridges, numerical mathematics, finite-precision semantics and application bindings. Continuum versus exact finite/discrete objects is a separate axis from physics versus mathematics; a finite physical system is not automatically a discretization, and a matrix representation is not already a verified numerical algorithm. The architecture records target filesystem groupings `Math/` and `Physics/`, mirroring the relative Mathlib and Physlib/Alpha subject paths; this pass does not migrate current staging/subject paths or override the existing placement rules. No global `Physics/Finite/` bucket is introduced. `Numerics/` reuses the appropriate qualified mathematical/arithmetic/checker APIs rather than mirroring one whole external library; pure mathematical numerical-analysis results retain their native Mathlib promotion home.

New work-specific argument formalizations target the common [`ProjectKoios/Papers/<Work>/`](../ProjectKoios/Papers/README.md), with prospective leaves such as `KohnSham1965/` and `Ragasa2026a/`, regardless of author. Authorship, faithful implementation, adaptations and original contributions remain explicit provenance rather than separate `Publications/` Lean responsibilities. A same-conclusion proof is not automatically argument-faithful: record actual source-step, assumption and adaptation correspondence without claiming full-paper completion from partial coverage. Work authorship/version/locator and the source-to-Lean delta remain explicit; source authorship is distinct from Lean implementation authorship. Only root directory documentation is introduced here, with no work Lean module or implicit canonical References identity. Reusable modules retain citations and adaptation history after extraction, and source-independent foundations do not import back from work leaves. A work leaf must own genuine argument-specific mathematics or instantiation, not an import-only credit facade or assumed proof endpoint.

The reusable `DensityFunctionalTheory.KohnSham` model family is not identical to the Kohn–Sham 1965 paper; later convergence, spinor, basis or SCF results retain their own provenance. Existing `BandGauge/Papers/`, historical HK and source-facing Garrigue paths and all established names/IDs/propositions are preserved. A future move or mathematical extraction requires a bounded migration/statement review and affected validation; it is not authorized merely by adopting the architectural destination. The [reference crosswalk policy](reference-crosswalk-policy.md) and declaration manifest remain authoritative.

## Historical HK and reusable analytic foundations

Keep the source-faithful `DensityFunctionalTheory/HohenbergKohn1964/` leaves distinct from the
reusable HK foundations. Preserve the original strict variational argument, attached propositions
and IDs; do not replace them with Garrigue's later non-strict/common-ground-state argument.
A stronger modern result needs its own reviewed statement and IDs.

Garrigue supplies the provenance and proof method for analytic UCP/nonvanishing work. Generic
estimates belong in the mathematical staging space; adopted continuum/operator realizations
belong in their Physlib-shaped subject space. Do not move all such mathematics into DFT merely
because it is useful to HK. The generic HK core must not acquire a hard Garrigue/UCP dependency:
a separate concrete electronic binding must combine the reusable HK lemmas with an independently
proved analytic realization and discharge its actual hypotheses.

Maintain both existing interfaces and their audit coverage, but use the a.e. route as the primary
continuum development path; do not duplicate the analytic proof for a pointwise endpoint.
Respect the conclusion type. Garrigue's a.e. nonvanishing can support the existing a.e.
shared-eigenstate cancellation route once domains and coordinates are bound. It does not by
itself establish the older pointwise, model-wide shared-ground-state premise. Any pointwise
upgrade requires its own regularity/representative argument; it must not be silently inferred.

Follow the next proof's actual dependencies. A global H²-domain `LinearPMap` Laplacian can be
useful for a concrete operator binding, but constructing it is not a mandatory predecessor of a
distributional UCP proof. Do not expand operator infrastructure solely for structural completeness.
Implemented mathematics is documented primarily in its owning Lean module; source/assumption maps
remain supplementary. Do not add an empty author-named module or a re-export facade to stand in
for unproved UCP.

## Schrödinger time evolution

Project Koios uses physical Schrödinger evolution

`U(t) = exp(-i t H / ℏ)`.

PhyslibAlpha's domain-aware spectral group is parameterized as `s ↦ exp(i s H)`, so the explicit
bridge is `s = -t / ℏ`. The `ℏ` value is Physlib's positive `Constants.ℏ`, not a natural-units
normalization. Its upstream documentation assigns joule-seconds, but Lean's real scalar does not
enforce dimensional units. This convention agrees with stable Physlib's bounded
`FiniteTarget.timeEvolution` and is implemented in
`ProjectKoios/QuantumMechanics/Evolution/Schrodinger.lean`. Do not identify the Alpha group
parameter directly with physical time.

## Comparison discipline

Before comparing operators, identify:

1. state spaces;
2. basis or frame maps;
3. gauge or alignment action;
4. energy reference and units; and
5. lattice and reciprocal coordinates.

Projection, disentanglement, basis change, Fourier conversion, and truncation are different operations.
For a column frame `F : Ambient × Retained`, the retained-coordinate action `F ↦ F U` is a right action and compression transforms as `H ↦ Uᴴ H U`. A left-action label does not determine a conformable formula without a separately typed row-frame or ambient-action convention. For a nonorthonormal coordinate basis, distinguish a compressed sesquilinear-form matrix from a coordinate endomorphism before selecting `Uᴴ H U` versus `U⁻¹ H U`.
For a conjugate-linear coordinate action, write the conjugation explicitly: `x ↦ M conjugate(x)`, `M' = A_t⁻¹ M conjugate(A_s)`, and `(M K)(N K) = M conjugate(N)`. Do not model componentwise complex conjugation as a complex-linear map, and do not infer Hermiticity, positive definiteness, bijectivity, isometry, or antiunitarity from the algebraic metric equation alone.

## Normalized-circle Bessel convention

The implemented one-circle `J₀` bridge uses Mathlib's `Complex.besselJ 0`, `UnitAddCircle`, its
standard Haar probability measure, the representative coordinate `sin (2πx)`, positive phase
`i b sin (2πx)`, and no extra `2π` in the real amplitude `b`. Any external consumer must prove its
own coordinate, phase, scaling, and measure identification before reusing the result.

## Certificates

Certificate inputs remain exact and explicit.

- Exact scalar certificates use rational data and comparisons before real coercion.
- Algebraic values require proved rational enclosures.
- Square-root bounds require squared inequalities and nonnegativity.
- Certificate acceptance does not bind fields, thresholds, or runtime data automatically.
- Concrete weights and supports must satisfy `BandGauge/publication-evidence-contract.md`.

## Freeze rule

A convention is frozen only after:

1. immutable source identity and locator;
2. source-to-Lean review;
3. recorded assumption delta;
4. manifest entry; and
5. dependent crosswalk updates.
