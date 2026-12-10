# Source audit

This inventory routes provenance questions to stable audit records. Detailed records identify
immutable revisions where available, exact source paths or publication locators, byte hashes,
dirty-state limits, and authority boundaries. They do not transfer source ownership, proof status,
scientific validity, or publication authority.

## Record contract

Every detailed record has a stable `AUD-SRC-*` identifier, status, source class, and authority
boundary. The record body supplies the applicable repository or publication identity, revision,
paths or locators, byte hashes, access mode, dirty-state limitation, Formal use, and nonclaims.
Fields that do not apply to a literature or internal record are intentionally absent rather than
invented.

Status meanings:

- `current`: active provenance evidence at the identity and limitations stated in the record;
- `candidate`: inspected for possible future use but not adopted as authority;
- `provisional`: useful crosswalk evidence whose identity or byte immutability is insufficient for a
  release or publication claim; and
- `internal`: source-neutral derivation recorded without a new external source claim; this does not assert mathematical originality or absence of prior literature.

Use the declaration manifest for theorem status and the publication crosswalk for publication-facing
claim correspondence. A source record alone establishes neither.

## Record inventory

| Record | Status | Source class | Detailed record |
|---|---|---|---|
| `AUD-SRC-001` — External literature candidate: noncollinear spin-density matrices | `candidate` | Literature and primary-source inspection | [`source-literature.md`](source-literature.md#aud-src-001) |
| `AUD-SRC-002` — Ragasa publication suite final inspected identity | `current` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-002) |
| `AUD-SRC-003` — Ragasa publication suite later attribution reinspection | `current` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-003) |
| `AUD-SRC-004` — Ragasa publication suite inspected files and final-byte SHA-256 | `current` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-004) |
| `AUD-SRC-005` — Ragasa2026b projection-source reconciliation reinspection | `current` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-005) |
| `AUD-SRC-006` — Ragasa Paper 3 protocol planning inspection | `current` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-006) |
| `AUD-SRC-007` — Periodic1D Architecture v3 centered-even convention inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-007) |
| `AUD-SRC-008` — KSD 2-D/3-D complete metric-shell protocol inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-008) |
| `AUD-SRC-009` — Rank-two unitary-conjugation band-invariance statement selection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-009) |
| `AUD-SRC-010` — Normalized product-torus factorization statement selection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-010) |
| `AUD-SRC-011` — Zeroth-Bessel integral proof provenance and local-port selection | `current` | Library or internal proof provenance | [`source-library-provenance.md`](source-library-provenance.md#aud-src-011) |
| `AUD-SRC-012` — Harmonic-oscillator computational crosswalk inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-012) |
| `AUD-SRC-013` — PIAB1D computational crosswalk inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-013) |
| `AUD-SRC-014` — Symbolic finite-barrier scope | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-014) |
| `AUD-SRC-015` — PhysKit FCC--Bain coordinate-bridge inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-015) |
| `AUD-SRC-016` — Calculation-support and finite-folding inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-016) |
| `AUD-SRC-017` — Tetrahedral `sp³s⋆` algebra inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-017) |
| `AUD-SRC-018` — Rank-one analytical-oracle inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-018) |
| `AUD-SRC-019` — Finite periodic gauge-loop inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-019) |
| `AUD-SRC-020` — Complex-unitary right-Procrustes inspection | `current` | Literature and primary-source inspection | [`source-literature.md`](source-literature.md#aud-src-020) |
| `AUD-SRC-021` — Finite Fourier least-squares motivation | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-021) |
| `AUD-SRC-022` — Finite periodic-lattice matrix least-squares applicability | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-022) |
| `AUD-SRC-023` — Finite periodic-lattice onsite/nononsite power partition | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-023) |
| `AUD-SRC-024` — Provisional Periodic2D/3D rank-N analytic-parent crosswalk | `provisional` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-024) |
| `AUD-SRC-025` — Provisional Periodic2D/3D rank-N exact gauge-construction crosswalk | `provisional` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-025) |
| `AUD-SRC-026` — Source-neutral integer lattice radius bridge | `internal` | Library or internal proof provenance | [`source-library-provenance.md`](source-library-provenance.md#aud-src-026) |
| `AUD-SRC-027` — KSD five-stage matrix/frame binding lifecycle source | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-027) |
| `AUD-SRC-028` — KSD mathematical implementation backlog inspection | `current` | Owner-repository or computational-contract inspection | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-028) |
| `AUD-SRC-029` — Provisional Chapter 9 conjugate-linear coordinate-algebra inspection | `provisional` | Publication/manuscript inspection | [`source-publications.md`](source-publications.md#aud-src-029) |
| `AUD-SRC-030` — Scalar DFT and PAW primary-source acquisition | `provisional` | Literature and primary-source inspection | [`source-literature.md`](source-literature.md#aud-src-030) |
| `AUD-SRC-036` — Garrigue corrected scalar-UCP assumption and library map | `provisional` | Literature and pinned-library inspection | [`source-literature.md`](source-literature.md#aud-src-036) |
| `AUD-SRC-037` — Sobolev/Laplacian compatibility and promotion-shaped localization | `internal` | Library or internal proof provenance | [`source-library-provenance.md`](source-library-provenance.md#aud-src-037) |
| `AUD-SRC-038` — Ordinary weak-local Sobolev and guarded Schrödinger localization | `internal` | Library or internal proof provenance | [`source-library-provenance.md`](source-library-provenance.md#aud-src-038) |
| `AUD-SRC-039` — Garrigue weighted-finiteness analytic slice | `internal` | Generic integral derivation and source-facing adaptation | [`source-library-provenance.md`](source-library-provenance.md#aud-src-039) |
| `AUD-SRC-040` — Garrigue opening weighted-finiteness equivalence | `internal` | Tonelli/inverse-moment derivation and source-facing converse | [`source-library-provenance.md`](source-library-provenance.md#aud-src-040) |
| `AUD-SRC-041` — first-order approximation and guarded form preparation | `internal` | actual H¹ smooth approximation, strict quantitative cutoffs, guarded potential-form closure and difference-mass convergence; weak testing and local energy remain open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-041) |
| `AUD-SRC-042` — weak-local first-derivative cutoff bridge | `internal` | actual local L² first weak derivatives give cutoff global Bessel H¹ through guarded real/complex test reflection; no H² or global L² premise on the generic original function | [`source-library-provenance.md`](source-library-provenance.md#aud-src-042) |
| `AUD-SRC-043` — actual complex potential pairing | `internal` | weighted Cauchy–Schwarz and difference-mass pairing convergence on arbitrary measures; actual original-function H¹ bindings on B1, with weak equation testing still open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-043) |
| `AUD-SRC-044` — Mathlib-shaped generic helper path alignment | `internal` | reviewed subject-file placement and path-only migration of ball-mass, inverse-moment and finite-product helpers; no declaration or mathematical change | [`source-library-provenance.md`](source-library-provenance.md#aud-src-044) |
| `AUD-SRC-045` — admissible cutoff testing in the first-order weak formulation | `internal` | actual a.e. weak products, continuous integrable residual, density extension, auxiliary cutoff and local basis realizations yield the η²ψ test without global-L²/H² strengthening; energy and alternate encoding compatibility remain separate | [`source-library-provenance.md`](source-library-provenance.md#aud-src-045) |
| `AUD-SRC-046` — Garrigue's cited UCP proof sources and version crosswalk | `candidate` | bounded literature intake: Georgescu scans and sequel variants spot-checked; de Figueiredo–Gossez/Reed–Simon proof access and source discrepancies remain open; no new Lean theorem | [`source-literature.md`](source-literature.md#aud-src-046) |
| `AUD-SRC-047` — Operator-supplied UCP proof sources and inspected mechanisms | `candidate` | original Proposition 3/proof and Reed–Simon XIII.57/XIII.63 inspected; access request resolved, explicit assumption/adaptation obligations retained; no new Lean theorem | [`source-literature.md`](source-literature.md#aud-src-047) |
| `AUD-SRC-048` — Exact weak real energy and Garrigue local gradient control | `internal` | native H¹ Green, local cutoff corrections and ordinary square-Laplacian algebra yield exact real energy and a radius-uniform Caccioppoli estimate; explicit mass guard, no global-H¹/H² strengthening; all-three-library fit recorded; derivative flatness and UCP remain open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-048) |
| `AUD-SRC-049` — First-derivative infinite-order mass decay | `internal` | proved local gradient-energy estimate and native real-power k+2 shift yield all real mass-decay orders on a half-unit neighborhood; ordinary local functions, no new carrier/global-L² premise; alternate equation compatibility and UCP remain separate | [`source-library-provenance.md`](source-library-provenance.md#aud-src-049) |
| `AUD-SRC-050` — Critical Sobolev on actual H¹ local cutoffs | `internal` | native smooth GNS, basis derivative comparison and guarded Fatou give actual H¹ Lq/power integrability and the local kinetic correction; n > 2, no original global regularity or zero trace; Proposition 2.1 still open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-050) |
| `AUD-SRC-051` — Cutoff kinetic control and a.e. zero-set Hölder | `internal` | exact signed-correction cancellation gives uniform actual-cutoff kinetic control; native finite-set Lq comparison and a.e. zero-set removal give the critical doubled-ball mass bound for n > 2; density/translation/iteration still open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-051) |
| `AUD-SRC-052` — Haar volume, fixed density point and origin mass contraction | `internal` | native closed-ball scaling/density and guarded real ratios give relative-volume control and every positive origin mass contraction; actual selected-point PDE/form translation and finite dyadic decay remain open | [`source-library-provenance.md`](source-library-provenance.md#aud-src-052) |
| `AUD-SRC-053` — Centered norm mass, finite dyadic proof and selected scalar reduction | `internal` | thirteen new supporting lemmas and one principal real-V, n>2 positive-measure-to-all-order-mass theorem under the explicit first-order weak interface; one fixed point, constructed q, actual terminal mass and original coordinates; norm-valued core is spinor-ready, not a coupled SOC/UCP/HK proof | [`source-library-provenance.md`](source-library-provenance.md#aud-src-053) |
| `AUD-SRC-054` — Actual weak-local H² derivative-mass transfer | `internal` | three constructions / 31 supporting lemmas; actual same-state cutoff, simultaneous H² approximation, signed form closure, Green interpolation and positive absorption; selected corrected-v7 Lemma 2.2(ii), with disclosed gradient-route and coefficient-eight adaptations; no UCP/physical HK/SOC endpoint | [`source-library-provenance.md`](source-library-provenance.md#aud-src-054) |
| `AUD-SRC-055` — Selected SciLean/LeanBLAS source-only FFI | `current` | immutable, attributed buffer and dot/matrix-product interfaces; Lean 4.36 visibility/native-helper adaptations; no arbitrary proof assumptions, AD adoption, linked backend or correctness refinement | [`source-library-provenance.md`](source-library-provenance.md#aud-src-055) |
| `AUD-SRC-056` — Checked binary64 word-level dot product | `current` | selected pinned FloatLib finite decode, LeanCert public bounds and Mathlib dot product; local acceptance soundness and strided-view arithmetic proofs; no authenticated runtime or physical-vector binding | [`source-library-provenance.md`](source-library-provenance.md#aud-src-056) |
| `AUD-SRC-057` — Selected M1 curvature retained-data gate | `current` | read-only three-term case selection, matching package seals, absent computed-weight/complex-output trace and documented historical source-correlation defect; actual-case certificate remains blocked | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-057) |
| `AUD-SRC-058` — Adopted scalar Bloch/chain curvature | `current` | existing Alpha reciprocal/hopping symbol derivatives, distinct real projection/Hermitian reality, explicit coordinate scaling and actual core/Alpha finite-chain consumer; no runtime or physical-data claim | [`source-library-provenance.md`](source-library-provenance.md#aud-src-058) |
| `AUD-SRC-059` — Finite curvature truncation and KSD inventory | `current` | finite same-coefficient nested-support bound, actual ordered source/range-mask binding and fixed M1 integer labels; coefficients stay exact parameters, not authenticated runtime bytes | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-059) |
| `AUD-SRC-060` — Mathlib operator-reduction reuse | `current` | 21 native API checks, coordinate/adjoint composition and two direct native Hermiticity proof reuses; no new proposition, norm/projection framework, mathematical-originality or completed literature-reading claim | [`source-library-provenance.md`](source-library-provenance.md#aud-src-060) |
| `AUD-SRC-061` — Semantic retained-state frame and coordinate binding | `current` | inspected working-model state/subspace/storage distinction; native isometric state synthesis with exact selected-range binding and compatible matrix representation; no source-selection, runtime, completed book-reading or novelty claim | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-061) |
| `AUD-SRC-062` — Additive native-basis interoperability and intrinsic matrix elements | `current` | native basis conversions preserve states and round-trip; retained dimension evidence; general intrinsic entries with preserved finite specialization and an existing BandGauge consumer; no old proposition/ID removed or scientific acceptance inferred | [`source-library-provenance.md`](source-library-provenance.md#aud-src-062) |
| `AUD-SRC-063` — SMV source equations and finite subspace selection | `current` | bounded pp. 2–5 inspection; normalized-coordinate and finite-frame adaptations, original common-window theorem plus unmixed current-window constrained extension, exact initialization; no physical/runtime acceptance | [`source-literature.md`](source-literature.md#aud-src-063) |
| `AUD-SRC-064` — Löwdin overlap correction and symmetric orthonormalization | `current` | immutable local-scan pp. 365/367; exact source numbering, positive-Gram coordinate adaptation and reader-derived reconstruction; rights unassessed, series/physics unproved | [`source-literature.md`](source-literature.md#aud-src-064) |
| `AUD-SRC-065` — Retained-frame right gauge and common-subspace uniqueness | `current` | dirty working-byte Definition 8.2; native matrix-free right action, range preservation and unique common-subspace gauge without finite ambient dimension; finite representation gives $V\mapsto VG$ and $G=V^\dagger W$; no Bloch/sewing/Procrustes/electromagnetic or runtime claim | [`source-owner-repositories.md`](source-owner-repositories.md#aud-src-065) |

## Maintenance

- Add a new record ID; never recycle an existing ID.
- Preserve superseded records and mark them `historical` rather than silently rewriting their byte
  identity.
- Refresh provisional records against immutable owner commits before release or publication use.
- Keep detailed validation commands and build results in `trusted-base-audit.md` or
  `validation-history.md`, not in this provenance inventory.
