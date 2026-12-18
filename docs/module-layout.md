# Module layout

Directories define semantic ownership only. A Lean API exists only when `docs/theorem-manifest.md` lists a declaration.

## Scientific roles and paper attribution

The [scientific layer cake](architecture/scientific-layers.md) separates mathematics from physical models and distinguishes continuum objects, exact finite/discrete objects, numerical approximation and finite-precision execution. It is a semantic dependency map, not a replacement directory hierarchy or proof-status ledger. A finite index, finite matrix or `ℝ` scalar does not alone determine the scientific role of a declaration. See [Lean source placement](policy/lean/index.md) for new Mathematics modules and the status of legacy `ForMathlib` paths. `Physics/<Physlib or Alpha subject suffix>` remains a target grouping; existing subject paths remain except for the explicitly bounded finite-well consolidation below. Finite physical subjects stay within their subjects, not a global `Physics/Finite/` bucket. `Numerics/` has no single upstream mirror and owns distinct arithmetic/refinement responsibilities rather than all finite mathematics.

[`ProjectKoios/Papers/<Work>/`](../ProjectKoios/Papers/README.md) is the single work-specific argument layer for all authors, including the [`Higham1986/`](../ProjectKoios/Papers/Higham1986/README.md) §2.3 adapter and prospective `KohnSham1965/` and `Ragasa2026a/` leaves. Authorship and original/adapted/source-faithful contribution roles are provenance, not separate `Publications/` Lean responsibilities. The Higham leaf's `HermitianPolarFactor.lean` owns the §2.3 source-specific instantiation of reusable order/minimization results; the earlier polar and Procrustes declarations remain in their semantic homes with their original IDs and propositions. No umbrella import or alias theorem is introduced. Reusable mathematical/physical/numerical APIs stay in their semantic homes with citations retained; work leaves depend on them, not the reverse. Source argument fidelity requires actual step/assumption correspondence, not merely the same proved conclusion. The [current operator-reduction slice](architecture/scientific-layers.md#current-operator-reduction-slice) drives the architecture work; DFT is future/deferred. The [deferred Kohn–Sham role map](architecture/scientific-layers.md#kohnsham-worked-example) keeps the current `DensityFunctionalTheory/KohnSham/` family separate from prospective `Papers/KohnSham1965/` source bindings and from later results' own attribution. Existing paths, propositions and stable IDs remain unchanged.

## Operator-reduction model interfaces

`OperatorReduction/FiniteFrame.lean` owns the local retained-state frame interface: native isometric synthesis of finitely labelled ambient states with exact range equal to an independently specified retained subspace. `FiniteRealFrame` and `FiniteComplexFrame` specialize one generic interface, not a matrix alias or new Hilbert-space carrier. Only retained rank is finite; ambient finite dimensionality and completeness are not imposed by the frame definition. `OperatorReduction/FrameRepresentation.lean` consumes that object using separately chosen finite ambient orthonormal coordinates and proves state/matrix/operator correspondence through native Mathlib laws. Intrinsic state matrix elements now require only a total linear operator and finite retained labels, not finite ambient dimension or completeness. The preserved adjoint specialization and finite ambient coordinate theorem keep their original finite-dimensional scope and propositions. Native retained-basis conversions round-trip instead of replacing the frame representation; an existing BandGauge state-binding lemma consumes the interface. This user-selected local domain root is not a general mathematics catch-all or an import-only namespace facade, and no root initializer is added.

The [source-mirrored frame](architecture/lean/ProjectKoios/OperatorReduction/FiniteFrame.md) and [representation](architecture/lean/ProjectKoios/OperatorReduction/FrameRepresentation.md) pages document the actual files. The established BandGauge raw-matrix API remains unchanged rather than silently becoming this scientific object. Generic projection, basis, adjoint and matrix mathematics stay in Mathlib; source/model and runtime interpretation remain separate obligations. Placement does not imply upstream contribution or physical adequacy.

## Repository-level specifications

| Directory | Owns | Excludes |
|---|---|---|
| `specification/certificates/` | source-neutral normative certificate byte grammars, semantic decoding, lifecycle, dispositions, and conformance fixtures | consumer-specific adapters, checker implementations, runtime evidence, and scientific admission |

<a id="mathematics-and-promotion-staging"></a>

## Mathematics: existing paths

`Mathematics/ForMathlib/Analysis/InnerProductSpace/PiL2.lean` mirrors Mathlib `Analysis/InnerProductSpace/PiL2.lean` in semantic namespace `ProjectKoios.Orthonormal`. It owns the reusable extension of an orthonormal family along an explicit embedding to a full basis, importing Mathlib only; `Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean` is its real outside consumer.

`Mathematics/ForMathlib/Analysis/Matrix/SingularValues.lean` targets Mathlib `Analysis/Matrix/SingularValues.lean`, semantic namespace `ProjectKoios.Matrix`. It owns native matrix/Euclidean Gram singular-value and multiplicity-sensitive trace bridges, importing Mathlib only. The polar and Procrustes modules consume these helpers, with the established BandGauge Procrustes adapters as outside application consumers; no new singular-value or norm carrier is introduced.

`Mathematics/ForMathlib/Analysis/Matrix/PolarDecomposition.lean` targets a proposed Mathlib `Analysis/Matrix/PolarDecomposition.lean` in semantic namespace `ProjectKoios.Matrix`. It owns exact thin complex polar-decomposition data and Higham's existence/uniqueness theorem, imports Mathlib plus same-staging orthonormal-extension and singular-value utilities, and has `BandGauge/Alignment/UnitaryProcrustes.lean` as its real outside consumer. The staging mathematics includes the recorded finite condition-number identity; numerical SVD algorithms, quantitative conditioning estimates, floating-point errors, runtime rank decisions and computed-factor authentication remain outside it.

The new order/clipping owners are `Mathematics/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` and `Mathematics/Analysis/Matrix/{Order,PositivePartError}.lean`, preserving the adopted candidate's semantic namespaces while aligning only its previously uncommitted paths. They mirror native Mathlib order/calculus subjects, depend on Mathlib and existing mathematical utilities only, and have actual outside-Mathematics consumers in `Papers/Higham1986/HermitianPolarFactor.lean` and `Numerics/Certificates/{PositivePart,PositivePartSnapshot}.lean`. The latter own supplied-word and packed-byte certificate boundaries, not an eigensolver or production runtime. Existing legacy `ForMathlib` modules remain unmoved. [AUD-SRC-074](audit/source-literature.md#aud-src-074) and [AUD-VAL-228](audit/trusted-base-audit.md#aud-val-228) identify the bounded adoption and checking.

`Mathematics/ForMathlib/Analysis/Matrix/UnitaryProcrustes.lean` targets a proposed Mathlib `Analysis/Matrix/UnitaryProcrustes.lean` in semantic namespace `ProjectKoios.Matrix`. It owns the generic complex right-unitary squared-Frobenius endpoint theorem, the exact endpoint-value formulas and their trace/Frobenius supporting lemmas. The established `BandGauge/Alignment/UnitaryProcrustes.lean` declarations are application adapters and real outside consumers. A future physical band-frame binding would target stable Physlib `CondensedMatter/BandTheory`, not PhyslibAlpha `CondensedMatter/Bloch`, unless it consumes Alpha Bloch carriers directly; no existing BandGauge namespace or stable ID is migrated by that target.

