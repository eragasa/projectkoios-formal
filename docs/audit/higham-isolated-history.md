# Isolated Higham candidate validation history

This is the source-qualified projection routed by [AUD-HIST-007](validation-history.md#aud-hist-007), not current-main validation. The records below came from `/Users/eugene/repos/projectkoios-formal-higham1986`, branch `work/higham1986-completion`, committed base `e64189e15e2c2387b11350015b404b06cf20a669` plus the exact dirty inventory preserved on 2026-12-18. Every `AUD-VAL-194`–`199` spelling in these sections denotes that **Higham candidate's** record, not the distinct canonical finite-well record on main. “Current”, host observations and execution statements refer only to the original recorded scope.

The original file and dirty patch are preserved in `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/`; the source-file SHA-256 is `5c1911b4fe6b0d8510d88492fc85e187e000c0b1f63331dff5851ee08086dbdf`. The projected headings/anchors and local references are qualified to prevent collisions; original candidate/receipt bytes are not rewritten. Source `AUD-SRC-066` in this candidate maps to the preserved Higham observation now recorded as [AUD-SRC-074](source-literature.md#aud-src-074). New integrated evidence is [AUD-VAL-228](trusted-base-audit.md#aud-val-228). No foreign solver, owner calculation or old recorded packet comparison was rerun merely by importing this history.

<a id="higham-val-194"></a>

## Original Higham candidate `AUD-VAL-194` — Higham's Hermitian polar factor and the nearest positive semidefinite matrix

Scope: [`AUD-SRC-066`](source-literature.md#aud-src-074), the then-named reusable `NearestPosSemidefinite.lean` module (superseded by the order-layer split in [`AUD-VAL-195`](#higham-val-195)), the §2.3 adapter `HermitianPolarFactor.lean`, and their [proof companion](../../proofs/Papers/Higham1986/HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite.tex). This supplies only Lemma 2.4's exact finite-matrix claims, not an algorithm, minimizer uniqueness, a computed-error bound, or full-paper coverage.

Identity: isolated `work/higham1986-completion`, base `e64189e15e2c2387b11350015b404b06cf20a669`, 235 owned Lean files with sorted path/file-hash digest `7820fc1d5fb7da96d5ef7a358fc9aff98efe12704611f522f8dced4aaa0aca38`. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Toolchain and manifest SHA-256 remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. The populated build state was cloned into the concurrent worktree; no update, repin or rematerialization was used.

| Check | Evidence and limits |
|---|---|
| Strict adapter build | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.Papers.Higham1986.HermitianPolarFactor` passed, 6,379 jobs, including the reusable leaf. |
| Affected audit target | `LEAN_NUM_THREADS=1 lake --no-cache build ProjectKoios.Audit` passed, 9,736 jobs; 23 known warnings from unchanged modules. This is not a full default-target build. |
| Trust and controls | `scripts/audit.sh`, immutable pin inspection, and the five exact controls in `tests/lean/HighamHermitianPolarFactor.lean` passed. The six new named reports use only `propext`, `Classical.choice`, and `Quot.sound`; 1,838 proved rows / 1,858 reports in all. |
| Documentation and lint | Both module-scoped declaration lint runs reported zero errors; four source and architecture Mermaid diagrams rendered. All 416 dossier entries resolve to 111 owners; no whole-compendium render. The three-page individual dossier rendered cleanly; an incorrect literal theorem number was replaced by a checked cross-reference during visual review. |

Private evidence: `/private/tmp/projectkoios-higham1986-completion.TWROwQ/`. Affected-build log SHA-256 `2bf7bf3dba5748bf1d63688ae8bfe486ea84f6fac4c59520259940d07127febc`; audit log SHA-256 `abc259f32d5d75add8e24a7eaaf55b661080f46d3f138179026b9a8546685dea`; final dossier PDF SHA-256 `b9ea500e979ea1cc8bf626bb232046881f1c2e348e98dea40f3958e65e7b65ab`. The prior full-build evidence is reused only under unchanged toolchain and pin identities. This is AI-assisted bounded author validation, not independent review, scientific acceptance or publication. No commit, push, integration into shared main, or mutation of another worktree's source was performed.

<a id="higham-val-195"></a>

## Original Higham candidate `AUD-VAL-195` — Higham order-layer split and exact clipping word checker

Scope: retain all six matrix/Higham propositions of `AUD-VAL-194`. The matrix specialization now lives in `Analysis/Matrix/Order.lean` and reuses an ordered C⋆-algebra proof. The separate clipping-error bound and word checker concern a squared Frobenius budget on supplied data, not a new source theorem. Native FFI remains unbound; no foreign solve, buffer provenance, external output, or scientific certificate is claimed. Alternative shift and Newton work are [proposals](../proposed_proofs/higham-numerical-certification.md).

Identity: isolated `work/higham1986-completion` at base `e64189e15e2c2387b11350015b404b06cf20a669`, 238 owned Lean files (`ProjectKoios.lean` and `ProjectKoios/**/*.lean`), sorted path/file-hash digest `e323bff68b4abbfc6df27c944bfe6e054d4a45591175f3aa65e206508621fe4a`. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`); Lake `5.0.0-src+611c117`. `lean-toolchain` and `lake-manifest.json` SHA-256 remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. Pin check passes for all twelve revisions; no update or rematerialization.

| Check | Evidence and limits |
|---|---|
| Strict changed cone | `lake --no-cache --wfail build ProjectKoios.Numerics.Certificates.PositivePart ProjectKoios.Papers.Higham1986.HermitianPolarFactor` passed, 6,645 jobs. |
| Affected audit target | `lake --no-cache build ProjectKoios.Audit` passed, 9,746 jobs, 23 warnings from unchanged modules. No full default-target build of this tree. |
| Tests and trust | `scripts/audit.sh` passed, 1,843 proved rows / 1,863 named reports. The three order results and two new clipping results report only `propext`, `Classical.choice`, and `Quot.sound`. All five existing source controls and ten clipping exercises passed. The latter distinguish clipping from an optimal but different uniform shift, test an insufficient budget and reject bad Hermitian data, a corrupt output, NaN and an oversized word. These are synthetic input/output words, not native execution evidence. |
| Documentation | Five scoped `#lint` runs passed; seven changed order and clipping Mermaid diagrams rendered. No whole-compendium render. |

Private receipts: `/private/tmp/projectkoios-higham-lem24-audit.8csTBX/`. Affected log SHA-256 `849666601aaddb3dd0470e0b2a28b2765f75ec7767b2d38cd9f3633fdeee3c3d`; audit log SHA-256 `091a51fb880850f895de570365d8a0e70493caf6c6123df5e79acc86ea9a270c`. This is bounded author validation, not independent acceptance. No commit, push, dependency change, runtime call, or mutation of owner or shared-main source.

<a id="higham-val-196"></a>

## Original Higham candidate `AUD-VAL-196` — Synthetic native clipping call and kernel replay

Scope: [opt-in 2×2 pilot](../../tests/native/positive-part/README.md) in isolated `work/higham1986-completion`, base `e64189e15e2c2387b11350015b404b06cf20a669`. Production Lean declarations, including Lemma 2.4, and all dependency files are byte-identical to `AUD-VAL-195`; only test-local adapter code and audit/documentation were added. The same 238-file owned Lean digest and toolchain/manifest identities apply. No repository-wide rebuild is asserted. The native binding is test-local, not the vendored dot-product path or an adopted numerics backend.

Native setup: macOS arm64 26.5.1 (`25F80`), Apple Clang 21.0.0 (`clang-2100.1.1.101`), Lean 4.36.0, preinstalled LP64 OpenBLAS 0.3.33, `LAPACKE_zheev`; OpenBLAS dylib SHA-256 `dbd757cdfffbff1dc72fbf34983e89d5710933d04783f950441a57522fbf769d`. The generated native wrapper for the Lean declaration was inspected for its actual C signature; the final shim takes the single borrowed byte-array argument. The shim and generated wrapper are built outside the checkout. No dependency pin, package configuration, owner repository, scientific input or runtime owner was changed.

Validation: `TMPDIR=/private/tmp LEAN_NUM_THREADS=1 bash tests/native/positive-part/run.sh` passed the strict checker build (6,433 jobs), native compilation with warnings as errors, byte equality checks, and five `decide +kernel` replay cases with no native library loaded for replay. `ClipPilot.verify_sound` reports only `propext`, `Classical.choice`, and `Quot.sound`. Pin and audit coverage checks passed unchanged. No fallback reconstruction is used after checking.

| Capture | Result |
|---|---|
| Diagonal matrix | Exact clipped output accepted at zero budget; one altered word and a conflicting layout tag each rejected. Delivered and returned SHA-256 both `36e58a1a4bf0670ea085c960baff4db74e811ead7eeb85c80d90d3d6d52170c4`. |
| Complex coupled matrix | Exact fixture witness rejected. A fixture-specific rational Gram witness accepted the same actual returned bytes at squared Frobenius budget $2^{-100}$. Delivered and returned SHA-256 both `56506fa3ef62037a127ab75695b5c9539df4723f8604c887235428e9adb40a36`. |

Private receipts: `/private/tmp/koios-clip-ffi.q1v37r/`; `Replay.lean` SHA-256 `71f5e849f105ccc09a32d732d7856d94fe3a635cba8fd7fc82d30dc8d88b81d9`. The pure theorem checks the retained bytes. Their association with the executed call relies on the tested shim/runtime/compiler/loader boundary and receipt capture, not an axiom or a general proof of native conformance. No generic witness producer, authenticated production caller, LAPACK correctness claim, scientific acceptance, or publication is asserted. No commit or push.

<a id="higham-val-197"></a>

## Original Higham candidate `AUD-VAL-197` — Packed clipping delivery and generated weighted Gram witnesses

Scope: reusable packed snapshot parsing and checked delivery, exact rational LDL witness proposals, and native pilot replay with both foreign positive and auxiliary outputs. The original unweighted checker and Higham Lemma 2.4 retain their propositions and proof bodies. The [owner handoff](../tasks/numerics/spectral-clipping.md) records a bounded read-only inspection of `projectkoios-optimization`, branch `work/closed-loop-polar-frame-transport`, commit `ef608716ae9f515f56406dd517c1a8b7487d3391`. The observed NumPy spectral backend is not a clipping-output contract. Visible Git status was clean before and after inspection; no owner files or runtime were changed or executed.

Identity: isolated `work/higham1986-completion` at base `e64189e15e2c2387b11350015b404b06cf20a669`, 239 owned Lean files, sorted path/file-hash digest `4744d97b3091fa7e107eaa185d92b60ff114524d0ecf7c882c064ca7bc6a4341`. Compared with `AUD-VAL-195` only `PositivePart.lean`, new `PositivePartSnapshot.lean` and `Audit.lean` differ in owned code. Toolchain and manifest SHA-256 remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. The pin check passed for all twelve immutable revisions.

| Check | Result and limits |
|---|---|
| Strict affected source and audit | `scripts/audit.sh` passed, including the 6,647-job strict Higham/snapshot target and 11 new packed kernel controls. `lake --no-cache build ProjectKoios.Audit` passed: 9,748 jobs, 23 existing warnings. No repository-wide default-target build or release claim. |
| Trust | 1,846 proved rows / 1,866 named reports. `parse_preserves_bytes` has no axioms; `checkWeighted_sound` and `deliver_sound` use only `propext`, `Classical.choice`, and `Quot.sound`. Two scoped lint passes report zero errors. |
| Native and replay | Same exercised LP64 OpenBLAS 0.3.33 dylib as `AUD-VAL-196`. The synthetic call supplies both proposed parts. Nine kernel replay cases with no native library loaded in replay include automatic delivery for the diagonal matrix at zero budget and the coupled matrix at squared Frobenius budget $2^{-99}$. Corrupted output and mismatched layout reject; accepted generated-witness bytes equal the actual captured positive output byte-for-byte. The coupled zero-budget hand-supplied witness still rejects. |
| Documentation | Five affected Mermaid diagrams rendered; scoped manifest, source/audit crosswalk and local links checked. No whole-compendium render. |

Private proof receipts: `/private/tmp/koios-clip-binding.PJIGcn/`, affected log SHA-256 `c812213ccda63d4c9198112afea3cf42a7e4e31a58f3053de6e670472ad25588` and audit log SHA-256 `c4b5463de0ad0b36293b66cc4abc0039e10bac1c538c115835fe4f938e64ee81`. Native receipt `/private/tmp/koios-clip-ffi.TdfarH/`, replay SHA-256 `9faf8c3aaf9b108758786015a2c5f9b3034bf237b5df8b608a1c6721593141a8`. The shipped Lean adapter proves a statement on immutable supplied packets; capture/ABI provenance for an owner caller, generator completeness and complexity, scientific certification and publication remain separate. No commit or push.

<a id="higham-val-198"></a>

## Original Higham candidate `AUD-VAL-198` — Read-only owner NumPy clipping bridge probe

Scope: [owner-capture probe](../../tests/native/positive-part/README.md#read-only-owner-bridge-probe) and its four kernel replay cases. The 239-file production Lean digest remains `4744d97b3091fa7e107eaa185d92b60ff114524d0ecf7c882c064ca7bc6a4341` from `AUD-VAL-197`; no change to the source theorem, certificate theorem or dependencies. This is a synthetic cross-repository probe, not the owner’s production clipping implementation or owner test suite.

Owner identity: clean `projectkoios-optimization` checkout `work/closed-loop-polar-frame-transport`, `ef608716ae9f515f56406dd517c1a8b7487d3391`, loaded `src/python/projectkoios/numerics/linalg/numpy/hermitian_spectral_subspace.py` SHA-256 `6c2323231e5209d15988781387ec2facb760d07a346e05ad92bce247d57e8602`. The pre-existing owner venv was Python 3.14.6, NumPy 2.5.4. The loaded `_umath_linalg.cpython-314-darwin.so` SHA-256 is `d57832834ee7718b4891cc88ae617e5dfc27cd8a2ed6756ca448de05b2b12a27`; `otool -L` observes an Accelerate framework link, not the standalone OpenBLAS pilot’s link. No backend/package adoption or broader native conformance claim.

The probe calls the owner’s public `solve` on the two synthetic definitions. It temporarily observes and forwards one actual `numpy.linalg.eigh` call per fixture, captures the exact array consumed at that boundary, verifies its bytes did not change across the call, and returns the native pair unchanged. The test tool constructs both clipping proposals from copies of the eigenpairs; it does not attribute either candidate to the owner’s selected-projector result. Its independent little-endian fixture-value comparison does not require that the owner preserve signed-zero encodings. This does not certify a pre-representative operand with different values.

`run_owner.sh` passed a strict affected snapshot build (6,435 jobs), two acceptances and two rejections, replay with `decide +kernel`, byte comparisons and pre/post clean owner checks. Diagonal: zero budget, delivered SHA-256 `36e58a1a4bf0670ea085c960baff4db74e811ead7eeb85c80d90d3d6d52170c4`. Coupled: squared Frobenius budget $2^{-96}$, SHA-256 `56506fa3ef62037a127ab75695b5c9539df4723f8604c887235428e9adb40a36`. The altered candidate word and conflicting layout tag reject. `deliver_sound` retains only `propext`, `Classical.choice`, and `Quot.sound`. The earlier audit of the unchanged production tree remains the audit evidence; no owner suite, default-target full build, or separate policy-conformance result is claimed.

Private receipt `/private/tmp/koios-owner-clipping.HiNEtf/`, replay source SHA-256 `ffbf80b54e23cf773d237c164580864904ec301c2215e573399b4d9b007d64ae`. Runtime capture identity still relies on the observed Python/NumPy/copy boundary; kernel replay establishes only the stated properties of retained packets. The next owner action is a distinct clipping endpoint and guarded consumer path, not making an observer part of production. No owner mutation, install, commit, push, publication or scientific acceptance.

<a id="higham-val-199"></a>

## Original Higham candidate `AUD-VAL-199` — Independent clipping-packet comparison

The [comparison harness](../../tests/native/positive-part/README.md#compare-the-delivered-outputs) independently reads the already delivered packets of `AUD-VAL-197` and `AUD-VAL-198` in Python, Rust, and Mojo. It compares validated finite binary64 words, distinguishing raw-word differences from exact-value differences (signed zero). It does not run any clipping solver, add an FFI layer, certify PSD, or implement the distinct exact-direct-matrix conformance protocol. The production Lean source, toolchain, Lake inputs and previous proof evidence are unchanged.

The three command-line tools agreed on nine cases. The diagonal and coupled delivered outputs were each byte-identical across the two captured paths; seven controls covered an altered value, bad layout, signed zero, NaN, different dimensions, the maximum extent and oversized input. Four Python unit cases, two Rust test functions, and five Mojo unit assertions also passed. Native tools built with warnings as errors; both Mojo sources passed the 80-column formatter check. These results concern only the exercised bytes; no performance or general cross-backend claim is made.

Environment: Python 3.14.6, Mojo 1.2.0 (`2016d0cd`) from an existing local environment, and Rust 1.85.1 (`4eb161250`, Apple ARM64) from a scratch prefix under `/private/tmp/koios-packet-rust.g2G7hq/`. The Rust compiler and standard-library archives matched the pinned release manifest SHA-256 entries `93a6fd55cf1a88bb50e133c5bdb629197b80ad0ccab128ce3a84902992786b4c` and `a066d9b033f5fc74283ca86e38da8178c201e86b17113e184383904573734a67`; no system installation or repository dependency addition. Comparison receipt `/private/tmp/koios-clip-comparison.jvz8Xj/`, report SHA-256 `0d98e2e4dae5712a77daccaec0398cf249d9ba3463bf2232926d20bccb7ead08`. No owner mutation, binaries in the checkout, commit, or push.
