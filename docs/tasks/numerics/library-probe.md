# Authorized FloatLib / LeanCert probe — 2026-12-01

Historical follow-up to the [five-library evaluation](library-evaluation.md), authorized for the recommended bounded probes. **Selected compatibility and logical-proof checks passed; neither library was adopted at this probe milestone.** The subsequent [checked dot-product integration](dot-product.md) separately adopts narrow decoder/bound-checker APIs with its own source, dependency and validation records. This original probe is not release, scientific-validation or runtime verification evidence.

## 1. Scope and identities

One private compatibility workspace reused the existing populated Formal/Mathlib/Physlib build state through local paths. Candidate archives were fetched at the already recorded immutable commits, with every materialized file checked against its Git blob identity. No upstream quick-start, update, lint, benchmark or external-calculation script was run. Only the selected Lean build targets, proof probes, axiom inspection and rejection controls were executed.

| Surface | Identity / limit |
|---|---|
| Formal host | HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, dirty working tree; baseline bytes preserved except the explicitly reported documentation edits |
| Owned Lean source | 212 files, tree SHA-256 `000f166747ecc260c54925e5fbaa2ae284d84341d25e642fa6b0e232dc4e7a99` |
| Lean / Lake | Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117`; arm64 macOS |
| Mathlib | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` |
| Physlib / Alpha / QuantumInfo | `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` |
| FloatLib | `main`, `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c`; 2,775 source/archive files verified |
| LeanCert | `main`, `9a8e32901dc4606b6cfc5769fc35a6801a5662a6`; 638 source/archive files verified |
| Production `lean-toolchain` | SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| Production `lake-manifest.json` | SHA-256 `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

All ten shared local dependency checkouts matched the host manifest and had clean tracked/visible-untracked status at preparation. Candidate source bytes were not patched. The temporary path-based manifest is a materialization mechanism, not a floating dependency selection; immutable identity is recorded separately in `source-receipts.json` and the host dependency receipt.

## 2. FloatLib: actual APIs, not a parallel rounding model

Selected entry points compiled unchanged:

```text
FloatLib.Floats.Formats.BinaryInterchange.Analysis.Sterbenz
FloatLib.Floats.Formats.BinaryInterchange.Reduction.Tree
FloatLib.Floats.Formats.IEEE754.Native.Roundoff
FloatLib.Tactic.FloatDecide
```

The private `NumericsProbe.FloatLibBoundary` module also imports the existing `ProjectKoios.BandGauge.Fourier.FiniteAbelian.LatticeLeastSquares` consumer. This tests coexistence with our actual package/Physlib state, not just an otherwise empty Mathlib package.

### Prospective KSD arithmetic contract

The source window is KSD commit `4835e7bf9161729cc8f0537bcc13db083896a6ae`, `python/src/ksdft2effmass/analysis/hopping_diagnostics.py`, `ScalarHoppingBandShapeAnalyzer1D.execute`, lines 312–320. The inspected owner bytes match that commit; the wider checkout remains dirty. No KSD code or calculation was executed or modified.

For integer representatives and real coefficient references, define

$$
 w_m=-(2\pi m)^2,\qquad C=\sum_m w_m c_m.
$$

The scratch lemma `finite_hopping_arithmetic_budget` uses **FloatLib's actual binary64 `Model`**. For stored values $\widehat w_m,\widehat c_m$, supplied pointwise input bounds $|\widehat w_m-w_m|\le\eta_m$, $|\widehat c_m-c_m|\le\epsilon_m$, finite products, and `FiniteEval` for the chosen tree of rounded products, it derives

$$
 |\widehat C-C|\le
 \sum_m\left(
 |\widehat c_m|\eta_m+|w_m|\epsilon_m+
 \operatorname{halfULP}_{64}(\widehat w_m\widehat c_m)\right)
 +E_{\mathrm{add}}(\text{actual tree}).
$$

The hats in this formula denote decoded real values; products/additions on the implementation side are the library's rounded operations. The proof composes `Numerics.mul_error`, `Model.abs_toReal_mul_sub_le`, list error propagation and `Model.ReductionTree.abs_toReal_eval_sub_sum_le`. It does **not** assume the desired output bound. Every intermediate addition remains subject to `FiniteEval`; subnormal terms are not discarded.

This is a **prospective real-component contract**, not an IEEE-equivalent transcription of NumPy's complex multiplication/addition. The following remain open:

- [ ] Actual stored π, integer conversion, square/power and negative-weight construction bounds.
- [ ] Coefficient provenance/representation bounds and array/representative correspondence.
- [ ] Exact initial-zero, complex-operation, scalar-loop and backend schedule correspondence.
- [ ] Runtime finite-intermediate checks/certificates and compiler/CPU behavior.
- [ ] Finite-interpolant derivative identity, omitted-hopping derivative-weighted tail, reciprocal coordinate/unit conversion, nonzero curvature/conditioning and physical mass applicability.

### Closed arithmetic controls

Kernel-checked binary64 controls use $A=2^{53}$:

- `((A + 1) + (-A))` decodes from positive-zero bits.
- `(A + (1 + (-A)))` has the bits of one.
- Both complete trees satisfy `FiniteEval`; the library's combined-budget schedule comparison applies.
- An attempted proof that the first tree has the bits of one is rejected by `float_decide` with **`the statement is false`**.

These demonstrate the real scheduling issue without claiming that NumPy chooses either tree. Sterbenz and native logical-`Float` bridge declarations were compiled and their axioms inspected; no new universal TwoSum theorem or host-FPU conformance claim is made.

## 3. LeanCert: narrow kernel-only bound/checker profile

Only `LeanCert.API.Bounds` and `LeanCert.Tactic.Verification` were selected. The latter is exercised as a **white-box verification test**, using the upstream internal `leancert_verify_cert` helper; it is not proposed as our downstream public interface. File-local trust is explicitly `"kernel"`. The public `leancert` router, root umbrella, optimization, root-finding and integration profiles were **not** qualified by these probes.

Passed checks:

- [x] Programmatic reciprocal certificate and soundness transfer: $\forall c\in[1,2],\;1/2\le c^{-1}\le1$.
- [x] Programmatic logarithm certificate and soundness transfer: $\forall x\in[1,2],\;\log x\le1$.
- [x] A proposed reciprocal upper bound of $1/4$ is false and its certificate is rejected.
- [x] A reciprocal box crossing zero is rejected by both Boolean and structured checked interfaces; no totalized-inverse interpretation is mistaken for domain validity.
- [x] An explicitly unsupported Affine checked-gradient backend request returns an error.
- [x] A deliberately opaque Boolean check returns typed `kernelFailure` in kernel mode, rather than falling back to native verification. The control introduces no proof of that opaque check.

The reciprocal window is relevant to inverse-curvature conditioning **if a real curvature is separately proved to lie in that interval**. It does not supply such an enclosure for KSD data, physical units, ℏ, a spectral gap or any material. No runtime certificate was produced.

## 4. Targeted build, axiom and generated-state evidence

| Command / profile | Result |
|---|---|
| Four FloatLib entry targets | exit 0; 5,113 Lake jobs; 13:00:42Z–13:09:46Z |
| Two LeanCert entry targets | exit 0; 5,905 Lake jobs; 13:11:33Z–13:12:38Z |
| `LEAN_NUM_THREADS=1 lake --no-cache --wfail --dir <probe> build NumericsProbe` | exit 0; 7,669 Lake jobs; 13:28:39Z–13:29:11Z; no warnings |
| Critical named `#print axioms` reports | 27 reports: 26 standard-only, one axiom-free |
| Extended loaded-profile logical axiom audit | 14,651 declarations across 447 FloatLib, 32 LeanCert and three probe modules; only standard axioms |
| False FloatLib / false LeanCert proof commands | both exit 1 with their expected rejection diagnostics; no accepted artifact |