`Mathematics/ForMathlib/Analysis/Distribution/` mirrors Physlib's generic-mathematics staging
space while retaining Mathlib-shaped analysis subjects. `TemperedLocalization.lean` owns weak
Schwartz-multiplier product rules for arbitrary tempered distributions; `SobolevLaplacian.lean`
owns global H²/L²-Laplacian compatibility and nonsmooth Schwartz localization. Both intentionally
target Mathlib's existing `Analysis/Distribution` files and import only Mathlib or this same local
staging space. `LocalSobolev.lean` adds compact-subset local L² and ordinary weak H²-local
predicates, guarded rough potential products, ordinary-distribution cutoff calculus and the
global-to-weak-local H² bridge. It imports Mathlib and same-staging foundations only and targets the proposed Mathlib
`Analysis/Distribution/LocalSobolev.lean`, in `MeasureTheory`/`Distribution` namespaces.
The SpaceD carrier module below is a real consumer outside `ForMathlib` for all three modules.

`SobolevFirstOrder.lean` adds the global H¹/first-weak-derivative characterization and nonsmooth
H¹ localization, targeting Mathlib `Analysis/Distribution/Sobolev.lean`. The matching
`Analysis/FunctionalSpaces/BesselPotentialSpace.lean` staging module owns actual Bessel-norm
smooth density, continuous original-function and first-derivative L² realizations, continuous H¹
cutoff multiplication and fixed-cutoff support approximation. It targets Mathlib's existing Bessel
file and has the adopted SpaceD carrier binding as a real outside consumer. No new Sobolev carrier
or physical partial operator is introduced. `Analysis/FunctionalSpaces/SobolevForm.lean` owns
nonnegative form closure, weighted-difference convergence, actual complex weak-form continuity
and extension from compact smooth equations to fixed-cutoff H¹ tests. It targets a proposed
Mathlib file of that name and has the Garrigue leaf as its actual outside consumer.
`Analysis/Distribution/SchwartzSpace/ScaledCutoff.lean` owns radius-uniform bounds through derivative
order two with strict outer support, targeting Mathlib's `SchwartzSpace/CompactSupport.lean`; its
actual outside consumer is likewise Garrigue. These four modules import Mathlib and same-staging
foundations only. The ordinary `LocalSobolev.lean` module now supplies the needed local-first-derivative to cutoff
Bessel-H¹ direction, with explicit real/complex test reflection and no global L² or H² premise
on the original function. It now also constructs an actual cutoff H¹ element with its a.e.
function and first basis derivative identities. The Bessel module supplies actual a.e. weak
product realizations; the cutoff module supplies an auxiliary compact cutoff equal to one near
common test supports. Together with complex potential pairing and residual continuity, these
justify source cutoff testing in the explicit first-order complex weak formulation. The full
local characterization and alternate second-order encoding compatibility remain open. The Bessel
module now also extends native Schwartz first-order Green to actual H¹ inputs; the local-Sobolev
module realizes its integrable cutoff correction and squared-norm identity.
`Analysis/Distribution/SchwartzSpace/Deriv.lean` stages the ordinary real-square Laplacian and
its genuinely integrable correction, targeting the existing Mathlib file and `SchwartzMap`
namespace. It imports Mathlib only and has the Garrigue energy calculation as its real outside
consumer. These are source-neutral prerequisites, not a competing weak-function carrier.

`Mathematics/ForMathlib/MeasureTheory/Integral/Bochner/Set.lean` owns a source-neutral
inverse-moment bound on smaller-ball mass, with actual integrability and a null-center hypothesis.
Its path now mirrors the intended existing Mathlib file; its real outside consumer is the
source-facing Garrigue leaf below. `Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Integral.lean`
owns the reverse finite-measure and density-integrability estimates via Tonelli/layer cake,
likewise mirroring its intended existing Mathlib file. Both retain `ProjectKoios.MeasureTheory`
namespaces despite different subject directories, and have the same source-facing leaf as a
real consumer. `Mathematics/ForMathlib/MeasureTheory/Integral/WeightedPairing.lean` owns actual
complex integrability, weighted Cauchy–Schwarz and fixed-first-slot
convergence from vanishing weighted squared differences on an arbitrary measure space. It targets
proposed Mathlib `MeasureTheory/Integral/WeightedPairing.lean`, namespace `MeasureTheory`, not
Physlib/PhyslibAlpha. It imports Mathlib only and has the Garrigue H¹ binding as a genuine outside
consumer. `ProjectKoios.MeasureTheory` mirrors the mathematical namespace; it is not a library-tier
label, new carrier or claim of upstream acceptance.

