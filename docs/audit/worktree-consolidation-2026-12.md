# Local worktree consolidation — 2026-12-18

This is a point-in-time integration and preservation receipt, not another theorem-status ledger, scientific acceptance record or work-management system. The operator authorized local preservation, commits/merges of reviewed work and pruning of verified-stale Git administration; pushes, branch deletion, cache removal and new features were excluded. The proposed `SemanticDocument` audit migration remains deferred.

## Preserved starting state

The repository initially had eighteen worktree registrations: ten existing checkouts, eight of them dirty, and eight registrations pointing to nonexistent temporary directories. All local refs and reflog-reachable history were preserved in a verified Git bundle. Every existing checkout was inventoried; the eight dirty checkouts have exact binary tracked patches and byte/mode-verified archives of their visible changed/untracked files, with deleted paths explicitly recorded. Ignored dependency, `.lake`, cache and runtime directories were left in place. This local backup does not adopt or publish archived draft content.

The preservation directory is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/`. Its `preservation.json`, per-checkout inventories/archives, `all-refs-and-reflogs.bundle`, and `worktree-admin-before.tar.gz` identify the original states and recovery material. The other checkouts' HEADs, dirty bytes and status inventories were checked unchanged after the receiving-tree integration. No existing worktree directory was removed.

## Integrated receiving milestone

Local `main` fast-forwarded from `21b2599fb65dc175fd586e8275839ca49935e144` to `2750346978b6899c136224d44a2d73c4f4c150e0`, tree `de4efa9bb59d2acee45accb2c28075a588152818`, from `v2/physlib-units`. This is the finite-well construction/units/sine-basis/rectangular/reduction consolidation, shared eigenbasis factoring, proof reuse and human-readable dossier milestone. All 1,030 visible candidate files matched the completed review inventory byte-for-byte and mode-for-mode before staging. Eighty-one original changed entries become 79 changed paths after Git's rename detection.

The 246-owned-Lean-file identity is `a3724ad6ca89dba881e8008b67f3bb4ad4d758a80980d0d12fdc1f9acff375ee`. [AUD-VAL-200](trusted-base-audit.md#aud-val-200) identifies the exact source/toolchain/manifest and completed affected/Audit evidence; [AUD-VAL-198](trusted-base-audit.md#aud-val-198) remains the earlier, separately identified exact-tree whole-build receipt. Staging, committing and the byte-identical fast-forward did not trigger redundant compilation. This is neither a fresh repository-wide build nor a release/publication or scientific-validation snapshot. Local remote-tracking refs were not fetched or updated, and no push occurred.

## Existing checkout dispositions

Paths below are relative to `/Users/eugene/` except the main repository's displayed basename. Dirty-entry counts are the preserved starting counts, including deletions and untracked files; they are not theorem or readiness statuses. An ancestor commit does not establish that its checkout's dirty work is redundant.

| Checkout | Preserved starting HEAD | Starting dirty entries | Disposition in this batch |
|---|---|---:|---|
| `repos/projectkoios-formal` | `21b2599` | 81 | reviewed exact finite-well milestone committed and fast-forwarded to local `main`; canonical receiving checkout |
| `repos/projectkoios-formal-higham1986` | `e64189e` | 57 | additional Hermitian-polar/order results, clipping certificates and native/comparison tools preserved; not copied wholesale over main's newer source/audit state |
| `repos/projectkoios-formal-retained-frame-gauge` | `a3c3dd8` | 0 | the two mathematical owner files are byte-identical to current main, already integrated through `3d5daad`; no duplicate mathematical merge or branch deletion |
| `repos/projectkoios-formal-smv-spillage` | `4bb808e` | 38 | frozen earlier source handoff retained; all 68 parsed declaration blocks across nine owners are present unchanged in the integrated successors, with the known appended outer-range section boundary excluded from declaration text; historical docs/receipts remain preserved |
| `repos/projectkoios-formal-smv-witness` | `a52078c` | 55 | two unique committed infrastructure/policy changes plus later mixed-window/initialization/certificate work preserved; integration requires source/ID/dependency-surface review and affected validation, not reuse of a branch name as evidence |
| `worktrees/projectkoios-formal-exact-direct-matrix-v2` | `1c12934` (detached) | 0 | retained unchanged, including its populated cache; no branch or directory removal |
| `worktrees/projectkoios-formal-mathematics-layout` | `546c454` | 45 | broader committed layout/continuum/manuscript changes and dirty finite-matrix work preserved; only the earlier explicitly recorded construction-candidate adoption in [AUD-SRC-071](source-library-provenance.md#aud-src-071) belongs to the integrated finite-well milestone |
| `worktrees/projectkoios-formal-monograph-coverage-review` | `95a0565` | 53 | review material and candidate edits retained without promoting review/scientific conclusions into main |
| `worktrees/projectkoios-formal-parameterized-character-mixer` | `21b2599` | 69 | independent Fourier/compression/mesh/spectral-budget stack, controls and dossiers retained for bounded integration review; isolated evidence is not current-main evidence |
| `worktrees/projectkoios-formal-piab-retained-replay` | `21b2599` (detached) | 9 | fixture/capture/replay candidate retained; no producer run, runtime identity or scientific certificate inferred from its presence |

The seven remaining dirty feature/review checkouts are intentionally not declared merged, cleaned or disposable. Their preserved mathematics, source provenance, Python/native tools, fixtures and review documents require distinct bounded integration scopes; the cleanup authorization is not permission to overwrite canonical records, erase draft work, run external producers or introduce missing scientific claims. No new mathematical implementation is undertaken in this batch. Preserving these candidates is not a finding that their proofs are invalid.

## Audit-ID collision reconciliation

Canonical IDs already present on `main` retain their existing records and links. Candidate records with the same spelling are identified by checkout, original HEAD, dirty-file inventory/hash, owning file and ID together. A bare candidate ID is not an alias for the canonical record. Historical candidate bytes are not edited or silently renumbered; a future integration must supply its own explicit, reviewed original-qualified-record-to-canonical-record crosswalk.

| ID spelling | Canonical receiving record | Preserved different candidate record |
|---|---|---|
| `AUD-SRC-066` | first 1D Dirichlet-box TeX/contract | Higham checkout: Hermitian polar factor |
| `AUD-SRC-067` | Physlib units / finite-box binding | SMV witness checkout: mixed input and current-window score |
| `AUD-SRC-068` | normalized finite sine basis | SMV witness checkout: Hermitian Ky Fan reference |
| `AUD-SRC-069` | actual three-state box retention | SMV witness checkout: initialization residual bound |
| `AUD-VAL-194` | unit-aware finite box | Higham checkout: Hermitian polar factor / nearest PSD matrix |
| `AUD-VAL-195` | finite sine basis | Higham checkout: order split / exact clipping checker |
| `AUD-VAL-196` | three-state box retention | Higham checkout: synthetic native clipping replay |
| `AUD-VAL-197` | rectangular product eigenbasis | Higham checkout: packed clipping / Gram witnesses |
| `AUD-VAL-198` | same-model finite-well consolidation | Higham checkout: owner NumPy probe |
| `AUD-VAL-199` | construction/eigenbasis proof-structure refactor | Higham checkout: independent packet comparison |
| `AUD-VAL-200` | algebraic factoring / proof reuse / presentation | SMV witness checkout: equation (20) history / equation (21) score |

There is also an `AUD-SRC-071` heading variant in the layout checkout concerning the read-only finite-well construction candidates; it is not assumed to be a different scientific claim or silently substituted for the canonical consolidation record. Source provenance is compared at the recorded bytes and scope. In particular, no source move or provenance repair is inferred from the earlier information-only KSD message.

## Administrative cleanup and limits

After preserving the worktree administration and refs, an explicit dry run identified exactly eight registrations whose `gitdir` files pointed to nonexistent locations. Only those eight administrative records were pruned. `git show-ref` was unchanged by pruning; all 87 local branch names remain. The ten existing checkouts, their working files and their dependency/cache directories remain in place. No `reset`, blanket `clean`, branch deletion, worktree-directory deletion, dependency update, new worktree, remote operation or push was used.

The source-qualified collision report, candidate inventories, retained/SMV parity checks, promotion receipt and before/after worktree/ref inventories are stored with the preservation material. This documents a completed safe first integration/cleanup batch, not completion of every remaining feature-tree merge. At the close of that first batch, the next integration work was the preserved Higham, SMV-witness, Fourier/compression and layout/review/replay scopes, with the evidence and authority boundaries above. Formal status continues to come only from the root-linked declaration manifests. Runtime scientific-certificate count remains zero.

## Second batch — bounded Higham adoption

The subsequent operator instruction to continue activates the selected existing Higham mathematics/checker integration on base `618a9f5866be00569ed20f544817bdfb5ee00df3`, not a bulk merge of the entire dirty checkout. [AUD-SRC-074](source-literature.md#aud-src-074), [AUD-HIST-007](validation-history.md#aud-hist-007) and [AUD-VAL-228](trusted-base-audit.md#aud-val-228) record its source-qualified adoption, original isolated history and fresh integrated checks. The exact 252-owned-Lean-file digest is `9ebed62bc1337177e57d4774116da2d6fb2d8c3748689929f2e3c6f425588a3e`. The original feature checkout and preserved archives remain unchanged.

The selected work comprises the C⋆-order and matrix positive-part bounds, Higham's Hermitian-polar adapter, word/weighted-Gram and packed-byte certificates, their controls/dossier, and opt-in pilot/comparator sources. Three previously uncommitted generic owner paths align prospectively to `Mathematics/Analysis/`; all semantic names, declaration IDs, propositions and mathematical bodies remain unchanged. The authored C shim, previously hidden by the generated-C ignore rule, is separately preserved and explicitly included through a narrow ignore exception. No new proof or runtime feature is designed during consolidation.

The candidate's original `AUD-VAL-194`–`199` are now routed to [source-qualified historical anchors](higham-isolated-history.md), under `AUD-HIST-007`; its Higham source observation called `AUD-SRC-066` is retained as canonical `AUD-SRC-074`. The distinct canonical finite-well IDs `AUD-VAL-194`–`200` and `AUD-SRC-066`–`073` are untouched. This explicit map satisfies the Higham portion of the collision reconciliation above without rewriting the original candidate/receipt bytes. Other candidate ID collisions remain qualified and pending their own bounded integrations.

Fresh affected and named-Audit checking, unchanged-mathematical-code reuse of the completed full audit script, scope/lint/style/import/pin/manifest checks and dossier inspection are distinguished in `AUD-VAL-228`. No foreign solver, owner calculation or old captured-output comparison is rerun. Rust's old scratch compiler is unavailable and no fresh Rust compilation is claimed. The four unrelated candidate paths `docs/tasks/ksdft2effmass/runtime-bindings/{index,qe-wannier90-representation}.md` and `docs/tasks/operator-reduction/{index,extraction-protocol}.md` remain outside this adoption and unchanged in the original checkout. The SemanticDocument migration, broad layout/continuum migration, new scientific slices, external operations, branch deletion and cache removal remain out of scope.

## Third batch — existing Wannier-initialization proofs and checks

The operator's authorization of the recommendation activates the bounded adoption from the preserved `work/smv-initialization-witness` checkout, HEAD `a52078ca45737fc9b71c47bee2d7d69889a0b88c` plus its unchanged dirty inventory. The receiving base is `e2a866dcf15219a5b034752361c5062cd95362a7`. [AUD-VAL-229](trusted-base-audit.md#aud-val-229) owns the exact 258-owned-file digest `1f718fea58e616606cc75f59889ebb5e90176dfd0b0bc3798ccae45393a7f532` and fresh affected/full-audit-script evidence. This is a selective mathematical/checker integration, not a wholesale merge or a declaration that the source checkout is clean or disposable.

The selected slice is two generic floor/Frobenius owners, the mixed-input/frozen-window and initial-frame residual owners, shared logical complex-word semantics, exact/approximate-root checkers, four preserved Lean suites and four complete dossiers. New generic paths align prospectively to native Mathlib subject paths. Existing clipping public code is unchanged; only four private interpretation helpers reuse the shared word proofs. Candidate source observations `AUD-SRC-067/068/069` are preserved as [075/076/077](source-literature.md#aud-src-075); [AUD-HIST-008](validation-history.md#aud-hist-008) qualifies its original validation 200–205, without overwriting canonical box records or repairing the old KSD protocol observation.

The two unique committed Python infrastructure/policy changes and dirty Python/source-reader/capture work remain preserved for separate namespace, core-pin and policy integration. The unrelated weighted-spillage dossier layout change is not adopted. No numerical caller, solver, producer or historical captured-return replay is executed. Fresh controls concern supplied exact matrices/words and a test-local parser, not current owner identity or scientific acceptance. Fourier/compression, broader layout/continuum, review/replay and remaining planning scopes are still pending. Existing worktree directories, caches, branches and original dirty bytes remain untouched; no push or further administrative pruning is performed.

## Fourth batch — first finite Fourier locality slice

On 2026-12-19 the authorized first slice of the preserved `work/parameterized-character-mixer` candidate adopts variable real character mixing and the onsite relative-gauge criterion, with their ten exact controls. Receiver base is `cab1641f4295c5dfad03cbe69fbc662005311946`; the original donor stays at `21b2599fb65dc175fd586e8275839ca49935e144` with its exact dirty inventory intact. [AUD-VAL-230](trusted-base-audit.md#aud-val-230) owns fresh four-target/full-audit-script evidence for the 259-owned-file digest `09e2c2b86ee5bcfe43c91170ba4f2439f86d72ded77adf3490cb21c40346698c`. [AUD-HIST-009](validation-history.md#aud-hist-009) qualifies only original records 206/207, and [AUD-SRC-078](source-library-provenance.md#aud-src-078) records internal mathematical provenance, not a new publication-source claim.

The original rational witness, public signatures, declaration IDs, propositions and Lean proof bodies are preserved; the supplied additions have summary-first source documentation and two complete explanatory companions. The whole-owner native lint check exposes an unchanged unused-typeclass issue, reproduced on pre-integration bytes and retained without suppression; the new onsite module and scoped native style pass. This is not an unqualified whole-owner lint pass. Removing the legacy parameters needs a separate API review.

Candidate mesh/lift, compression, thermal, model-design and search/resource stacks and their records 208–227 remain pending. The earlier separate Python/source-reader/capture migration, broader layout/continuum and review/replay work also remain preserved. No solver, owner diagnostic, dependency update, push, branch deletion, cache removal or new worktree is involved. Selective adoption does not make the donor checkout clean, wholly merged or disposable.

## Fifth batch — compression eigenpairs, square defect and spectral invariance

The next operator-authorized slice adopts the three preserved compression/invariance owners and two exact control suites into receiver base `72b98419360957af6dd175160b386e9d0c35989d`. The original donor stays at `21b2599fb65dc175fd586e8275839ca49935e144` with all dirty bytes intact. [AUD-VAL-231](trusted-base-audit.md#aud-val-231) owns the 262-owned-file digest `e7c3a726c9413f13ad86f42fd1b3d2b6347776b09c4d74fa918944f8550c94d1`, three-target build, five exact controls, complete direct named-axiom replay and scoped lint/style checks. Its broader full-script attempt timed out before reaching the selected controls and is explicitly not a pass. No blind broad retry or new whole-repository build is performed.

All eight supplied signatures, kinds, IDs and proof bodies are preserved. Only the new generic path/import aligns prospectively with native Mathlib semantics; no existing owner is moved or hidden behind a facade. The two complete explanatory companions and twelve exact crosswalk entries describe the already formalized arguments, not new Lean mathematics. [AUD-SRC-079](source-library-provenance.md#aud-src-079) records internal provenance, while [AUD-HIST-010](validation-history.md#aud-hist-010) qualifies original records 208/209, including original 209's separately historical incomplete wrapper.

Mesh/lift, thermal, model-design, search/resource and later candidate records remain pending, as do separate Python/source-reader/capture, layout/continuum and review/replay work. This adoption proves no occupation law, density, physical frame selection, numerical caller identity or scientific certificate. Original directories, caches, branches, source snapshots and dirty inventory remain preserved; no push, dependency update, owner calculation, new worktree or destructive cleanup is involved.

## Sixth batch — uniform-mesh aliasing only

The operator-authorized next slice adopts only `IntegerMeshAliasing.lean` and its two exact controls into receiver base `646524b2e99239a5020ef8fade0a0421a8708609`. The donor remains at `21b2599fb65dc175fd586e8275839ca49935e144` with its dirty bytes and modes intact. [AUD-VAL-232](trusted-base-audit.md#aud-val-232) owns the 263-owned-file digest `401e6a9f80beb4981f81b501f290e6219ba5820bd6706e2ffadf0d344f2f05bd`, one-target build, two exact controls, complete direct named-axiom replay and scoped lint/style checks. No broader wrapper or new whole-repository build is claimed.

All four supplied declarations retain their names, kinds, IDs, signatures and construction/proof bodies. One complete companion gives the phase, termwise synthesis and half-step arguments with four exact crosswalk entries. [AUD-SRC-080](source-library-provenance.md#aud-src-080) records internal formal provenance; [AUD-HIST-011](validation-history.md#aud-hist-011) qualifies original 214. Its separately historical numerical reconstruction is preserved, not replayed, reauthenticated, extended or repaired. The final document render succeeds using standard Biber's established default cache; interrupted custom-cache attempts remain separate nonpassing evidence.

Weighted lifts, thermal, model-design, spectral-budget, search/resource and earlier separate Python/source-reader, layout/continuum and review/replay work remain pending. Symbolic phase equality supplies no material error estimate, Hermitian matrix counterexample, runtime identity or scientific certificate. All original directories, caches, branches and dirty inventory remain preserved; no push, source-owner execution, dependency update, new worktree or destructive cleanup is performed.
