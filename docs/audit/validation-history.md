# Validation history

These records preserve superseded or tranche-specific validation evidence. They establish only the
checks stated for the recorded source bytes, toolchain, and dependency identity. They are not
current-tree validation and do not establish scientific validity or publication authority.

## Record inventory

| Record | Historical tranche |
|---|---|
| [`AUD-HIST-001`](#aud-hist-001) | PIAB1D, 2026-10-21 |
| [`AUD-HIST-002`](#aud-hist-002) | Symbolic finite barrier, 2026-10-21 |
| [`AUD-HIST-003`](#aud-hist-003) | Two-band projection-support counterexample, 2026-10-20 |
| [`AUD-HIST-004`](#aud-hist-004) | Finite product gauge--locality separation, 2026-11-01 |
| [`AUD-HIST-005`](#aud-hist-005) | Hermitian Hoffman--Wielandt and RMS compression, 2026-11-04 |
| [`AUD-HIST-006`](#aud-hist-006) | Isolated SMV 2001 / Löwdin 1950 development, 2026-12-07 |
| [`AUD-HIST-007`](#aud-hist-007) | Isolated Higham Hermitian-polar and clipping development; original candidate `AUD-VAL-194`–`199` source-qualified at 2026-12 integration |
| [`AUD-HIST-008`](#aud-hist-008) | Isolated Wannier mixing/initialization development; candidate `AUD-VAL-200`–`205` remain source-qualified, with the old numerical capture historical only |
| [`AUD-HIST-009`](#aud-hist-009) | Isolated variable character mixing and onsite criterion; candidate `AUD-VAL-206/207` source-qualified, with later stacks unadopted |

<a id="aud-hist-009"></a>

## `AUD-HIST-009` — Isolated finite Fourier gauge-locality development

The [qualified locality history](fourier-locality-isolated-history.md) preserves only candidate records 206 and 207 from the dirty `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144`. The original file, patches and visible dirty inventory remain in the consolidation archive and unchanged in the donor. These records are not new canonical validation IDs or fresh numerical evidence. [AUD-VAL-230](trusted-base-audit.md#aud-val-230) owns fresh integrated checks; [AUD-SRC-078](source-library-provenance.md#aud-src-078) records internal mathematical provenance. Candidate records 208–227 and their mesh/compression/thermal/search/resource implementations remain outside this adoption.

<a id="aud-hist-008"></a>

## `AUD-HIST-008` — Isolated Wannier-initialization and mixed-input development

The [qualified history](wannier-isolated-history.md) preserves six isolated validation records and three bounded source observations from the dirty `work/smv-initialization-witness` checkout at HEAD `a52078ca45737fc9b71c47bee2d7d69889a0b88c`. Canonical finite-well IDs are not overwritten. Candidate `AUD-SRC-067/068/069` map to [AUD-SRC-075/076/077](source-literature.md#aud-src-075); fresh integrated validation belongs to [AUD-VAL-229](trusted-base-audit.md#aud-val-229). Original bytes, branch, dirty contents and cache remain preserved. The old untracked KSD protocol hash is not repaired or rebound, and the historical synthetic numerical call is not rerun. Python infrastructure, core-policy adoption and source-reader changes remain a separate unmerged scope.

<a id="aud-hist-007"></a>

## `AUD-HIST-007` — Isolated Higham Hermitian-polar and clipping development

The [qualified Higham history](higham-isolated-history.md) preserves the original candidate's six validation records without aliasing the finite-well records that already own canonical `AUD-VAL-194`–`199` on main. Its original dirty file, binary patch, hashes and committed base `e64189e15e2c2387b11350015b404b06cf20a669` are preserved in the 2026-12-18 consolidation archive. The projected headings/anchors and local links carry explicit source qualification; this is not a replay, renaming of canonical records, or conversion of historical host observations into current-tree evidence. [AUD-VAL-228](trusted-base-audit.md#aud-val-228) owns the fresh integrated checks, while [AUD-SRC-074](source-literature.md#aud-src-074) retains the corresponding bounded Higham source observation. The original candidate's production Lean digest `4744d97b3091fa7e107eaa185d92b60ff114524d0ecf7c882c064ca7bc6a4341` and configuration hashes remain historical evidence for that isolated tree only.

<a id="aud-hist-001"></a>

## `AUD-HIST-001` — PIAB1D, 2026-10-21

The PIAB1D tranche passed its declared gates.

- `lake build`: passed, 3,126 jobs.
- `./scripts/audit.sh`: passed; it found no scanned `sorry`, `admit`, or repository-owned `axiom` marker.
- New finite-dimensional, finite-difference, exponential-mode, scalar-twisted/PBC, doubled-cycle odd-extension, and PIAB1D reports used only `propext`, `Classical.choice`, and `Quot.sound`.
- Exact `Matrix.mulVec` results bind no NumPy/SciPy arrays, binary64 values, JSON, or retained calculation.
- Canonical Dirichlet, periodic, and twisted modes prove no continuum completeness, universal mode nonzero/distinctness, or Bloch--Floquet theorem. Scalar real-space twisting is not reciprocal-fiber sewing.


<a id="aud-hist-002"></a>

## `AUD-HIST-002` — Symbolic finite barrier, 2026-10-21

The barrier tranche passed its declared gates.

- `lake build`: passed, 3,129 jobs.
- `./scripts/check-pins.py` passed: Mathlib was `56a005855ea17e0b0958f73ec801ae140b0a1679`, and all nine resolved revisions were commit IDs.
- `./scripts/audit.sh` and `git diff --check` passed; the scan found no `sorry`, `admit`, or repository-owned `axiom` marker.
- Forty-four constant-region, transfer-matrix, finite-barrier, and interface-matching declarations had unique manifest rows.
- Thirty named reports used only `propext`, `Classical.choice`, and `Quot.sound`.
- The symbolic results do not solve constrained left-incident scattering amplitudes, assign flux probabilities, certify numerical transmission/reflection, take an infinite-barrier limit, bind runtime arrays, or establish continuum convergence.


<a id="aud-hist-003"></a>

## `AUD-HIST-003` — Two-band projection-support counterexample, 2026-10-20

Historical artifacts preserved in the original dirty worktree show exact module and audit
compilation under Lean 4.35.0 and pinned Mathlib revision
`56a005855ea17e0b0958f73ec801ae140b0a1679`.

- Dirty worktree base commit: `26603110e9d64cd51c9101eff68060307f258a18`.
- Preserved dirty-state patch SHA-256: `1385c7a92ab645f72eec8634defa640ecbb5f0083d7f70f3a75e3f0ee271e57e`.
- `LaurentObstruction.lean` SHA-256: `30ade56110a43ea1f884b992b821dc0e127772a86324e65bb4d975cba25b59ff`; compiled `.olean` SHA-256: `b1327d646a3307a55ef18f03da189b83a0bd23a88a2872641f226faed3da796a`.
- `SpectralProjectionRange.lean` SHA-256: `6cb39a3825085cde2294ab8f594e62912f3ed9d9b72c16211f472599675b47d9`; compiled `.olean` SHA-256: `e8c373622847113788c5ab308aafb9d96d8f52466bc4f37adaa4192ebbf450dd`.
- The corresponding `ProjectKoios/Audit.olean` SHA-256 is `5496e256802b7de24d528fede735866973713b1ef8ccd43b8a3b19addf86d5ac`; its trace records all eight named projection reports.
- `BG-PROJECTION-THM-001` through `BG-PROJECTION-THM-008` report only `propext`, `Classical.choice`, and `Quot.sound`.

These historical artifacts establish compilation of the preserved source bytes, not freshness
of the current reconciliation tree or a full promotion build. A current exact-tree build,
pin check, audit, manifest check, and crosswalk review remain required before promotion. The
results prove only the exact analytic counterexample; they do not establish numerical,
material, runtime-evidence, localization-rate, universal-projection, release, or publication
claims.


<a id="aud-hist-004"></a>

## `AUD-HIST-004` — Finite product gauge--locality separation, 2026-11-01

The source-neutral product-mesh tranche passed its declared Lean gates.

- `lake build`: passed, 3,883 jobs.
- `./scripts/check-pins.py`: passed against Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and immutable dependency revisions.
- `./scripts/audit.sh`: passed with 847 proved theorem/lemma rows and 851 unique named axiom reports; the scan found no repository-owned admitted declaration marker.
- The new module defines six witness objects (`BG-FOURIER-DEF-059`--`064`) and proves 26 declarations (`BG-FOURIER-THM-134`--`159`), including generic finite-product results and explicit `Fin 2` and `Fin 3` specializations.
- All 26 new named reports use only `propext`, `Classical.choice`, and `Quot.sound`.
- At that historical tranche, `ProjectKoios/BandGauge/Fourier/ProductGaugeLocalitySeparation.lean` had SHA-256 `709237449b6ddbcb6fce3e2ab83bc9b09ffe2cb392ecff6f0f23ea9e5f2a21a9`; the later hierarchy migration is recorded separately and does not rewrite this historical byte identity.
- The exact finite identities do not authenticate an external torus coordinate or gauge, a runtime mesh or comparator, quadrature, finite-mesh approximation, physical hopping range, finite-to-continuum convergence, or scientific adequacy.


<a id="aud-hist-005"></a>

## `AUD-HIST-005` — Hermitian Hoffman--Wielandt and RMS compression, 2026-11-04

The source-neutral ordered-spectrum RMS tranche passed its declared affected-target gates and landed
on `main` at immutable commit `9192f3b123613a5d21ae899a1e8b5364a4fca65a`, tree
`875704b55631bf5136d6cb453a83c9f73bfea29e`.

- The new foundation and projection modules, their direct dependency modules, and `ProjectKoios.Audit` built successfully under Lean 4.35.0 and pinned Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- `./scripts/audit.sh` passed; the scan found no repository-owned `sorry`, `admit`, or `axiom` marker.
- Audit coverage passed with 1,086 proved theorem/lemma rows and 1,090 unique named axiom reports.
- All ten new named reports use only `propext`, `Classical.choice`, and `Quot.sound`.
- Fresh-context read-only review found no blocking mathematical, normalization, norm-instance, audit, manifest, or documentation issue after correction of the pre-integration board status.
- The exact results prove an unnormalized ordered-eigenvalue square-sum bound, its nonzero-dimension RMS normalization, and exact-frame compression transfer. They do not authenticate external matrices, frames, eigensolver ordering or degeneracy handling, runtime norm evaluation, scientific applicability, or numerical evidence.

<a id="aud-hist-006"></a>

## `AUD-HIST-006` — Isolated SMV 2001 / Löwdin 1950 development, 2026-12-07

The author developed nine modules on `work/smv2001-spillage`, worktree `/Users/eugene/repos/projectkoios-formal-smv-spillage`, based on `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`, without integrating the concurrent dirty-main Higham work. The source checkout was frozen at 2026-12-07T14:39:05Z. The handoff in `/private/tmp/projectkoios-smv-lowdin-frozen.jIvJYb/` identifies 38 source/document/test/dossier files by SHA-256, sixty declaration rows, 36 named reports, nine imports, five control commands and ten companion paths. It is an uncommitted author snapshot, not an immutable branch-tip commit or current-main validation.

The author's bounded compilation, controls, named reports, lint/import/style, source checks and dossier/diagram checks were reported in the following private milestone receipts. They remain historical author evidence, not independent expert review or substitutes for the integrated replay.

| Milestone | Author receipt |
| --- | --- |
| Source-order definitions and finite equation (8) rewrite | `/private/tmp/projectkoios-smv-definitions.7kV6h4/summary.md`; `/private/tmp/projectkoios-smv-eq8.qn0kQ9/summary.md` |
| Projector trace and gauge invariance | `/private/tmp/projectkoios-smv-spillage.Se7EDh/`; `/private/tmp/projectkoios-smv-gauge-invariance.O2NuMe/summary.md` |
| Local nonnegativity and zero characterization | `/private/tmp/projectkoios-smv-nonnegativity.zYVgYR/summary.md`; `/private/tmp/projectkoios-smv-zero-projector.Wgmvyb/summary.md` |
| Global nonnegative weighted sum | `/private/tmp/projectkoios-smv-global-nonneg.ZWRiLQ/summary.md` |
| Finite common-window spectral minimum | `/private/tmp/projectkoios-smv-disentanglement-final.2CiXm4/summary.md`, superseding the earlier development receipt |
| Löwdin and projected-trial initialization | `/private/tmp/projectkoios-lowdin1950-final.sBzWAW/summary.md`; `/private/tmp/projectkoios-smv-initialization-final.6em1I1/summary.md` |

The integrated source review corrects the spectral theorem's relation to [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)] to **adapts: common-window specialization**. The varying-current-window compression and containment required by [SouzaMarzariVanderbilt2001, Eqn. (21)] are unproved. The peer's `source-fidelity-review-supplement.md` supersedes its earlier broader classification. Löwdin equation (15) supplies the forward construction; reconstruction is recorded as reader-derived, not as a second printed equation (15). Erroneous future completion dates were corrected to 2026-12-07. These corrections do not change supplied propositions or bodies.

Author reports used Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the same immutable dependency identity as the integrated checkout. The coordinator verified the frozen file hashes and independently replayed affected validation after integration and the operator-selected citekey correction; see [`AUD-VAL-190`](trusted-base-audit.md#aud-val-190), [`AUD-SRC-063`](source-literature.md#aud-src-063) and [`AUD-SRC-064`](source-literature.md#aud-src-064). No whole-compendium render, full build of the integrated tree, human/source-owner acceptance, runtime scientific certificate, publication or protected Git action follows from these historical receipts.

<a id="aud-hist-010"></a>

## `AUD-HIST-010` — Qualified compression/invariance candidate history

Original candidate [208](compression-isolated-history.md#compression-val-208) and [209](compression-isolated-history.md#compression-val-209) belong to the preserved `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory. They concern lifted eigenvalue equations/square defect and rectangular spectral intertwining/invariant compression. Their source/control/log hashes and evidence limitations are retained in a qualified projection, not assigned to canonical current validation IDs. Original 209's broad wrapper did not complete; its targeted checks are not a full-script pass.

The current bounded receiver is based on `72b98419360957af6dd175160b386e9d0c35989d`. [AUD-SRC-079](source-library-provenance.md#aud-src-079) records internal mathematical provenance and the prospective generic path alignment. [AUD-VAL-231](trusted-base-audit.md#aud-val-231) owns fresh affected compilation, five exact controls, the complete direct named-axiom replay, lint/style/import and metadata checking, and the separately disclosed current broader-wrapper timeout. No historical numerical output, source reading, physical identity or scientific acceptance is repaired or inferred. Other candidate records and stacks remain outside this adoption; root-linked declaration manifests alone assign status.

<a id="aud-hist-011"></a>

## `AUD-HIST-011` — Qualified uniform-mesh aliasing history

[Original candidate 214](mesh-aliasing-isolated-history.md#mesh-val-214) belongs to the preserved `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory. Its formal owner and exact controls are selectively adopted, but the same original record also contains a separately historical numerical reconstruction. That calculation, source-owner identity, input/output hashes and numerical observations are preserved as original evidence only; none is rerun, reauthenticated, repaired or promoted to current scientific acceptance. Its reference to isolated 213 remains donor-local and unadopted.

[AUD-SRC-080](source-library-provenance.md#aud-src-080) records internal formal provenance, and [AUD-VAL-232](trusted-base-audit.md#aud-val-232) owns current affected compilation, two exact controls, the complete direct named-axiom replay and bounded lint/document/source checks. Root-linked declaration manifests alone assign status. Weighted lifts, numerical reconstruction, thermal and later stacks remain outside this adoption; historical wrapper and source limitations are not silently converted into current passing evidence.

<a id="aud-hist-012"></a>

## `AUD-HIST-012` — Qualified ordered-band candidate history

[Original candidate 213](ordered-band-isolated-history.md#bands-val-213) belongs to the preserved `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory. It combines formal ordered-band gauge invariance/reference cancellation with a separately historical saved-data check. Only the formal owner and three exact controls are adopted. Original source/test/log/input/output hashes and numerical observations retain their historical meaning; no saved arrays, owner source, old access permissions or numerical results are reread, reauthenticated, replayed, extended or repaired. Its reference to isolated 212 remains donor-local and unadopted.

[AUD-SRC-082](source-library-provenance.md#aud-src-082) records internal formal provenance and prospective semantic placement; [AUD-VAL-234](trusted-base-audit.md#aud-val-234) owns fresh bounded compilation, controls, complete direct named-axiom replay, lint/source/document inspection and preservation evidence. This projection assigns no canonical current validation ID to original 213 and changes no historical KSD source binding. Root-linked declaration manifests alone assign status; thermal, optimization and other stacks remain outside this adoption.

<a id="aud-hist-013"></a>

## `AUD-HIST-013` — Qualified independent-mode candidate history

[Original candidate 210](fermi-dirac-isolated-history.md#fermi-val-210) belongs to the preserved `work/parameterized-character-mixer` checkout at HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its exact dirty inventory. The historical text, source/test/log hashes and temporary locators remain unchanged. Its reference to 209 is donor-local compression history, not canonical validation 209. Original log paths are not recovered or reauthenticated, and original 211/212 are not included.

[AUD-SRC-083](source-library-provenance.md#aud-src-083) owns bounded internal/native provenance; [AUD-VAL-235](trusted-base-audit.md#aud-val-235) owns fresh independent-mode build, five controls, complete named Audit, private/generated owner enumeration, native lint/style and source/document/preservation checks. Ten supplied public rows and eighteen source declarations are selectively preserved. This qualification assigns no current validation ID to original 210 and creates no new scientific, source-reading or upstream acceptance. Root-linked declaration manifests alone assign status.

<a id="aud-hist-014"></a>

## `AUD-HIST-014` — Qualified finite chemical-potential candidate history

[Original candidate 211](chemical-potential-isolated-history.md#chemical-val-211) is preserved verbatim from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus exact dirty inventory. Historical source/test/log hashes and temporary paths retain their original meaning; the original reference to 210 is donor-local [independent-mode history](fermi-dirac-isolated-history.md#fermi-val-210), not canonical validation 210. Original logs are not recovered or reauthenticated and no thermal-density neighbor is included.

[AUD-SRC-084](source-library-provenance.md#aud-src-084) owns bounded internal/native provenance; [AUD-VAL-236](trusted-base-audit.md#aud-val-236) owns fresh affected build, five controls, complete named Audit, owner enumeration, native lint/style, document inspection and preservation checks. Five public rows and all ten source declarations are selectively preserved. This assigns no current validation ID to original 211 and establishes no new numerical root, material normalization, scientific, publication or upstream acceptance. Root-linked manifests alone assign declaration status.

<a id="aud-hist-015"></a>

## `AUD-HIST-015` — Qualified thermal-trace candidate history

[Original candidate 212](thermal-density-isolated-history.md#thermal-val-212) is preserved verbatim from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus exact dirty inventory. Its reference to 211 is donor-local [chemical-potential history](chemical-potential-isolated-history.md#chemical-val-211), not canonical validation 211. Its aggregate Audit attempt was interrupted and was not a full axiom replay; the separate five-report focused result and historical paths/hashes retain their original scope. No old temporary log is recovered or reauthenticated.

[AUD-SRC-085](source-library-provenance.md#aud-src-085) owns bounded internal/native provenance; [AUD-VAL-237](trusted-base-audit.md#aud-val-237) owns the fresh affected build, three controls, complete named Audit, owner enumeration, native lint/style and document/preservation evidence. Seven public rows and declarations are preserved with only an already-adopted import-path mapping. This does not assign a current validation ID to original 212, repair its interrupted history, authenticate external data or establish material/runtime/scientific/upstream acceptance. Root-linked manifests alone assign status.