The final loaded-profile audit covers 11,425 FloatLib, 3,163 LeanCert and 63 probe declarations, including 665 visible private declarations and transitive axiom dependencies of private helpers. Of those declarations, 6,437 have no axioms and 8,214 use only some of `propext`, `Classical.choice`, `Quot.sound`. Neither `sorryAx` nor native-evaluation axioms occur in that profile. `CertifiedBounds.Li2` and `NativeFPU.Unchecked` are absent.

The audit uses pinned Lean's transitive axiom metadata; an imported theorem's stripped `axiomInfo` interface is not misclassified as a new assumed axiom. It does not force `import all` or claim to inspect unused private declarations/unimported modules. The source inventory and the actual loaded environment are different scopes, not competing whole-library coverage counts.

The profile includes 60 compiler-equality declarations and 48 `implemented_by` entries: 47 `ctorIdx`/`ctorIdx._impl` name pairs and one FloatLib posit-decoder replacement. Their inventory and logical axiom checks do **not** verify generated machine code or complete the replacement/provenance audit. Compilation timing is validation metadata, not a performance benchmark. Development diagnostics, including the corrected module/metadata/typing mistakes in the probes, are retained separately and are not accepted proof evidence.

This is an **affected-target compatibility/proof experiment**, not a repository-wide Formal build or either candidate's complete test suite. The earlier Formal-wide build remains separate evidence for the unchanged production Lean tree. No `.lake` state was deleted/rematerialized and no `lake update`, toolchain migration, production dependency change, owner mutation, Git protected action, scientific calculation, publication or release occurred.

