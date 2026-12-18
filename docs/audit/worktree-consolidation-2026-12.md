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

The source-qualified collision report, candidate inventories, retained/SMV parity checks, promotion receipt and before/after worktree/ref inventories are stored with the preservation material. This documents a completed safe first integration/cleanup batch, not completion of every remaining feature-tree merge. The next integration work remains the preserved Higham, SMV-witness, Fourier/compression and layout/review/replay scopes, with the evidence and authority boundaries above. Formal status continues to come only from the root-linked declaration manifests. Runtime scientific-certificate count remains zero.
