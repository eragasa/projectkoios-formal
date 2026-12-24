# Certificate vocabulary

A certificate is identified by its checker and conclusion.

## Classes

Each class has a distinct conclusion.

| Class | Current status | Boundary |
|---|---|---|
| Dependency lock | available | identifies revisions; does not prove suitability |
| Source snapshot | available in `audit/source-audit.md` | identifies bytes; does not transfer ownership |
| Build record | commands documented | proves compilation only |
| Theorem inventory | available in `theorem-manifest.md` | planned entries are not theorems |
| Axiom report | available for named declarations | covers only named declarations |
| Publication crosswalk | available | does not prove mapped source claims |
| Rank-two scalar checkers | implemented | no runtime parser or publication-data binding |
| Finite Pareto checks | implemented | no external table or coverage binding |
| Exact-data oscillator residual checker | implemented; synthetic fixtures kernel-checked | normalized residual and retained-energy tolerance `sqrt (B/S)` conditional on separately proved physical-scale enclosure; no runtime parser, float/solver-data binding, enclosure producer, or gap checker |
| Three-way interval decisions | implemented | no parser, enclosure-production, or external inventory binding |
| Binary64 word-level dot-product checker | implemented; synthetic cases kernel-checked | FloatLib finite decode, LeanCert checked exact-dot error, C-int32/index64 strided-view arithmetic; no original-byte/native-buffer/parser/runtime-output authentication or scientific-vector binding |
| Binary64 word-level spectral-clipping checker | implemented; synthetic kernel controls | exact rational Gram/budget checks prove PSD and closeness to the positive spectral part; no foreign-call or buffer provenance |
| Packed spectral-clipping boundary | implemented; weighted Gram proposals are independently checked | exact dense square byte layout/extent and unchanged delivered output bytes; no owner-runtime authentication |
| Synthetic native spectral-clipping pilot | isolated historical capture/replay, opt-in only | fixed 2×2 call and source-qualified [Higham history](audit/higham-isolated-history.md); no integration-time solver run, production backend adoption or universal conformance proof |
| Wannier exact-root initialization checker | implemented; synthetic logical-word controls kernel-checked | recomputed projection, exact root and positive floor, squared Frobenius error to the specific trial-selected frame; no byte/caller authentication |
| Wannier approximate-root initialization checker | implemented; synthetic logical-word controls kernel-checked | independent positive overlap floor, two residual enclosures and fixed combined budget; no rank fallback or floating-point algorithm guarantee |
| Frozen-window selector-output checker | implemented; pure controls and two bounded local synthetic returns kernel-checked | exact selected range/projector and rank, raw Gram defect and dual-score budget; no raw exact-isometry, numerical-gap uniqueness, producer authentication or scientific claim |
| Evidence acceptance contract | specified as `PKF-BG-EVIDENCE-CONTRACT/1` | not a production schema or artifact |
| Exact direct-matrix synthetic pilot | source-neutral [v1 and v2 schemas](../specification/certificates/exact-direct-matrix/index.md) independently reviewed, corrected, focused-rereviewed, and frozen; v1 retained only and v2 unimplemented | exact rational Hermitian-pair fixtures only; no owner or runtime evidence |
| Exact analytic source certificate | one Paper A construction | not runtime or material evidence |
| Runtime scientific certificate | none | requires retained exact data and a bound checker result |

## Lifecycle

A concrete certificate progresses through:

1. proposed;
2. specified;
3. implemented;
4. checked; and
5. crosswalked.

Only checked and crosswalked states support claims about a particular certificate. Neither state implies scientific acceptance beyond the encoded conclusion.

## Current state

Reusable infrastructure exists without a runtime publication binding.

- Rank-two, finite-Pareto, and three-way interval-decision checkers are reusable infrastructure.
- Threshold overlap remains unresolved; it is not a decisive acceptance or rejection.
- Paper A has one exact analytic construction encoded directly in Lean.
- No runtime publication package or parser binding exists.
- Oscillator finite/continuum residual transport, retained-level proximity for unit coefficients,
  and positive-gap orthogonal-component bounds are proved analytic implications for the exact
  retained matrix. Those lemmas alone do not check numerical residual reports or gap data.