New reusable modules describe their local role, semantic namespace and adopted APIs in the module overview; see [the placement conventions](conventions.md#adopted-library-namespace-mirroring). Record any intended ownership transfer in separate ownership or migration documentation. Library tier is not injected into semantic declaration namespaces. Transfer intent is not an upstream port, acceptance or permission to alter dependency checkouts. Established paths are not mass-migrated.

The new `Mathematics/ForMathlib/Analysis/FunctionalSpaces/SobolevInequality.lean` extends the
matching Mathlib subject, in semantic `ProjectKoios.MeasureTheory` and
`ProjectKoios.BesselPotentialSpace` namespaces. It proves the smooth basis-derivative L²
comparison, native critical GNS with actual power integrability, and guarded H¹ closure with
actual original-function Lq membership. Its critical ingredient explicitly requires n > 2;
only the derivative comparison includes an empty basis. Garrigue is the actual outside consumer.
No new carrier, wrapper framework, local boundary trace or assumed Sobolev endpoint is introduced.

`Mathematics/ForMathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean` extends native
finite-set exponent comparison in semantic `ProjectKoios.MeasureTheory`: actual square
integrability, finite-measure Hölder, and measurable a.e. zero-set removal. Only the set
measure is finite, not the ambient measure; q = 2 and null sets are included. It imports only
Mathlib and has an actual Garrigue consumer. No new Lp or boundary framework is introduced.

`Mathematics/ForMathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean` owns critical Haar
volume-factor cancellation using only open/closed inclusion and actual finite measures.
`Mathematics/ForMathlib/MeasureTheory/Covering/DensityTheorem.lean` instantiates native Haar
density to select one fixed point, then derives all positive complement thresholds at uniform
smaller radii. Both import only Mathlib, in semantic `ProjectKoios.MeasureTheory`, with actual
Garrigue consumers. No new density/measure predicate or assumed endpoint is introduced.

`Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean` now owns the proved
finite dyadic real-power upper-bound principle, in semantic `ProjectKoios.Asymptotics`, importing
only Mathlib. Bochner `Set.lean` is its actual generic consumer: bounded-radius actual square-norm
mass monotonicity and all-real-order centered mass decay for any normed additive codomain and
measure, including atoms and incomplete codomains. It needs actual unit-ball mass, not global
original L² or an assumed decay endpoint. The source scalar leaf is the further outside consumer.
SobolevInequality also constructs the positive finite critical q from n>2; LocalSobolev now proves
guarded ordinary first weak derivative restriction through native compact-test inclusion, with
a real Banach codomain. These remain Mathlib/same-staging only; prospective placement and staging
are not upstream acceptance. No new mass, spinor, Sobolev, distribution or iteration framework.

The second-order batch adds no catch-all root or competing carrier. The existing Bessel
subject now owns continuous order inclusion, actual original/H²-Laplacian L² maps, simultaneous
compact-smooth H² approximation and weak Green interpolation. LocalSobolev owns same-state
H¹-to-H² cutoff upgrade, real-Banach Hessian extraction/guarded trace and compact whole-ball mass.
SobolevForm extends a signed squared-Laplacian test bound by actual H² approximation/Fatou.
The new native-shaped leaves `Analysis/Normed/Group/Basic.lean` and
`MeasureTheory/Function/L2Space.lean` own four elementary norm and three actual arbitrary-measure
L² estimates, in semantic `ProjectKoios` / `ProjectKoios.MeasureTheory.L2` namespaces.
The existing Pow/Asymptotics subject adds only two real-profile upper-bound lemmas.
All six subjects remain Mathlib/same-staging only with actual non-Audit consumers. Their
seven new/source schematics and five complete companions are indexed by `AUD-SRC-054`;
intent to promote is not an upstream submission or acceptance.

## Source-facing analysis

`Analysis/UniqueContinuation/Garrigue.lean` owns the selected corrected-source analytic steps,
currently the full §2 Step 2 opening weighted-finiteness equivalence, its quantitative mass bound,
and first-order cutoff/form preparation: actual quantitative cutoffs, extension of the unit-ball
potential bound to global H¹, potential-weighted squared-difference convergence and actual global
Bessel-H¹ cutoff states from the explicit local first-weak-derivative realization. It also owns
actual complex unit-ball potential-pairing integrability, weighted Cauchy–Schwarz and fixed-first-slot
convergence on the original-function H¹ realizations, with explicit native L² a.e. subtraction
transport. It now proves an actual η²ψ H¹ test, its weak gradient product formula and genuinely
integrable zero residual, using only local function/ordinary first derivative representatives
and a first-order complex compact-smooth weak equation. No global L²/H¹ or H² of the original
function is required. The auxiliary coefficient χG is not asserted to be the full gradient of
χψ globally. The leaf now assembles exact real weak energy, the literal ordinary half
square-Laplacian correction, the cutoff kinetic norm and form absorption, followed by Garrigue's
radius-uniform local gradient-energy bound. The last estimate uses a < 1, c > 0 and actual B1
squared-mass integrability, explicitly including r = 1/2. No extra nonnegative-a or original
global-L²/H¹/H² premise is introduced. Alternate second-order ordinary real-test encoding
compatibility remains separate. The leaf now transfers every real nonnegative original mass-decay
order to first weak derivatives on 0 < r ≤ 1/2 by selecting input order k+2. The local mass
hypothesis is stated for the ordinary function; no new carrier or forced global L² premise is used.
It is Project Koios-owned, with namespace `ProjectKoios.Analysis.UniqueContinuation.Garrigue`,
and imports reusable generic analysis rather than duplicating it. Full printed Proposition 2.1
dimensions/encodings, corrected Carleman, UCP/nonvanishing and concrete electronic HK remain
further work. The selected Lemma 2.2(ii) ordinary weak-H² implication is now proved separately
in sections R–S: actual same-cutoff H²/product realization, squared-potential closure/control,
Green interpolation and strictly positive signed-a absorption transfer original mass flatness
to gradient and Laplacian mass flatness through the unit endpoint. The compact closed-ball guard
is explicit. This dimension-free supporting implication does not broaden the earlier n>2 theorem.
Its gradient route avoids an unproved unbounded square-root/form-order bridge, and its actual
localization proves coefficient eight rather than certifying the printed four (`AUD-SRC-054`). A new
n > 2 prerequisite assembles actual local-cutoff critical Lq membership and power integrability
with the proved nonnegative kinetic correction A−L, without any original global H¹ or zero-trace
premise. A subsequent tranche cancels the signed correction exactly to control the actual
cutoff kinetic norm by doubled-ball mass, without L ≥ 0 or a ≥ 0. For n > 2, applying actual H¹
Sobolev to that same state and native finite-set/a.e. zero-set Hölder gives the uniform bound
M(r) ≤ C vol(Bᵣ minus Z)^(2/n) r⁻² M(2r), with C before Z/radius. Ball-volume scaling, density-point
selection, translation and dyadic iteration were left open at that checkpoint. Native fixed-point
selection and guarded volume normalization now yield M(r) ≤ C ε^(2/n) M(2r), and every positive
mass contraction at a supplied origin density point. The new coherent centered batch keeps
B(x₀,r) at one native density point, uses the original-coordinate window R=‖x₀‖+2 and proved
ordinary weak-test restriction, and establishes centered kinetic/Sobolev/Hölder/Haar control on
the same actual state. Proved norm-mass monotonicity and finite iteration give every real
nonnegative mass order. `GARRIGUE2018-UCP-THM-001` constructs critical q and selects one point
before all orders under the real-potential, explicit first-order scalar weak interface, n>2.
The full source proposition's other dimensions/encodings and UCP remain separate. Native
spinor-valued mass is reusable, but Pauli/SOC estimates and matrix-potential recovery are not
inferred. No empty endpoint, new carrier, DFT-core dependency, PDE translation or upstream port
is implied by the paper-facing filename. Source/native delta and complete companions: `AUD-SRC-053`.

## Measure theory

`Mathematics/ForMathlib/MeasureTheory/Constructions/Pi.lean` owns source-neutral a.e. rigidity
of finite sums of a common one-coordinate real function. Its reviewed promotion home is Mathlib's
existing `MeasureTheory/Constructions/Pi.lean`, which owns the finite indexed product, coordinate
lifting and coordinate-split APIs used here. The real outside consumer is the a.e. HK foundation.
Positive coordinate count and a nonzero sigma-finite common measure are explicit. It owns no
Hamiltonian, state, density or publication-specific claim and introduces no catch-all root.

The three-file path alignment preserves all declaration names, IDs, statements and proofs; it
creates no old-path forwarding modules. `WeightedPairing.lean` was already aligned and is unchanged.
Historical audit receipts retain the old paths at their recorded trees; the current mapping and
placement review are in [`AUD-SRC-044`](audit/source-library-provenance.md#aud-src-044). This is
local staging organization, not an upstream port or acceptance.

## BandGauge

BandGauge separates reusable algebra from paper bindings.

| Directory | Owns | Excludes |
|---|---|---|
| `Foundations/` | finite rank-two rotations, Pauli coordinates, exact band values, complex-unitary spectrum/trace/determinant/band invariance, Frobenius perturbation algebra, elementary optimization, exact finite-rank analytic-parent structure-factor/order/gap bounds, canonical decreasing Hermitian eigenvalue vectors with separate maximum/RMS error carriers and characteristic-polynomial zero-error criteria, a direct maximum-form Weyl/operator-norm bound, and a separate unnormalized Hoffman--Wielandt square-sum plus dimension-normalized RMS/Frobenius bound | runtime gauge or coordinate-witness authentication, Python/NumPy execution, binary64 values, paper data, thresholds, eigensolvers, degeneracy/band tracking, meshes, alignment recovery, and scientific applicability |
| `Bloch/` | pointwise sewing, covariant fields, compatible alignment, aligned operator differences, conditional pointwise self-adjointness closure, exact action/operator-norm bounds, same-alignment subtraction and Lipschitz stability, finite samples | alignment selection, comparisons across different gauges without a bridge, runtime norm inference, Bloch--Floquet derivation, spectral conclusions, topology, `L²` point values |
| `Geometry/` | admissible sets, compact distance attainment and zero/positive separation criteria, and rank-two loss geometry | unreviewed rank/scalar generalization |
| `Hilbert/` | residual balls, finite reference/interpolation/conversion/deliberate-truncation residual identities and pointwise/maximum/RMS norm bounds, and weighted Frobenius algebra | runtime stage authentication, scalar error additivity, or replacement by a fixed bounded-operator norm |
| `Alignment/` | rectangular complex frames, ambient projectors, compression/reconstruction, separate finite gauge-family/dimension/action/inner-product identities, the exact metric-isometry equation and its identity/composition laws, right-unitary coordinate changes, right-conjugation/Hermiticity/complex-spectrum laws, distinct-dimension conjugate-linear coordinate actions, independent invertible basis changes, algebraic conjugate-linear metric compatibility, conjugate-linear composition, exact `F'=F₀G`, `H'=GᴴDG` construction and known-inverse recovery, exact unitary-Procrustes polar-witness construction and lower/upper endpoint optimality, neighbor/sequential/periodic-seam transport from exact polar witnesses with conditional known-gauge exact closure, orthonormal-frame polar principal values in `[0,1]`, exact frame/projector defect identities and factor-two bounds, finite-mesh summed objectives, exact known-inverse controls, matrix-unitary embeddings, and explicit identity/global/pointwise alignment families | an untyped left-action formula, metric-aware adjoints or objectives, positivity/Hermiticity/bijectivity/isometry/antiunitarity inferred from the conjugate-linear metric equation, a general symmetry framework, Fourier truncation, runtime mesh, ordered-eigenvalue, eigensolver, orthonormality, SVD, principal-angle-array, transport-loop, or seam-closure authentication, numerical rank/tolerance verification, perturbative transport stability, closure distribution, optimizer correctness, gauge selection, and unequal-rank unitary claims |
| `Decision/` | finite dominance, feasibility, minimum cost, first-passing cutoffs, common-candidate spectral--operator compatibility, exact finite-maximum aligned-operator budgets and same-alignment stability, precise separation, disjoint composition, and tagged recombination of upper-bounded error channels and nonnumeric structural requirements, the narrow and consumer-extended four-stage finite-maximum residual adapters, explicit component-budget synthesis under total headroom, concrete-to-generic schema adaptation, exact attainment for nonempty finite alignment families, conditional central/witness equivalence with separate minimizer-channel conformance, finite-inventory metric-separation converses, conformant model embeddings, and outcome classification | study-specific complete error taxonomies, external inventory coverage, cross-gauge comparison without a bridge, continuum frontiers, runtime optimizer correctness, physical adequacy, and KKT claims |
| `Certificates/` | Lean-level certificate semantics, checkers, and soundness bridges implementing or refining separately reviewed top-level specifications | ownership of normative external byte grammars, runtime execution, and unbound publication data |
| `Fourier/FiniteAbelian/` | convention-neutral reconstruction and truncation; explicit finite-abelian transforms, inversion, Parseval, Hermitian pairing, matrix-Frobenius identities, coefficient-support monotonicity, exact matrix-product convolution, finite-support addition, exact equal-weight least-squares optimality of support truncation, direct onsite/nononsite Frobenius-power partition, and a finite-periodic reciprocal-lattice application layer with arbitrary finite dimension/rank plus explicit 1-D/2-D/3-D specializations | runtime mesh or reciprocal-basis authentication, FFT implementations, serialized coefficient arrays, gauge selection, design-matrix rank, numerical least-squares solvers, conditioning, binary64 summation or route agreement, continuum decay, and physical locality |
| `Fourier/Gauge/` | fixed-unitary equivariance, character-phase and pointwise-gauge boundaries, exact pointwise-unitary triple convolution, finite-support inclusion, complete-shell radius bounds and their one-dimensional finite-cyclic quotient-radius specialization, plus rank-two, generic arbitrary-finite-dimensional, exact finite-rank analytic-parent, arbitrary finite-abelian character-gauge, and finite periodic product-lattice gauge–locality separation witnesses with canonical nonzero unit-frequency coordinate characters and exact selected coefficients, plus a conditional fixed-subspace ambient-frame compression bridge preserving orthonormality, the retained projector, and pointwise complex spectra | ordered eigenvalues or multiplicities beyond explicitly proved rank-two formulas, runtime gauge recovery, optimizer behavior, support equality, runtime mesh/FFT/basis authentication, DFT or Wannier90 execution, continuum decay, and physical locality |
| `Fourier/Support/` | centered-even inventories and negative-Nyquist removal; exact complete metric shells, attained-radius/no-skipped-shell semantics, complete-shell addition/inversion under supplied radius hypotheses, reduced-coordinate square/triangular/simple-cubic/FCC indices, explicit integer-lattice radii with exact squared-index, inversion, triangle, elementwise `R_A + 2 R_U`, and complete-shell inclusion bounds, plus a seam-compatible quotient-seminorm radius on complex characters of `ZMod n` | NumPy FFT/`fftshift` identity, external inventory authentication, equality with a selected centered representative, multidimensional product-quotient bindings to lattice geometries, source-defined hopping range, and physical units |
| `Fourier/Torus/` | normalized finite product-torus measure, coordinate-factorized averages, and normalized one-circle sine-phase `J₀` identities and finite product powers | external coordinate or phase binding, quadrature, continuum Parseval, finite-to-continuum convergence, and runtime comparator authentication |
| `Fourier/Residual/` | exact deliberate-truncation power and root-mean-square tails, pointwise and finite-maximum ambient-norm bounds, and constant/uniform rank-two weighting | runtime interpolation, nonuniform quadrature certification, matrix-Frobenius maximum specialization without a representation bridge, and scientific error budgets |
| `Projection/` | compression, reconstruction, exact compressed-action reproduction residuals with invariant-range semantics under orthonormality, matrix-`L2Operator` and mixed Frobenius/operator approximate frame and projector-sandwich mismatch bounds, separate maximum and dimension-normalized Hoffman--Wielandt RMS ordered-spectrum transfer through frame compression, plus a separate frame/projector residual bound relative to a zero-residual reference; `LaurentObstruction.lean` owns the exact Ragasa2026b two-band Laurent core and `SpectralProjectionRange.lean` owns its unit-circle, projector, and finite-support-destruction proof | runtime orthonormality/leakage/eigensolver authentication, conflation with gauge, Fourier, or truncation, or generalizing the exact counterexample into a universal projection claim |
| `SpecialFunctions/` | source-neutral exact special-function identities, beginning with the attributed full-angle `J₀` exponential-integral proof | broad external-package dependency, unproved Jacobi--Anger generalization, shell tails, runtime values, or scientific interpretation |
| `Papers/` within existing `BandGauge/` | established work-specific contracts and instantiations; `Ragasa2026A` is a candidate for the common repository-wide `Papers/` layer, preserved pending separately reviewed migration | duplicated reusable proofs; automatic path, directory-case, namespace or ID changes |

## Crosswalks

Crosswalk modules bind narrow immutable constants.

| Directory | Owns | Excludes |
|---|---|---|
| `Crosswalks/PhysKit/` | immutable exact FCC--Bain constants, uniform-modulus consequences, positive diagonal-quotient finiteness, and exact mixed-modulus admission criteria | Python execution, package mirroring, runtime mesh identity, convergence, physical applicability |

## Density functional theory

Density-functional modules begin with source-audited scalar variational foundations.  Orbital,
finite-basis, PAW, spin, and relativistic layers must import rather than redefine this core.

| Directory | Owns | Excludes |
|---|---|---|
| `DensityFunctionalTheory/Foundations/` | abstract real-valued density variational data, ground-state and strict-ground-state predicates, scalar-potential equivalence modulo additive constants, the strict nondegenerate Hohenberg--Kohn variational contradiction, conditional potential recovery with the model-specific shared-state uniqueness step exposed as a hypothesis, conditional a.e. one-body shifts from actual shared eigenstates under explicit nonvanishing/product-coordinate/potential-action bindings, and an abstract Levy--Lieb constrained search over the explicitly representable density subtype with an infimum functional, outer variational bound, and equality at a supplied ground-state density | continuum electron function spaces, Coulomb Hamiltonians, particle-number normalization, independent minimizer-existence or uniqueness theorems, degenerate HK theory, ensemble/density-matrix relaxation, Kohn--Sham orbitals, exchange--correlation approximations, PAW, runtime solvers, numerical evidence, and scientific-validation claims |
| `DensityFunctionalTheory/HohenbergKohn1964/` | operator-selected paper-method leaves: first HK reductio with explicit actual-operator bindings, and the original associated-ground-state functional/minimum on nondegenerate v-representable densities | duplicated foundations, a constrained-search substitute, concrete Coulomb/physical-ray/density-energy realization, nonvanishing from unique continuation, arbitrary-density representability, pointwise upgrade, or a catch-all re-export root |
| `DensityFunctionalTheory/KohnSham/` | supplied scalar universal, noninteracting kinetic, and Hartree functionals; exact exchange--correlation remainder reconstruction; specialization of the universal term to the abstract constrained-search energy; finite complex scalar orbital families and finite-basis pointwise density reconstruction; representative-safe real `L¹` continuum densities from Physlib `L²` orbitals; a separate continuum spinor-to-scalar trace and normalization binding; generic/Hilbert/oscillator finite-basis scalar-density convergence, particle-number integral convergence, exact Hilbert/oscillator coefficient-tail integral deficits, moment-conditioned inverse-power deficit rates and tolerance guarantees, and an inverse-square deficit bound from the actual oscillator closure domain; explicit separation between finite pointwise constructions and continuum equivalence classes; source-specific local Hartree/XC potentials and dominated local directional differentiation; an actual atomic-unit Schwartz-core partial operator with domain, symmetry, and a.e. PDE action; a selected closure conditional on ESA; supplied self-consistency equations and normalized particle count; and exact nonorthogonal core Hamiltonian/overlap weak matrices | concrete physical noninteracting kinetic functional and representability; general Coulomb finiteness, Hartree first variation, and the full constrained Euler derivation; general-density ESA; independently derived orbital normalization, orthogonality, lowest-level filling, solution existence, energy minimality, or SCF convergence; band-sum derivation; unrestricted closure-domain compression, discretization/error guarantees, later source approximation claims, numerical validation, and PAW |
| `DensityFunctionalTheory/PAW/` | exact supplied finite transformation `T`, reconstructed states, transported operators `Tᴴ A T`, overlap `Tᴴ T`, Hermiticity and positivity, sesquilinear pairing transport, generalized-eigenproblem equivalence under explicit injectivity or invertibility hypotheses, and the finite-rank partial-wave/projector construction with explicit duality | resolution-of-identity and completeness contracts, the derived explicit overlap expansion, augmentation-region geometry, compensation charges, density and total-energy decompositions, and frozen-core or cutoff approximation models |

### HK historical and analytic dependency boundaries

`Foundations/HohenbergKohn.lean` is currently a file, not a `Foundations/HohenbergKohn/`
subdirectory. Those DFT paths are preserved; the source-facing Garrigue analytic leaf lives under
`Analysis/UniqueContinuation/`, not a new DFT subdirectory.

| Layer | Responsibility | Import boundary |
|---|---|---|
| `HohenbergKohn1964/` | source-faithful original strict variational and associated-state functional arguments, with existing explicit model/analytic inputs | imports reusable foundations; does not become a reconstruction of Garrigue's later theorem |
| `Foundations/HohenbergKohn.lean` and `Foundations/SharedEigenstate.lean` | reusable conditional variational and a.e. shared-state algebra, preserving their different conclusion types | no hard import of Garrigue, Carleman or a particular UCP realization |
| Mathematical and adopted continuum/operator foundations | concept-owned regularity, weighted estimates, continuation/nonvanishing and any required operator realizations; Garrigue is proof provenance, not a DFT namespace requirement | generic staging stays physics-independent; continuum bindings use the adopted Physlib-shaped subjects |
| Concrete electronic HK binding — not implemented | establishes the physical model, domains, density/energy identities and analytic hypotheses, then combines the a.e. HK helpers with proved nonvanishing | depends on both the reusable HK core and analytic realization; neither core depends on this application |

The planned application edges below are dashed; they are not existing imports or proved
implications. In particular the nonvanishing node and the concrete HK node remain unimplemented.

```mermaid
flowchart TD
    reusable["Existing DFT variational/shared-state core"]
    historical["Existing HK1964 paper leaves<br/>original argument and explicit inputs"]
    analytic["Concept-owned mathematical/continuum foundations<br/>existing pieces and remaining estimates"]
    ucp["Planned analytic nonvanishing realization<br/>Garrigue-derived proof method"]
    model["Required concrete physical/model bindings<br/>domains, coordinates, density and cross energies"]
    concrete["Planned concrete electronic HK result<br/>a.e. potential equivalence"]
    reusable --> historical
    analytic -. "remaining proof work" .-> ucp
    reusable -. "future application" .-> concrete
    ucp -. "future analytic input" .-> concrete
    model -. "must be discharged" .-> concrete
```

The older abstract HK premise concludes pointwise potential equivalence; the separated/shared-state
route concludes a.e. equivalence. This sketch does not assert a bridge between those conclusions.
No global L² operator construction is required merely to make the diagram look complete: use it
only when an actual proof or concrete operator-domain binding needs it. The
[conventions](conventions.md#historical-hk-and-reusable-analytic-foundations) and
[supplementary Garrigue map](api-maps/garrigue-2018-scalar-ucp.md) record these boundaries.

## Quantum mechanics

Quantum modules separate general mathematics from controlled models.

| Module | Owns | Excludes |
|---|---|---|
| `State.lean` | normalized representatives and phase shifts | ray quotients and full postulates |
| `HilbertSpaces/SpaceD/SobolevLaplacian.lean` | adopted H²-submodule weak-Laplacian characterization/localization, global H² to ordinary weak-local interpretation, guarded local potential products, and actual H¹ function/first-derivative L² smooth approximation; intended promotion into Physlib's existing `SobolevSubmodule.lean` | a new carrier, actual partial Laplacian construction, self-adjointness, converse local weak/Bessel equivalence, regularity from a physical domain, complex potential pairing, energy estimates or UCP |
| `Operator/SharedEigenstate.lean` | common-domain cancellation for actual `LinearPMap` sums with adopted maximal real multiplication potentials, a.e. representative residuals, and potential-difference recovery under explicit a.e. nonvanishing | a competing operator carrier, concrete differential/Coulomb realization, closure or form-sum identification, normalization-to-nonvanishing inference, unique continuation, ground-state/density claims, or pointwise potential equality |
| `Measurement/FinitePureState.lean` | finite operations and explicit norm completeness | general observables and continuous outcomes |
| `QuantumInformation/` | thin bindings to the pinned `QuantumInfo` finite pure-ray, mixed-state, POVM, CPTP-channel, tensor-product, partial-trace, and separability APIs | competing state/channel abstractions, infinite-dimensional trace-class states, continuous outcomes, general instruments, LOCC protocols, continuum density matrices, and physical applicability |
| `Dirac.lean` | typed ordinary bras, kets, brackets, and rank-one operators | generalized eigenvectors |
| `RiggedHilbertSpace.lean` | test-space inclusion and generalized functional embeddings | nuclearity and spectral completeness |
| `Operator/TestDomain.lean` | source-neutral construction of dense partial operators and formal-adjoint containment from the rigged test carrier | Physlib symmetry, self-adjointness, spectra, and physical Hamiltonian semantics |
| `Operator/SelfAdjoint.lean` | bridge from test-space symmetry to adopted Physlib closability, expectation values, self-adjoint domain criteria, and dense-eigenvector essential self-adjointness | competing observable/operator abstractions, concrete Hamiltonians, spectral-measure association, functional calculus, and Stone evolution |
| `Operator/Schrodinger.lean` | domain, symmetry, and core-action bridge for Physlib `SpaceDQuantumSystem`: momentum square, kinetic operator, maximal real multiplication potential, exact Schwartz Hamiltonian domain under explicit inclusion, dense closability, and almost-everywhere Schrödinger action | a second Schrödinger-system abstraction, Sobolev-domain realization, singular-potential domain proofs, essential self-adjointness, spectra, and time evolution |
| `Operator/Hydrogen.lean` | thin binding of the general symmetry theorem to Physlib's unregularized `-k/‖x‖` hydrogenic potential and its dense polynomially bounded Schwartz subdomain | exact Coulomb Hamiltonian domain, dimension-dependent essential self-adjointness, spectra, eigenstates, and physical hydrogen validation |
| `AngularMomentum/` | thin binding to stable Physlib's three-dimensional continuum orbital-angular-momentum operators on the invariant Schwartz domain and to PhyslibAlpha's finite standard spin-half and dimensionless `L·S` representation theory, including the Project Koios/Physlib Pauli crosswalk | a new angular-momentum abstraction, essential self-adjointness or selected closures of the continuum operators, continuum-to-finite `L·S` identification, dimensional SOC coupling constants, local SOC Hamiltonians, DFT effective-potential binding, and physical applicability |
| `FiniteDimensional/` | compression, reduction, fitting, resolvents, source-neutral finite-basis complex orbital-amplitude expansion, spin embeddings and projections, exact Pauli-vector algebra, scalar-plus-Pauli decomposition, fixed-basis and global-frame collinearity, exact global `SU(2)` active spin-frame rotations, the induced `SU(2) → SO(3)` homomorphism, active covariance of orbital-valued Pauli coefficients, and finite pointwise spinor outer-product/cross-product/weighted density-matrix algebra with an exact outer-product difference identity | runtime data, continuum `Lᵖ` semantics, basis completeness or integration, concrete approximation hypotheses, position-dependent frames, and physical interpretation |
| `SpinDensity/` | representative-safe matrix-valued complex `L¹` spin-density classes, almost-everywhere Hermiticity, positive semidefiniteness under explicit nonnegative occupations, and global collinearity, active continuum `SU(2)` rotation, trace and Pauli magnetization components, particle-density invariance, induced `SO(3)` magnetization covariance, exact Ullrich-style reconstruction, occupation-weighted `L²` spinor outer-product densities lifted from the separate finite pointwise algebra, explicit componentwise/full-matrix/weighted-family `L² → L¹` error bounds, explicit finite-index continuum-spinor basis reconstruction maps, an idempotent strongly complete projection contract, a canonical realization from a countable Mathlib Hilbert basis via rank-one partial sums, a concrete one-dimensional oscillator/Hermite instance, convergence transfer to matrix/particle/magnetization densities, exact Parseval coefficient-tail residuals, full matrix-density tail error budgets, and conditional positive-real-exponent rates/cutoff guarantees from global coefficient moments, and derived oscillator-domain `p=2` moments with inverse-linear orbital/full-matrix density error bounds, and equality of reconstruction with the domain-valued partial sums used for separate oscillator graph/energy results | local spin frames, identification of Kohn--Sham or numerical basis families with a Mathlib Hilbert basis, varying-occupation convergence, exchange-correlation functionals or potentials, continuum SOC Hamiltonians, runtime orbitals, and scientific applicability |
| `FiniteDifference/` | exact lattice, boundary, transfer, and barrier algebra | continuum convergence and numerical scattering |
| `Fourier/` | function-level injectivity of the pointwise Fourier integral on integrable complex functions | identification with Mathlib's abstract `L²` Fourier isometry, generalized harmonic analysis, and numerical transforms |
| `Evolution/` | explicit physical convention `U(t)=exp(-itH/ℏ)`, reparameterization of PhyslibAlpha's `exp(isH)` group, strong continuity, unitarity, adjoint reversal, all-time domain-vector derivatives, domain invariance, and commutation with the self-adjoint generator | a competing spectral theorem, a second strong-group structure, automatic Hamiltonian selection, dimensional-unit checking, and source-specific physical validation |
| `HarmonicOscillator/` | Physlib continuum Hamiltonian domain/symmetry/closability bridge, legacy-to-Cartesian one-dimensional Hilbert/eigenstate equivalence, unconditional one-dimensional completeness and essential self-adjointness, packaging of the eigenstates as a countable Mathlib Hilbert basis, selected-closure-domain coordinate/Parseval identities and derived `p=2` moments, domain-valued partial sums with explicit graph-norm convergence, quadratic energy convergence and appropriately normalized energy-expectation/Rayleigh convergence, exact discarded first energy moments, inverse-eigenvalue raw energy error bounds, retained-norm-safe normalized error bounds and tolerance-cutoff conditions, domain-safe isometric finite spectral compression binding the existing diagonal matrix to the continuum action and quadratic energy, exact finite/continuum residual transport and norm equality with unit-coefficient retained-level proximity and positive-gap orthogonal-component bounds, exact rational residual certificates with computed mass and conditional normalized continuum/retained-energy guarantees under proved physical-scale enclosure, exact `QuantumSystem.mkESA` closure packaging, concrete domain-aware Cayley spectral measure, convention-fixed physical strong Stone evolution, retained historical conditional route, and general dense-eigenstate reduction, plus exact local Hermite, ladder, truncation, and comparison algebra | arbitrary-dimensional completeness, a spectral-measure eigenfunction-expansion theorem, numerical propagation/runtime binding, and physical validation |

Reduction bases use `Φ`, retained projector `P = Φ Φᵀ`, and complement `Q = I - P`. Spin indices are orbital-major `ι × Fin 2` and use `A ⊗ₖ I₂`.

## Same finite-well model under its finite-matrix owner

`ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/` owns the authorized finite-well consolidation, not a broad reclassification of all physics or mathematics. Its construction (`DirichletProblem`, `RectangularProblem`), explicit parameter/position/operator correspondence (`WellParameters`), complete spectral analysis (`SineBasis`, `SpectralDecomposition`, `RectangularSpectrum`), proper selected-state reduction (`RetainedControl`) and existing finite time evolution share the same adopted physical well and actual parent. Full square U reconstructs that H; the proper J contains selected columns of the same U and supplies the retained projector/compression. Construction is now transitively independent of local spectral analysis: canonical modes/energies/eigen-equations belong to `SpectralDecomposition`, while unchanged Hermiticity belongs to `DirichletProblem`. The three unchanged scalar complexification/periodic comparison blocks live in `Spectrum`, so `FiniteDifference` no longer imports the legacy twisted/Dirichlet/exponential mode chain. The generic native-basis representation bridge is `Mathematics/Analysis/InnerProductSpace/Spectrum.lean`, consumed by both full spectral owners after intrinsic mode action is proved; no new spectral-data carrier or broad migration is introduced. The shared centered stencil moves to `FiniteMatrix/FiniteDifference/CenteredDirichlet1D.lean`; established namespaces, IDs and propositions stay unchanged, with no old-import façades. The [source/path crosswalk](audit/finite-well-consolidation.md) excludes the other worktree's unrelated continuum and Mathematics migration, preserves generic helpers, and separates fresh integrated validation from prior isolated receipts.

## Adopted condensed-matter extensions

`ProjectKoios/CondensedMatter/Bloch/ScalarDispersion.lean` targets the matching PhyslibAlpha Bloch semantic space: it extends existing `hoppingSymbol`/`brillouinPoint` with finite one-orbital derivatives, real projection versus exact Hermitian reality and reciprocal-coordinate scaling. `CondensedMatter/TightBindingChain/Dispersion.lean` is its actual non-Audit consumer, reusing the core chain's parameters, Hilbert space, Hamiltonian and quantized eigenstates through Alpha's existing finite hopping bridge. It adds no competing state/operator or catch-all root. The intended namespaces are `CondensedMatter.Bloch` and `CondensedMatter.TightBindingChain`, mirrored beneath `ProjectKoios`; tier names are not namespace components. `BandGauge/Bloch/ScalarHopping.lean` is the Koios-only ordered-inventory/range-mask consumer of the scalar module's finite omitted-hopping bound; it adds no replacement carrier or runtime service. It also fixes the inspected M1 integer inventory while keeping exact coefficients supplied and runtime authentication open. Existing `SolidState/TightBinding` tetrahedral work is unchanged. See the [source/API map](api-maps/tight-binding-curvature.md) for phase, integer-lift, finite-grid, scale and actual-data limits.

## Numerical certificate bindings

`ProjectKoios/Numerics/Certificates/DotProduct.lean` binds existing FloatLib finite binary64 decoding/real semantics, LeanCert public checked bounds and Mathlib exact dot products to a local word-level acceptance contract. It introduces no alternate float carrier, enclosure engine or physical model. `Numerics/Blas/DotProduct.lean` is its non-Audit consumer: shared-count positive-stride word views, a C-int32/index64 arithmetic profile and proved actual in-bounds extraction. These are local evidence/interface bindings rather than a proposed generic Mathlib/Physlib format implementation; they import no physics or vendored FFI module. No `Numerics.lean` catch-all root is added. Native execution, byte/parser authentication, actual memory/ABI correspondence and physical application remain separate.

## Solid state

Solid-state modules remain finite and source-neutral.

| Directory | Owns | Excludes |
|---|---|---|
| `SolidState/FiniteLattice/` | finite folding, route identities, gauge loops, projector--Bargmann crosswalk, integer-lattice preservation certificates, full-rank integer-quotient finiteness, and induced quotient-map bijectivity | runtime arrays, runtime mesh authentication, topology, Wannier90, material claims |
| `SolidState/TightBinding/` | exact tetrahedral `sp³`/`sp³s⋆` transforms and abstract Vogl blocks | empirical values, spectra, DFT/Wannier evidence, silicon validation |

## Import direction

Imports flow from reusable foundations toward thin bindings.

```mermaid
flowchart TD
    bgFoundations["BandGauge/Foundations"]
    bgBloch["BandGauge/Bloch"]
    bgGeometry["BandGauge/Geometry"]
    bgHilbert["BandGauge/Hilbert"]
    bgFourier["BandGauge/Fourier"]
    bgProjection["BandGauge/Projection"]
    bgAlignment["BandGauge/Alignment"]
    bgDecision["BandGauge/Decision"]
    bgCertificates["BandGauge/Certificates"]
    bgPapers["BandGauge/Papers"]

    bgFoundations --> bgBloch
    bgFoundations --> bgGeometry
    bgFoundations --> bgHilbert
    bgFoundations --> bgFourier
    bgFoundations --> bgProjection
    bgProjection --> bgDecision
    bgAlignment --> bgDecision
    bgFourier --> bgDecision
    bgHilbert --> bgDecision
    bgGeometry --> bgCertificates
    bgDecision --> bgCertificates
    bgCertificates --> bgPapers

    spin["FiniteDimensional spin algebra"] --> finiteLattice["SolidState/FiniteLattice"]
    finiteLadder["FiniteLadder"] --> truncation["TruncationDistortion"]
    finiteDifference["FiniteDifference + FiniteMatrix centered stencil"] --> wellConstruction["FiniteMatrix/QuantumMechanics/InfiniteSquareWell<br/>Actual adopted construction"]
    wellConstruction --> wellSpectrum["Same-parent full spectral decomposition"]
    wellSpectrum --> wellRetention["Selected columns, actual retained range and compression"]
    state["State"] --> measurement["Measurement"]
    quantumInfoUpstream["Pinned QuantumInfo"] --> quantumInfo["QuantumInformation"]
    state --> dirac["Dirac"]
    dirac --> rhs["RiggedHilbertSpace"]
    rhs --> testDomain["Operator/TestDomain"]
    testDomain --> selfAdjoint["Operator/SelfAdjoint"]
    physlibSpaceD["Physlib SpaceDQuantumSystem"] --> schrodinger["Operator/Schrodinger"]
    schrodinger --> hydrogen["Operator/Hydrogen"]
    physlibHydrogen["Physlib HydrogenAtom"] --> hydrogen
    physlibAngular["Physlib 3D angular momentum"] --> angularContinuum["AngularMomentum/Continuum"]
    physlibAlphaSpin["PhyslibAlpha spin half and spin orbit"] --> angularSpinOrbit["AngularMomentum/SpinOrbit"]
    finiteSpin["FiniteDimensional Pauli algebra"] --> angularSpinOrbit
    finiteSpin --> finiteSpinDensity["FiniteDimensional/SpinorDensityMatrix"]
    finiteSpinDensity --> spinDensity["QM/SpinDensity continuum lift"]
    physlibSpaceD --> spinDensity
    schrodinger --> continuumQho["HarmonicOscillator/Continuum"]
    physlibQho["Physlib HarmonicOscillator"] --> continuumQho
    legacyQho["Physlib legacy 1D completeness infrastructure"] --> continuumQho
    fourierInjective["QuantumMechanics/Fourier"] --> continuumQho
    continuumQho --> qhoSystem["HarmonicOscillator/QuantumSystem"]
    physlibSystem["Physlib QuantumSystem.mkESA"] --> qhoSystem
    continuumQho --> qhoHilbert["HarmonicOscillator/HilbertBasis"]
    qhoSystem --> qhoHilbert
    qhoHilbert --> qhoCompression["HarmonicOscillator/FiniteSpectralCompression"]
    qhoFiniteLadder["FiniteLadder existing diagonal Hamiltonian"] --> qhoCompression
    qhoCompression --> qhoResidual["HarmonicOscillator/FiniteSpectralResidual"]
    qhoResidual --> qhoCertificate["HarmonicOscillator/FiniteResidualCertificate"]

    variational["DFT/Foundations/Variational"] --> hk["DFT/Foundations/HohenbergKohn"]
    separatedCoordinates["ForMathlib/MeasureTheory/Constructions/Pi"] --> hkShared["DFT/Foundations/SharedEigenstate"]
    physlibSpaceD --> sharedEigenstate["Operator/SharedEigenstate"]
    sharedEigenstate --> hkShared
    variational --> hk1964Potential["DFT/HohenbergKohn1964/DensityPotential"]
    hkShared --> hk1964Potential
    hk1964Potential --> hk1964Functional["DFT/HohenbergKohn1964/DensityFunctional"]
    variational --> constrained["DFT/Foundations/ConstrainedSearch"]
    constrained --> functional["DFT/KohnSham/FunctionalDecomposition"]
    functional --> occupied["DFT/KohnSham/OccupiedOrbitals"]
    occupied --> continuumDensity["DFT/KohnSham/ContinuumDensity"]
    physlibSpaceD --> continuumDensity
    continuumDensity --> localKS["DFT/KohnSham/LocalDensity"]
    localKS --> atomicKS["DFT/KohnSham/AtomicOperator"]
    schrodinger --> atomicKS
    physlibSystem --> atomicKS
    atomicKS --> finiteKS["DFT/KohnSham/FiniteOperator"]
    spinDensity --> continuumSpinDensity["DFT/KohnSham/ContinuumSpinDensity"]
    continuumDensity --> continuumSpinDensity
    orbitalExpansion["QM/FiniteDimensional/OrbitalExpansion"] --> basisDensity["DFT/KohnSham/FiniteBasisDensity"]
    occupied --> basisDensity
    basisDensity --> pawTransform["DFT/PAW/FiniteTransformation"]
    pawTransform --> pawProjector["DFT/PAW/ProjectorAugmentation"]
    pawProjector --> pawFuture["Future overlap specialization and spin bindings"]

    sp3["TetrahedralSp3"] --> sp3star["TetrahedralSp3sStar"]
    sp3 --> factors["TetrahedralStructureFactors"]
    sp3star --> vogl["VoglSp3sStar"]
    factors --> vogl
```

Actual imports remain narrower than this sketch. Root modules must not become catch-all re-export surfaces.
The new shared-eigenstate leaf modules are explicitly imported by `Audit.lean`; existing namespace
initializers are unchanged by that milestone. There is no proved implication from their a.e.
conclusion to the old pointwise, model-wide HK premise without additional physical/model bridges.

The operator-selected `HohenbergKohn1964/` leaves also enter through explicit `Audit.lean` imports;
their [paper-method map](api-maps/hohenberg-kohn-1964.md) records the source and remaining analytic
bindings. They do not rename or replace the older foundations or change namespace initializers.

## SMV and Löwdin source-shaped additions

The source-neutral additions are `Analysis/InnerProductSpace/KyFan.lean` and `Analysis/Matrix/{KyFan,ProjectorDistance,Orthonormalization}.lean` beneath `ProjectKoios/Mathematics/ForMathlib/`. They import Mathlib and same-staging helpers only; the paper adapters are their real outside consumers. [Löwdin](../ProjectKoios/Papers/Lowdin1950/README.md) owns the overlap-correction convention, and [SMV](../ProjectKoios/Papers/SouzaMarzariVanderbilt2001/README.md) owns definitions, spillage, the common-window spectral adaptation and projected-trial initialization. The separate SMV `OuterWindow.lean` adds finite current-window compression and constrained selection for unmixed frozen inputs, reusing the range-constrained extension in generic matrix `KyFan.lean`; it does not implement mixing or physical window authentication. Ten narrow direct Audit imports expose these modules; no package initializer, namespace root or dependency pin changes.

## Promotion

Create a module family only after:

1. selecting an exact declaration;
2. reviewing existing library APIs;
3. confirming ownership and import direction; and
4. adding a manifest entry.

Placeholder directories are not supported APIs.