## 5. Bounded review and remaining adoption gates

**Probe review outcome: `NO_BLOCKING_FINDINGS`. Operator request: `NONE`.** This is bounded author review, not independent or human/scientific acceptance. Production adoption is still not complete.

- **`SAFE_TO_DEFER` — runtime/physical correspondence remains open.** The hypotheses and exclusions above are explicit; revisit before calling the KSD analyzer verified or integrating its runtime refinement. Do not turn the scratch bounds into a certificate that arbitrary Python outputs meet.
- **`SAFE_TO_DEFER` — per-file/transitive licences, compiler replacements and the minimal production import/API choice remain to be qualified.** Root MIT/Apache-2.0 metadata is not that audit; revisit before dependency integration/distribution. Avoid importing the diagnostic native/posit surface into a real consumer unless it is actually needed.
- **`SAFE_TO_DEFER` — overlap between the two libraries' enclosure facilities has not been evaluated for a selected production contract.** Revisit before adding a second dependency merely for a tactic.

Recommendation: reuse FloatLib's qualified arithmetic/reduction APIs rather than develop a parallel format universe; keep LeanCert's checked bounds as a separately qualified optional profile. A production integration milestone still needs the exact import/API choice, licence/provenance review, source/runtime crosswalk, complete declaration/dossier treatment and the dependency-change full-build gate. No production adoption or broader package rewrite is silently bundled into this probe.

## 6. Local evidence locator

Artifacts are retained locally, not as generated repository files:

```text
/private/tmp/projectkoios-numerics-candidates.qzzqoYOj/probe/
  source-receipts.json, dependency-before.json, formal-before.json
  lakefile.lean, lake-manifest.json, lean-toolchain
  NumericsProbe.lean, NumericsProbe/{FloatLibBoundary,LeanCertBoundary}.lean
  tests/{FalseFloatLib,FalseLeanCert,ImportAxiomAudit}.lean
  final-probes-build.log, final-probes-build-result.txt
  final-import-axiom-audit.{log,json}, negative-controls.json
  validation.json, evidence-hashes.json
```

This temporary locator is not a durable publication archive or a fresh-machine reproducibility claim. The immutable upstream identities, exact probe statement, scope and limits above remain in this repository; local receipts retain the full scratch sources and command evidence.