- `HarmonicOscillator/FiniteResidualCertificate.lean` now checks exact rational real/imaginary
  coefficient data, ordered scale endpoints, computed positive mass `S`, and a conservative endpoint
  squared-residual budget against `B`. Acceptance plus a separately proved enclosure of actual
  `ℏω₀` guarantees a unit normalized continuum image, residual at most `sqrt (B/S)`, and proximity
  to some retained exact energy. Acceptance alone does not establish that enclosure or physical-model
  compatibility. The synthetic accepted/rejected fixtures use `decide +kernel`, not native computation
  as logical evidence. No runtime parser, floating-point ingestion, solver-data binding, enclosure
  producer, or gap checker is implemented; this does not implement the general direct-matrix schemas.
- `Numerics/Certificates/DotProduct.lean` and its non-Audit `Numerics/Blas/DotProduct.lean` consumer check finite canonical binary64 words, an explicit absolute tolerance and positive-stride arithmetic views. Acceptance proves the exact Mathlib dot-product error bound; selected-word extraction is proved in bounds and never uses a default zero. The checker reuses FloatLib decoding and LeanCert's public bound API, not an assumed BLAS roundoff budget or schedule. Native FFI remains disabled; supplied words are not yet authenticated original bytes or a particular runtime call. Synthetic kernel controls and this logical checker do not increase the runtime scientific-certificate count. See [the bounded scope](tasks/numerics/dot-product.md).
- [`Numerics/Certificates/PositivePart.lean`](../ProjectKoios/Numerics/Certificates/PositivePart.lean) checks actual supplied complex words, an exact rational Gram witness for the candidate, a PSD auxiliary witness and a squared Frobenius budget against the input's exact spectral positive part. Acceptance can fail for a useful floating-point output; it does not verify an eigensolver or merely select an arbitrary operator-norm minimizer. The [packed boundary](../ProjectKoios/Numerics/Certificates/PositivePartSnapshot.lean) checks layout/extent and returns the same supplied output bytes on acceptance.
- The [clipping handoff](tasks/numerics/spectral-clipping.md) and [opt-in native pilot](../tests/native/positive-part/README.md) retain their exact boundary and isolated execution history. The read-only owner probe constructs separate test-only clipping candidates after observing NumPy; it is not an owner production endpoint. [AUD-VAL-228](audit/trusted-base-audit.md#aud-val-228) distinguishes fresh integrated pure checking from historical foreign/owner observations; no runtime scientific certificate is added.
- [`Numerics/Certificates/SMVInitialization.lean`](../ProjectKoios/Numerics/Certificates/SMVInitialization.lean) checks logical complex binary64 matrices for an outer frame, ordered trials, candidate and root. It rejects a sign flip even when the candidate projector is unchanged. The approximate-root check independently verifies overlap positivity and charges the square residual, rejecting a wrong frame with zero reconstruction residual at the fixed combined budget. The [checker boundary](architecture/lean/ProjectKoios/Numerics/Certificates/SMVInitialization.md) and [historical pilot qualification](audit/wannier-isolated-history.md#wannier-val-205) distinguish supplied words from runtime authentication; no numerical call is rerun or scientific certificate added.
- [`Numerics/Certificates/FrozenSelection.lean`](../ProjectKoios/Numerics/Certificates/FrozenSelection.lean) recomputes a frozen score from decoded inputs, verifies an exact projector onto the actual returned-column range, and checks both a raw Gram-defect budget and a combined dual-score budget. It uses the generic projector trace bounds rather than trusting numerical eigenpairs. [The opt-in engineering pilot](../tests/native/frozen-selection/README.md) captures gapped and tied rank-three returns from the existing external selector; private captures are not retained as publication or scientific evidence. Tied optimizers may differ, and a nonexact raw Gram is not promoted to an exact orthonormal frame. [AUD-VAL-239](audit/trusted-base-audit.md#aud-val-239) separates the local capture, kernel replay, source identity and remaining runtime/physical obligations. The runtime scientific-certificate count remains zero.
- Generated builds, large numerical outputs, caches, and private source artifacts are not retained here.
- Any future retained package must satisfy `docs/BandGauge/publication-evidence-contract.md`.
