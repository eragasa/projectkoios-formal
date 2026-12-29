# Trusted-base audit

This file defines the trust boundary and records current validation evidence. Superseded and
tranche-specific evidence is preserved in [`validation-history.md`](validation-history.md).

## Trusted base

The trusted base is explicit and versioned.

- Lean 4.36.0 kernel and `lean-toolchain`.
- Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
- Physlib package revision `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, exposing the
  `Physlib`, `PhyslibAlpha`, and `QuantumInfo` Lean libraries.
- Selected FloatLib `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c` binary64 decode/real-semantics APIs and LeanCert `9a8e32901dc4606b6cfc5769fc35a6801a5662a6` public checked-bound APIs; the accepted profile excludes admitted/unchecked/native-router surfaces and is not whole-library or backend acceptance.
- All resolved transitive revisions in `lake-manifest.json`.
- Repository Lean declarations under `ProjectKoios/`.
- Audit scripts as evidence producers, not logical axioms.

## Policy

Formal status requires visible assumptions and admissions checks.

- No repository scientific axioms.
- No hidden `sorry`, `admit`, or equivalent admissions.
- No `proved` status without a named `#print axioms` report.
- Report classical axioms exactly.
- Document soundness boundaries for reflection, native computation, generated code, or external solvers.
- Treat builds as compilation evidence only.

## Required gates

Validation is proportional to the changed trust surface.

| Layer | Check |
|---|---|
| Pins | `./scripts/check-pins.py` |
| Affected Lean targets | compile every changed module, its bounded affected consumers, and the smallest relevant audit target; not required for documentation-only changes unless a formal-status or reproducibility claim must be replayed |
| Repository-wide build | `lake build` only for toolchain/dependency, Lake/package, namespace-root, unbounded shared-foundation, ambiguous targeted-coverage, release/publication, or explicit-request gates |
| Admissions and audit coverage | `./scripts/audit.sh` for Lean changes and any changed formal-status claim |
| Named axioms | `ProjectKoios/Audit.lean` for new or changed proved declarations |
| Vendored source-only FFI | `scripts/check-vendor.py`, selected `SciLean`/`LeanBLAS` builds and `tests/lean/VendorFFI.lean` through `scripts/audit.sh`; opaque logical bodies do not verify their native replacements |
| Manifest | compare changed declarations with `docs/theorem-manifest.md` |
| Crosswalk | compare changed source revision, statement, and assumptions |
| Generated state | confirm build products remain ignored and untracked |

## Build reuse

Targeted and repository-wide evidence have different scopes and must be labeled honestly.

- Identify evidence by source tree, `lean-toolchain`, and `lake-manifest.json`.
- Reuse `.lake` and immutable dependency materialization.
- Prefer one persistent clean integration worktree.
- Run `lake update` only for dependency changes.
- Compile every changed module and its bounded affected consumers during development or promotion.
- Do not require a repository-wide build merely because an otherwise bounded source tree changed.
- Except when freezing a release or publication snapshot, when toolchain and dependency identity are unchanged, combine prior repository-wide evidence with exact affected-target and audit checks for descendant trees. A frozen release or publication snapshot requires a repository-wide build of that exact tree.
- Escalate to a full build when the affected set cannot be bounded reliably, targeted validation fails, a release/publication snapshot is frozen, or an operator/reviewer requests it.
- Reuse results after unchanged staging, commit, or byte-identical merge.
- Never report affected-target compilation as a full repository build.

## Publication-facing gate

Record:

1. fully qualified declaration;
2. exact Lean type;
3. immutable source and locator;
4. assumption delta;
5. direct proof dependencies;
6. axiom report;
7. pin and validation results, distinguishing targeted compilation from repository-wide builds; and
8. external certificate or numerical obligations.

## Current Physlib-backed formalization evidence

The adopted pins are identified above. Targeted, repository-wide, audit, and generated-document
evidence have distinct scopes and are not interchangeable.

Evidence context at the recorded validation runs:

- branch: `review/conjugate-linear-coordinate-algebra`;
- committed base at the start of the validated development tree:
  `526fbc11772411fab273e662b3b6e4f2eff3b5f4`;
- validation-tree status: an uncommitted descendant with broad formal and documentation changes, so
  the affected-target rows below are bounded development evidence rather than an immutable
  release-tree attestation;
- `lean-toolchain` SHA-256:
  `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`;
- `lake-manifest.json` SHA-256:
  `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`; and
- `lakefile.toml` SHA-256:
  `b7cd33fa996f803dffae8d96218c8b5e4d71a511bc7487a697984f5208531298`.

The command row and stated scope, not the phrase “current formal source tree,” determine what each
record establishes. A release or publication snapshot still requires immutable exact-tree evidence.

| Evidence ID | Source tree | Command or target | Result and scope |
|---|---|---|---|
| <a id="aud-val-001"></a>`AUD-VAL-001` | current formal source tree | `lake build ProjectKoios.QuantumMechanics.Operator.Schrodinger`; `...Operator.Hydrogen` | passed, 6,622 and 6,634 jobs; affected operator targets only |
| <a id="aud-val-002"></a>`AUD-VAL-002` | current formal source tree | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.Continuum` | passed at 6,692, 6,696, and 6,708 jobs as the bounded bridge grew; affected oscillator target only |
| <a id="aud-val-003"></a>`AUD-VAL-003` | current formal source tree | `lake build ProjectKoios.QuantumMechanics.Fourier.IntegralInjectivity` | passed, 5,897 jobs; affected Fourier target only |
| <a id="aud-val-004"></a>`AUD-VAL-004` | current formal source tree | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.QuantumSystem` | passed, 6,712 jobs; affected packaging target only |
| <a id="aud-val-005"></a>`AUD-VAL-005` | current formal source tree | `lake build ProjectKoios.QuantumMechanics.Evolution.Schrodinger` | passed, 5,668 jobs; affected evolution target only |
| <a id="aud-val-006"></a>`AUD-VAL-006` | current formal source tree | continuum-density target and bounded audit target | passed, 6,538 and 8,630 jobs |
| <a id="aud-val-007"></a>`AUD-VAL-007` | current formal source tree | finite QuantumInfo target/root, `ProjectKoios.QuantumMechanics`, and audit target | passed, 6,672, 7,298, and 8,858 jobs |
| <a id="aud-val-008"></a>`AUD-VAL-008` | current formal source tree | angular-momentum target/root, `ProjectKoios.QuantumMechanics`, and audit target | passed, 7,428, 7,972, and 8,982 jobs |
| <a id="aud-val-009"></a>`AUD-VAL-009` | exact convention-root integration tree | repository-wide `lake build` | passed, 8,555 jobs; this is not a full build of later descendant trees |
| <a id="aud-val-010"></a>`AUD-VAL-010` | current dependency identity | `python3 scripts/check-pins.py` | passed with 10 immutable resolved revisions |
| <a id="aud-val-011"></a>`AUD-VAL-011` | current formal source tree | `python3 scripts/check-audit-coverage.py` | passed with 1,351 proved theorem/lemma rows and 1,355 unique named axiom reports |
| <a id="aud-val-012"></a>`AUD-VAL-012` | formal working tree at the recorded run | `bash scripts/audit.sh` | passed; the later audit-document reorganization is documentation-only |
| <a id="aud-val-013"></a>`AUD-VAL-013` | current dossier tree at the recorded run | whole-repository proof-compendium rebuild | passed for 371 dossiers, one source-defined schematic, and 85 labeled generated inventory fallbacks |
| <a id="aud-val-014"></a>`AUD-VAL-014` | newly audited declaration set | named `#print axioms` reports | only `propext`, `Classical.choice`, and `Quot.sound` |
| <a id="aud-val-015"></a>`AUD-VAL-015` | current documentation descendant, 2026-11-27 | `git diff --check`; local Markdown path and anchor checks | passed; zero broken local Markdown paths and zero broken checked anchors after the audit split |
| <a id="aud-val-016"></a>`AUD-VAL-016` | current formal source tree with induced `SO(3)` spin covariance | `lake build ProjectKoios.QuantumMechanics.FiniteDimensional.SpinSO3Covariance`; `...FiniteDimensional`; `ProjectKoios.QuantumMechanics`; `ProjectKoios.Audit` | passed with 7,244, 7,258, 8,394, and 9,328 jobs respectively; affected module, aggregate, quantum-mechanics root, and audit target |
| <a id="aud-val-017"></a>`AUD-VAL-017` | `QM-SPIN-SO3-LEM-001` through `LEM-012` | named `#print axioms` reports | only `propext`, `Classical.choice`, and `Quot.sound` |
| <a id="aud-val-018"></a>`AUD-VAL-018` | current formal source tree with induced `SO(3)` spin covariance | `bash scripts/audit.sh` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, and successful replay of `ProjectKoios/Audit.lean` |
| <a id="aud-val-019"></a>`AUD-VAL-019` | current induced-`SO(3)` documentation descendant | `git diff --check`; repository-local Markdown path and checked-anchor scan | passed; zero whitespace errors, zero broken local Markdown paths, and zero broken checked Markdown anchors |
| <a id="aud-val-020"></a>`AUD-VAL-020` | current finite global-collinearity source tree | `lake build ProjectKoios.QuantumMechanics.FiniteDimensional.SpinGlobalCollinearity`; `...FiniteDimensional` | passed with 7,246 and 7,260 jobs; affected module and finite-dimensional aggregate |
| <a id="aud-val-021"></a>`AUD-VAL-021` | current representative-safe continuum spin-density source tree | `lake build ProjectKoios.QuantumMechanics.SpinDensity.Continuum`; `...SpinDensity`; `ProjectKoios.QuantumMechanics`; `ProjectKoios.Audit` | passed with 7,248, 7,250, 8,400, and 9,332 jobs; affected module, narrow root, quantum-mechanics root, and audit target |
| <a id="aud-val-022"></a>`AUD-VAL-022` | `QM-SPIN-GLOBAL-COLLINEAR-LEM-001` through `LEM-009` and `QM-SPIN-DENSITY-CONTINUUM-LEM-001` through `LEM-025` | named `#print axioms` reports | only `propext`, `Classical.choice`, and `Quot.sound` |
| <a id="aud-val-023"></a>`AUD-VAL-023` | current finite/global and continuum spin-density source tree | `bash scripts/audit.sh` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, and successful replay of `ProjectKoios/Audit.lean` |
| <a id="aud-val-024"></a>`AUD-VAL-024` | current finite/global and continuum spin-density documentation descendant | `git diff --check`; repository-local Markdown path and checked-anchor scan | passed; zero whitespace errors, zero broken local Markdown paths, and zero broken checked Markdown anchors |
| <a id="aud-val-025"></a>`AUD-VAL-025` | current continuum spinor-to-scalar Kohn--Sham binding tree | `lake build ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity`; `ProjectKoios.DensityFunctionalTheory`; `ProjectKoios.Audit` | passed with 7,554, 7,566, and 9,334 jobs; affected module, density-functional root, and audit target |
| <a id="aud-val-026"></a>`AUD-VAL-026` | `DFT-KS-SPIN-CONTINUUM-LEM-001` through `LEM-006` | named `#print axioms` reports | only `propext`, `Classical.choice`, and `Quot.sound` |
| <a id="aud-val-027"></a>`AUD-VAL-027` | exact current continuum spin-density and Kohn--Sham binding tree | repository-wide `lake build` | passed with 9,365 jobs; exact full-tree build required because the density-functional namespace root changed |
| <a id="aud-val-028"></a>`AUD-VAL-028` | exact current continuum spin-density and Kohn--Sham binding tree | `bash scripts/audit.sh` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, and successful replay of `ProjectKoios/Audit.lean` |
| <a id="aud-val-029"></a>`AUD-VAL-029` | current continuum spin-density and Kohn--Sham documentation descendant | `git diff --check`; repository-local Markdown path and checked-anchor scan | passed; zero whitespace errors, zero broken local Markdown paths, and zero broken checked Markdown anchors |
| <a id="aud-val-030"></a>`AUD-VAL-030` | current proof-document and spin-density schematic tree | whole-repository proof-compendium rebuild; direct Mermaid rendering of the four new source-defined schematics | passed for 371 dossiers, one dossier-owning source-defined schematic, 85 generated inventory fallbacks, and all four new source-defined Mermaid blocks; output remained under `/tmp` |
| <a id="aud-val-031"></a>`AUD-VAL-031` | current finite/continuum spin-density separation tree | `lake build ProjectKoios.QuantumMechanics.FiniteDimensional.SpinorDensityMatrix`; `...FiniteDimensional`; `...SpinDensity.Continuum`; `...KohnSham.ContinuumSpinDensity`; `ProjectKoios.Audit` | passed with 5,501, 7,322, 7,310, 7,556, and 9,336 jobs; decoupled finite pointwise module, finite aggregate, continuum lift, DFT binding, and audit target |
| <a id="aud-val-032"></a>`AUD-VAL-032` | `QM-SPIN-DENSITY-FINITE-LEM-001` through `LEM-006`, `QM-SPIN-DENSITY-CONTINUUM-LEM-026` through `LEM-029`, and `DFT-KS-SPIN-CONTINUUM-LEM-007` through `LEM-010` | named `#print axioms` reports | only `propext`, `Classical.choice`, and `Quot.sound` |
| <a id="aud-val-033"></a>`AUD-VAL-033` | exact current finite/continuum spin-density separation tree | repository-wide `lake build` | passed with 9,367 jobs; exact full-tree build required because the finite-dimensional namespace root changed |
| <a id="aud-val-034"></a>`AUD-VAL-034` | exact current finite/continuum spin-density separation tree | `bash scripts/audit.sh` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, and successful replay of `ProjectKoios/Audit.lean` |
| <a id="aud-val-035"></a>`AUD-VAL-035` | current finite/continuum separation documentation and schematic descendant | `git diff --check`; repository-local Markdown path and checked-anchor scan; direct Mermaid rendering | passed with zero whitespace errors, zero broken local Markdown paths, zero broken checked anchors, all five current spin-density schematics rendered under `/tmp`, and all three Mermaid blocks in `docs/roadmap.md` and `docs/module-layout.md` rendered under `/tmp` |
| <a id="aud-val-036"></a>`AUD-VAL-036` | current finite and representative-safe continuum density-stability descendant | `lake build ProjectKoios.QuantumMechanics.FiniteDimensional.SpinorDensityMatrix ProjectKoios.QuantumMechanics.SpinDensity.Continuum ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity`; `lake build ProjectKoios.Audit` | passed with 7,556 and 9,336 jobs; affected finite algebra, continuum Hölder stability, bounded DFT consumer, and audit target only |
| <a id="aud-val-037"></a>`AUD-VAL-037` | `QM-SPIN-DENSITY-FINITE-LEM-007` and `QM-SPIN-DENSITY-CONTINUUM-LEM-030` through `LEM-035` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,358 proved theorem/lemma rows and 1,362 unique named reports |
| <a id="aud-val-038"></a>`AUD-VAL-038` | current finite and continuum density-stability descendant | `bash scripts/audit.sh`; `git diff --check` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, successful audit replay, and zero whitespace errors |
| <a id="aud-val-039"></a>`AUD-VAL-039` | current full-matrix and fixed-occupation density-error/convergence descendant | `lake build ProjectKoios.QuantumMechanics.SpinDensity.Continuum ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity`; `lake build ProjectKoios.QuantumMechanics.SpinDensity.Continuum ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity ProjectKoios.Audit` | passed with 7,556 and 9,336 jobs; affected continuum module, bounded DFT consumer, and audit target only |
| <a id="aud-val-040"></a>`AUD-VAL-040` | `QM-SPIN-DENSITY-CONTINUUM-LEM-036` through `LEM-049` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,372 proved theorem/lemma rows and 1,376 unique named reports |
| <a id="aud-val-041"></a>`AUD-VAL-041` | current full-matrix and fixed-occupation density-error/convergence descendant | `bash scripts/audit.sh`; `git diff --check` | passed; no repository-owned `sorry`, `admit`, or `axiom` marker, complete manifest/axiom-report coverage, successful audit replay, and zero whitespace errors |
| <a id="aud-val-042"></a>`AUD-VAL-042` | current explicit continuum-spinor finite-basis reconstruction tree | `lake build ProjectKoios.QuantumMechanics.SpinDensity.FiniteBasis ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,358 jobs; new module, changed narrow root, quantum-mechanics aggregate, and audit target |
| <a id="aud-val-043"></a>`AUD-VAL-043` | `QM-SPIN-DENSITY-BASIS-LEM-001` through `LEM-005` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,377 proved theorem/lemma rows and 1,381 unique named reports |
| <a id="aud-val-044"></a>`AUD-VAL-044` | exact current explicit continuum-spinor finite-basis reconstruction tree | repository-wide `lake build` | passed with 9,369 jobs; exact full-tree build required because the `SpinDensity` namespace root changed |
| <a id="aud-val-045"></a>`AUD-VAL-045` | current explicit continuum-spinor finite-basis reconstruction tree and documentation descendant | `bash scripts/audit.sh`; `git diff --check`; repository-owned Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/axiom-report coverage, successful audit replay, zero whitespace errors, and matching 178/178 Lean support-file inventory |
| <a id="aud-val-046"></a>`AUD-VAL-046` | current continuum-spinor projection/completeness-contract descendant | `lake build ProjectKoios.QuantumMechanics.SpinDensity.FiniteBasis ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,358 jobs; affected finite-basis module, bounded consumers, and audit target; namespace-root and dependency identity unchanged from `AUD-VAL-044` |
| <a id="aud-val-047"></a>`AUD-VAL-047` | `QM-SPIN-DENSITY-BASIS-LEM-006` through `LEM-009` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,381 proved theorem/lemma rows and 1,385 unique named reports |
| <a id="aud-val-048"></a>`AUD-VAL-048` | current continuum-spinor projection/completeness-contract descendant | `bash scripts/audit.sh`; `git diff --check` | passed; no repository-owned admission marker, complete manifest/axiom-report coverage, successful audit replay, and zero whitespace errors |
| <a id="aud-val-049"></a>`AUD-VAL-049` | current countable-Hilbert-basis spin-density reconstruction tree | `lake build ProjectKoios.QuantumMechanics.SpinDensity.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,360 jobs; new Hilbert-basis adapter, changed narrow root, bounded aggregate consumers, and audit target |
| <a id="aud-val-050"></a>`AUD-VAL-050` | `QM-SPIN-DENSITY-HILBERT-LEM-001` through `LEM-007` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,388 proved theorem/lemma rows and 1,392 unique named reports |
| <a id="aud-val-051"></a>`AUD-VAL-051` | countable-Hilbert-basis spin-density reconstruction formal tree before a documentation-only wording correction | repository-wide `lake build` | passed with 9,371 jobs; full-tree build required because the `SpinDensity` namespace root changed; the subsequent wording-only descendant did not alter declarations or imports |
| <a id="aud-val-052"></a>`AUD-VAL-052` | current countable-Hilbert-basis spin-density reconstruction documentation descendant | `bash scripts/audit.sh`; `git diff --check`; repository-owned Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/axiom-report coverage, successful audit replay, zero whitespace errors, and matching 179/179 Lean support-file inventory |
| <a id="aud-val-053"></a>`AUD-VAL-053` | current one-dimensional oscillator/Hermite Hilbert-basis and spin-density binding tree | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,364 jobs; two new modules, changed harmonic-oscillator and spin-density roots, bounded aggregate consumers, and audit target |
| <a id="aud-val-054"></a>`AUD-VAL-054` | `QHO-HILBERT-LEM-001` through `LEM-003` and `QM-SPIN-DENSITY-OSCILLATOR-LEM-001` through `LEM-004` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,395 proved theorem/lemma rows and 1,399 unique named reports |
| <a id="aud-val-055"></a>`AUD-VAL-055` | exact current one-dimensional oscillator/Hermite Hilbert-basis and spin-density binding tree | repository-wide `lake build` | passed with 9,375 jobs; exact full-tree build required because the harmonic-oscillator and spin-density namespace roots changed |
| <a id="aud-val-056"></a>`AUD-VAL-056` | current one-dimensional oscillator/Hermite Hilbert-basis and spin-density binding documentation descendant | `bash scripts/audit.sh`; `git diff --check`; repository-owned Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/axiom-report coverage, successful audit replay, zero whitespace errors, and matching 181/181 Lean support-file inventory |
| <a id="aud-val-057"></a>`AUD-VAL-057` | current finite-basis scalar Kohn--Sham spinor-density convergence tree | `lake build ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,348 jobs; new DFT convergence module, changed density-functional root, and audit target |
| <a id="aud-val-058"></a>`AUD-VAL-058` | `DFT-KS-SPIN-BASIS-LEM-001` through `LEM-010` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,405 proved theorem/lemma rows and 1,409 unique named reports |
| <a id="aud-val-059"></a>`AUD-VAL-059` | exact current finite-basis scalar Kohn--Sham spinor-density convergence tree | repository-wide `lake build` | passed with 9,377 jobs; exact full-tree build required because the density-functional namespace root changed |
| <a id="aud-val-060"></a>`AUD-VAL-060` | current finite-basis scalar Kohn--Sham spinor-density convergence tree and documentation descendant | `bash scripts/audit.sh`; `git diff --check`; repository-owned Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/axiom-report coverage, successful audit replay, zero whitespace errors, and matching 182/182 Lean support-file inventory |
| <a id="aud-val-061"></a>`AUD-VAL-061` | uncommitted quantitative Hilbert truncation descendant based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.SpinDensity.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,368 jobs; two changed mathematical modules, bounded consumers, and audit target; targeted evidence only, reusing `AUD-VAL-059` full-build evidence with unchanged roots, toolchain, and dependencies |
| <a id="aud-val-062"></a>`AUD-VAL-062` | `QM-SPIN-DENSITY-HILBERT-LEM-008` through `LEM-015` and `DFT-KS-SPIN-BASIS-LEM-011` through `LEM-016` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | only `propext`, `Classical.choice`, and `Quot.sound` in all 14 new reports; coverage passed with 1,419 proved rows and 1,423 unique named reports |
| <a id="aud-val-063"></a>`AUD-VAL-063` | same quantitative truncation source tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, successful audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 182/182 Lean support files |
| <a id="aud-val-064"></a>`AUD-VAL-064` | quantitative Hilbert and DFT module schematics and changed documentation | direct `mmdc` rendering using installed Chrome; local Markdown path and explicit audit-anchor scan | both new source-defined schematics rendered, all checked local paths and explicit audit anchors passed; generated `.mmd`, `.svg`, configuration, and logs remain under `/tmp` |
| <a id="aud-val-065"></a>`AUD-VAL-065` | uncommitted weighted coefficient-moment rate descendant based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.SpinDensity.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,368 jobs; changed mathematical modules, bounded consumers, and audit target only; roots, toolchain, and dependency identity unchanged, reusing `AUD-VAL-059` full-build evidence rather than claiming a new full build |
| <a id="aud-val-066"></a>`AUD-VAL-066` | `QM-SPIN-DENSITY-HILBERT-LEM-016` through `LEM-022` and `DFT-KS-SPIN-BASIS-LEM-017/018` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 9 new reports use only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,428 proved rows and 1,432 unique named reports |
| <a id="aud-val-067"></a>`AUD-VAL-067` | same weighted moment-rate source tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 182/182 Lean support files |
| <a id="aud-val-068"></a>`AUD-VAL-068` | weighted moment-rate module schematics and changed documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | both updated source-defined schematics rendered; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-069"></a>`AUD-VAL-069` | uncommitted oscillator selected-closure-domain rate descendant based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,368 jobs; three changed mathematical modules, bounded aggregate consumers, and audit target only; roots/toolchain/dependency identity unchanged, reusing `AUD-VAL-059` full-build evidence |
| <a id="aud-val-070"></a>`AUD-VAL-070` | `QHO-HILBERT-LEM-004` through `LEM-012`, `QM-SPIN-DENSITY-OSCILLATOR-LEM-005` through `LEM-008`, and `DFT-KS-SPIN-BASIS-LEM-019` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 14 new reports use only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,442 proved rows and 1,446 unique named reports |
| <a id="aud-val-071"></a>`AUD-VAL-071` | same oscillator closure-domain source tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 182/182 Lean support files |
| <a id="aud-val-072"></a>`AUD-VAL-072` | oscillator closure-domain module schematics and changed documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | all three source-defined schematics rendered; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-073"></a>`AUD-VAL-073` | uncommitted oscillator graph-norm/energy-expectation descendant based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,368 jobs after schematic-label fixes; two changed mathematical modules, bounded consumers, and audit target only; roots/toolchain/dependency identity unchanged, reusing `AUD-VAL-059` full-build evidence |
| <a id="aud-val-074"></a>`AUD-VAL-074` | `QHO-HILBERT-LEM-013` through `LEM-023` and `QM-SPIN-DENSITY-OSCILLATOR-LEM-009` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 12 new reports use only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,454 proved rows and 1,458 unique named reports |
| <a id="aud-val-075"></a>`AUD-VAL-075` | same oscillator graph/energy source tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 182/182 Lean support files |
| <a id="aud-val-076"></a>`AUD-VAL-076` | oscillator graph/energy source schematics and changed documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | both updated source-defined schematics rendered after replacing a reserved Mermaid node identifier; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-077"></a>`AUD-VAL-077` | uncommitted quantitative oscillator energy descendant based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.HilbertBasis ProjectKoios.QuantumMechanics.SpinDensity.OscillatorBasis ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteBasisSpinDensity ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics.SpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | passed with 9,368 jobs; changed oscillator module, bounded consumers, and audit target only; namespace roots/toolchain/dependency identity unchanged, reusing `AUD-VAL-059` full-build evidence |
| <a id="aud-val-078"></a>`AUD-VAL-078` | `QHO-HILBERT-LEM-024` through `LEM-034` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 11 new reports use only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,465 proved rows and 1,469 unique named reports |
| <a id="aud-val-079"></a>`AUD-VAL-079` | same quantitative oscillator energy source tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 182/182 Lean support files |
| <a id="aud-val-080"></a>`AUD-VAL-080` | quantitative oscillator energy schematic and changed documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | updated source-defined schematic rendered; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-081"></a>`AUD-VAL-081` | uncommitted finite oscillator spectral-compression tree based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.FiniteSpectralCompression ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,368 jobs; new module, changed oscillator root, bounded quantum-mechanics consumer, and audit target |
| <a id="aud-val-082"></a>`AUD-VAL-082` | `QHO-FINITE-SPECTRAL-LEM-001` through `LEM-008` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 8 new reports use only `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,473 proved rows and 1,477 unique named reports |
| <a id="aud-val-083"></a>`AUD-VAL-083` | exact current finite oscillator spectral-compression formal source tree | repository-wide `lake build` | passed with 9,379 jobs; exact full-tree build required because the harmonic-oscillator namespace root changed; toolchain and dependency identity unchanged |
| <a id="aud-val-084"></a>`AUD-VAL-084` | same finite spectral-compression tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 183/183 Lean support files |
| <a id="aud-val-085"></a>`AUD-VAL-085` | finite spectral-compression source schematic and updated module-layout diagram/documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | both schematic blocks rendered; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-086"></a>`AUD-VAL-086` | uncommitted finite oscillator residual tree based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.FiniteSpectralResidual ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,370 jobs; new module, changed oscillator root, bounded quantum-mechanics consumer, and audit target |
| <a id="aud-val-087"></a>`AUD-VAL-087` | `QHO-FINITE-RESIDUAL-LEM-001` through `LEM-011` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 11 new reports use exactly `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,484 proved rows and 1,488 unique named reports |
| <a id="aud-val-088"></a>`AUD-VAL-088` | exact current finite oscillator residual formal source tree | repository-wide `lake build` | passed with 9,381 jobs; exact full-tree build required because the harmonic-oscillator namespace root changed; toolchain and dependency identity unchanged |
| <a id="aud-val-089"></a>`AUD-VAL-089` | same finite oscillator residual tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 184 Lean support files / 184 checklist entries |
| <a id="aud-val-090"></a>`AUD-VAL-090` | finite residual source schematic and updated module-layout diagram/documentation | direct `mmdc` rendering with installed Chrome; local Markdown path and explicit audit-anchor scan | both schematic blocks rendered; checked local paths and explicit audit anchors passed; generated diagrams/configuration/logs remain under `/tmp` |
| <a id="aud-val-091"></a>`AUD-VAL-091` | uncommitted exact-data residual-certificate tree based at `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`; source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.FiniteSpectralResidual ProjectKoios.QuantumMechanics.HarmonicOscillator.FiniteResidualCertificate ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics ProjectKoios.Audit` | passed with 9,372 jobs; both changed mathematical modules, oscillator root, bounded quantum-mechanics consumer, and audit target |
| <a id="aud-val-092"></a>`AUD-VAL-092` | `QHO-FINITE-RESIDUAL-LEM-012` and `QHO-RESIDUAL-CERT-LEM-001` through `LEM-017` | named `#print axioms` reports; `python3 scripts/check-audit-coverage.py` | all 18 new reports use exactly `propext`, `Classical.choice`, and `Quot.sound`; coverage passed with 1,502 proved rows and 1,506 unique named reports; no native-computation proof primitive added |
| <a id="aud-val-093"></a>`AUD-VAL-093` | exact current residual-certificate formal source tree | repository-wide `lake build` | passed with 9,383 jobs; full-tree gate required by the changed harmonic-oscillator namespace root; toolchain and dependency identity unchanged |
| <a id="aud-val-094"></a>`AUD-VAL-094` | same exact-data residual-certificate tree | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `git diff --check`; Lean file/checklist count | passed; no repository-owned admission marker, complete manifest/report coverage, audit replay, 10 immutable dependency revisions, zero whitespace errors, and matching 185 Lean support files / 185 checklist entries |
| <a id="aud-val-095"></a>`AUD-VAL-095` | exact-data checker fixtures, both changed source schematics, module-layout diagram, and documentation | six exact `#eval` checker cases and computed fixture mass/budget; fixture proofs via `decide +kernel`; direct `mmdc` rendering; local Markdown path/audit-anchor scan | execution returned mass/budget `(6, 99/2)` and `[true, false, false, false, false, true]` for the six cases; acceptance/rejection proofs are kernel-checked, not inferred from execution; all three schematic blocks rendered and checked paths/anchors passed; artifacts remain under `/tmp` |
| <a id="aud-val-096"></a>`AUD-VAL-096` | pinned oscillator reuse audit; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib package `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` | source/declaration inspection plus `lake build PhyslibAlpha.QuantumMechanics.HarmonicOscillator.Vacuum PhyslibAlpha.QuantumMechanics.QuantumHarmonicOscillator` | bounded dependency API build passed with 6,723 jobs; public Schwartz ladder/vacuum APIs verified; sequence-module compilation does not imply public exports or continuum identification; no owner-source mutation, pin change, repository-wide build, or API adoption |
| <a id="aud-val-097"></a>`AUD-VAL-097` | temporary `QhoReuseProbe.lean` and `QhoAlphaExportsProbe.lean`, reproduced and hashed in the oscillator reuse map | `lake env lean /tmp/QhoReuseProbe.lean`; `lake env lean /tmp/QhoAlphaExportsProbe.lean`; three named axiom reports | canonical closure identity and eigenstate basis checks passed; legacy Hermite coefficient-map candidate kernel-checked; all three reports use only `propext`, `Classical.choice`, and `Quot.sound`; export inspection confirms examined raw-sequence names are private; no repository declaration or manifest row promoted |
| <a id="aud-val-098"></a>`AUD-VAL-098` | documentation-only oscillator reuse map and linked records | local Markdown path/audit-anchor checks; embedded probe/hash comparison; `python3 scripts/check-pins.py`; `python3 scripts/check-audit-coverage.py`; `git diff --check`; 14 oscillator/root/audit source-baseline comparisons | passed; pins unchanged, 1,502 proved rows / 1,506 reports unchanged, all 14 scoped Lean sources byte-identical; reuses full-build evidence `AUD-VAL-093` rather than implying a new full build; no publication/scientific authority follows |
| <a id="aud-val-099"></a>`AUD-VAL-099` | documentation-only wave for `SpinDensity/FiniteBasis`, `FiniteDimensional/SpinorDensityMatrix`, `FiniteDimensional/SpinSO3Covariance`, and `KohnSham/ContinuumSpinDensity`; source hashes below | module/declaration review; comparison against pre-edit copies after stripping nested/line comments and normalizing whitespace; attached declaration-ID comparison | non-comment Lean code unchanged in all four modules; all 52 public declaration IDs preserved; required overview/key-results/contents/references sections and lettered section structure checked; no namespace/import/proposition/proof migration |
| <a id="aud-val-100"></a>`AUD-VAL-100` | the four source-defined proof schematics | direct `mmdc` rendering with installed Chrome; mathematical dependency/assumption rereview | all four compact, portrait-oriented diagrams rendered; fixed real weights, conditional componentwise convergence, supplied projection completeness, nonnegative-weight positivity, component-norm-square normalization, and occupation-sum hypotheses remain explicit; no generated diagrams tracked |
| <a id="aud-val-101"></a>`AUD-VAL-101` | same documentation wave, based at uncommitted HEAD `bdbb0b3d7843a7080f84df4735b30887aba5e6a4` | `lake build ProjectKoios.QuantumMechanics.SpinDensity.FiniteBasis ProjectKoios.QuantumMechanics.FiniteDimensional.SpinorDensityMatrix ProjectKoios.QuantumMechanics.FiniteDimensional.SpinSO3Covariance ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumSpinDensity ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | affected-target build passed with 9,374 jobs; changed modules, bounded quantum-mechanics/DFT consumers, and audit target; not a new repository-wide build |
| <a id="aud-val-102"></a>`AUD-VAL-102` | same documentation wave and task records | `bash scripts/audit.sh`; pin and coverage checks; 38 existing named lemma reports; local Markdown path/audit-anchor, whitespace, and checklist checks | passed; 1,502 proved rows / 1,506 reports unchanged; all 38 scoped public lemma reports use exactly `propext`, `Classical.choice`, and `Quot.sound`; 10 immutable revisions unchanged; task progress 4/185, not whole-repository documentation completion; temporary artifacts remain under `/tmp` |
| <a id="aud-val-103"></a>`AUD-VAL-103` | aggregate uncommitted milestone based at HEAD `bdbb0b3d7843a7080f84df4735b30887aba5e6a4`: 20 modified tracked paths and 15 untracked files | all-candidate scope/diff, declaration/API, import, provenance, documentation, and assumption review; comparison with pre-review copies | 271 new manifest declarations (217 proved lemmas, 54 other declarations) match the public source surface; existing manifest identities/kinds/statuses preserved; 184 local modules have no missing imports or cycles; documentation-only corrections in nine source modules preserve non-comment code in all 19 candidate Lean files |
| <a id="aud-val-104"></a>`AUD-VAL-104` | same aggregate milestone; all 19 candidate Lean source hashes below | `lake build ProjectKoios.QuantumMechanics ProjectKoios.DensityFunctionalTheory ProjectKoios.Audit` | affected-target build passed with 9,374 jobs; changed modules, bounded quantum-mechanics/DFT consumers, and audit target; reuses repository-wide evidence `AUD-VAL-093` with unchanged toolchain/dependencies rather than claiming another full build or immutable release tree |
| <a id="aud-val-105"></a>`AUD-VAL-105` | same aggregate milestone | `bash scripts/audit.sh`; `python3 scripts/check-pins.py`; `python3 scripts/check-audit-coverage.py`; actual named-report inspection | passed; no repository-owned admission markers; 1,502 proved rows and 1,506 unique replayed named reports; all 217 new lemma reports use exactly `propext`, `Classical.choice`, and `Quot.sound`; 10 immutable revisions unchanged, with matching clean tracked-source/detached checkouts (untracked/ignored build state excluded) |
| <a id="aud-val-106"></a>`AUD-VAL-106` | same 35-path milestone and bounded documentation descendants | 13 new substantive-module schematics and 3 documentation diagrams rendered with `mmdc`; 80 local Markdown path/anchor checks plus source-hash, whitespace, checklist, credential-pattern, generated-state, and local Git-scope checks | passed; all 35 paths are expected text sources/documents, with no symlinks, binary/generated candidate files, or credential-pattern matches; 185 Lean support files/checklist entries and 4 completed task entries retained; nothing staged, committed, fetched, or pushed; cached upstream comparison has 13 existing outgoing commits, not a fresh remote or server-policy attestation |
| <a id="aud-val-107"></a>`AUD-VAL-107` | separately authorized Hermite reuse pass based at HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, initially clean | pinned Physlib source inspection; scratch bridge/lowering/recurrence/ODE probe; old/new declaration and manifest comparison; full source-documentation review | adds only `QHO-HERMITE-LEM-012`; all seven old definition bodies and twenty old declaration names/kinds/statements/IDs preserved; public lowering and three-term recurrence reuse Physlib; ODE uses mapped lowering plus differentiated preserved raising recurrence; historical residual hypothesis retained; no normalized physical-eigenstate identification |
| <a id="aud-val-108"></a>`AUD-VAL-108` | Hermite module and all bounded import-graph consumers, identified by source hashes below | `lake build ProjectKoios.QuantumMechanics.HarmonicOscillator.HermiteEigenfunction ProjectKoios.QuantumMechanics.HarmonicOscillator.TruncationDistortion ProjectKoios.QuantumMechanics.HarmonicOscillator ProjectKoios.QuantumMechanics ProjectKoios.Audit` | affected-target build passed with 9,372 jobs; exact five-module affected set checked; source proofs and current documentation compile; reuses repository-wide evidence `AUD-VAL-093` with unchanged toolchain/dependencies, not a new full build |
| <a id="aud-val-109"></a>`AUD-VAL-109` | same Hermite reuse source and audit driver | `bash scripts/audit.sh`; pin/coverage checks; actual named-report inspection and package checkout identity checks | passed; 1,503 proved manifest rows / 1,507 unique replayed named reports; all 14 Hermite lemma/theorem reports use exactly `propext`, `Classical.choice`, and `Quot.sound`; no repository-owned admission marker; ten unchanged immutable revisions with matching clean tracked-source/detached checkouts, excluding untracked/ignored build state |
| <a id="aud-val-110"></a>`AUD-VAL-110` | source schematic, two expanded Hermite dossiers, proof guidance/template/shared preamble, and source-doc task records | direct `mmdc` rendering; `latexmk` for two Hermite dossiers, the clearly unfilled template, and nine shared-preamble consumers (eight DFT wrappers plus their domain compendium); local paths/anchors, whitespace, checklist, source hashes, and generated-state checks | passed; complete textbook-style coefficient-map/lowering/ODE and Gaussian/product/eigenfunction arguments use literal `amsthm` environments; all twelve bounded TeX targets compile with no overfull boxes or undefined references; source checklist is 5/185, not whole-corpus migration; all generated artifacts remain under `/tmp`; no full-repository compendium, release, publication, commit, or push is performed |
| <a id="aud-val-111"></a>`AUD-VAL-111` | separately operator-authorized temporary export of exactly the DLSU Zwiebach book and dated errata; candidate `AUD-SRC-031` | metadata-only placeholder preflight; authorized two-file local export; sizes/hashes and title/copyright/publisher comparison; visual equation check on local book PDF pages 196--201 and dated errata inspection; bounded dossier/source revalidation | inspected work identifies MIT Press 2022, not a 2023 edition inferred from a filename; exact source locators and coordinate/energy/normalization deltas recorded without copying source assets into Formal; `ℰ/2` is the local eigenvalue; Lean statements, definitions, and proof bodies remain unchanged by the citation descendant; References identity/authority/evidence IDs unresolved; no catalog mutation, source-content edit, public redistribution, or completed governed literature crosswalk |
| <a id="aud-val-112"></a>`AUD-VAL-112` | operator-requested science-first revision of the Hermite pair, dossier guidance, and template; existing uncommitted work preserved | read-only inspection of Zwiebach §9.1 (9.1.1)--(9.1.7), local PDF page 195, and ground-state normalization (9.2.39)--(9.2.40), page 201; physics/convention rereview; before/after `amsthm` block and Lean-source comparisons | physics now precedes the statement/proof: explicit nondegenerate-equilibrium model, harmonic-validity regime, physical length/energy scales, Gaussian probability, zero-point energy, nodes, and controlled finite-basis use; audit metadata moved behind the argument; all original theorem/definition/lemma/corollary/proof blocks and all Lean bytes preserved; no new model-error bound, normalized-state identification, transition rule, or scientific-validation claim |
| <a id="aud-val-113"></a>`AUD-VAL-113` | operator-requested `.bib`/footnote provenance and science-first presentation descendant | `latexmk`/`biber` on the two Hermite dossiers and clearly unfilled template; citation-label/resource checks; mathematical-block, source-hash, local-link, whitespace, generated-state, and scope checks; rendered-page inspection | passed; source citations resolve from the local non-authoritative five-entry display bibliography and appear in footnotes, with no hand-written citation metadata tables; no overfull boxes, undefined references/citations, or Biber warnings in the three changed TeX targets; prior nine byte-identical shared-preamble consumer renders reused; prior affected-target/axiom evidence retained without another Lean or full-compendium build; no References mutation, canonical promotion, staging, commit, or push |
| <a id="aud-val-114"></a>`AUD-VAL-114` | operator-requested explicit Zwiebach-equation attribution, distinct statement formatting, and upright differentials | equation/notation comparison against the already inspected book pages 196--201; all twelve bounded TeX targets recompiled after shared-style adoption; bibliography, references, PDF destinations, preserved mathematical blocks/Lean bytes, dossier discovery, local links, whitespace, and exact twenty-path scope checks; rendered-page inspection | passed; central source equations are displayed with `Z`-prefixed book numbers and local transformations are distinguished; actual `amsthm` definitions/lemmas/corollaries/theorems retain their statements and counters while receiving restrained, labeled, breakable formatting; proofs stay plain; calculus differentials are upright, degree variables and formal `D` are unchanged; no overfull boxes, unresolved references/citations, duplicate PDF destinations, or Biber warnings; existing Lean/axiom evidence reused without a new Lean/full-compendium build; no owner mutation, canonical promotion, staging, commit, or push |

Bounded source identity for `AUD-VAL-061` through `AUD-VAL-064` (SHA-256):

- `ProjectKoios/QuantumMechanics/SpinDensity/HilbertBasis.lean`:
  `0bd749953e29e483f9bcc2fd5b45c44056b3a13c7a055d9004d601e07d82a008`;
- `ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisSpinDensity.lean`:
  `0fff4806ef20e27f52a3e0fe22829fc5a31fd7913d433580c12746330b495861`;
- `ProjectKoios/Audit.lean`:
  `c78fc3fca8b1e3867084172ee6aa1fb6ec07ff63f14c143192da754ab9d7e840`.

The `AUD-VAL-061` through `AUD-VAL-064` runs retain the `lean-toolchain` and `lake-manifest.json`
hashes recorded above. They are not a new repository-wide build, immutable release attestation,
computed tail certificate, convergence-rate bound, energy-convergence result, or publication/scientific
validation.

Bounded source identity for `AUD-VAL-065` through `AUD-VAL-068` (SHA-256):

- `ProjectKoios/QuantumMechanics/SpinDensity/HilbertBasis.lean`:
  `876cdb9e13847fbd836ece097a2cc92d2fb56af3ee6911b15e72c2dfafed5be3`;
- `ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisSpinDensity.lean`:
  `d4e9098196e18e125e7f6b9d8828d29c0853b4abae84cdbe50fa67d8f40399a9`;
- `ProjectKoios/Audit.lean`:
  `02414f3d49659be5b4f09da5cab67d3cba7b72e2abb88effac0248684ece81b0`.

These moment-rate runs retain the same toolchain and manifest hashes. They supersede the earlier
bounded module validation only for this descendant's changed surface. They establish conditional
cutoff rates under an explicit summable global moment contract, not a derived operator-domain
regularity condition, numerical moment/tail certificate, energy convergence, release attestation,
or publication/scientific validation. In particular, a total `tsum` upper bound without summability
is deliberately insufficient for the moment contract.

Bounded source identity for `AUD-VAL-069` through `AUD-VAL-072` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/HilbertBasis.lean`:
  `1c4aa182ff34060806e25a6ac9a09ab11ad2a1c83e1a759895d5dbf2b6375f10`;
- `ProjectKoios/QuantumMechanics/SpinDensity/OscillatorBasis.lean`:
  `b524aaa545b977a21abbbc201db1feb5aba3f21b8438a012911f52e8419b02a8`;
- `ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisSpinDensity.lean`:
  `233ae5da002575a3a727feb8140581c62e9b7df357b4ba6c5b664ba6cfc824a2`;
- `ProjectKoios/Audit.lean`:
  `7122f9738fa1c051590ee988e2dfb01ab15c8ea7fe3dd16e376c6d30782a9e77`.

These domain-rate runs retain the same toolchain/manifest hashes and supersede earlier bounded
validation only for this changed descendant surface. The selected operator is exactly
`Q.hamiltonian.closure`, already packaged by `oneDimensionalQuantumSystem`. The `p=2` global moment
is now derived from actual closure-domain membership and `‖H̄ψ‖²`, not assumed as independent
regularity. This does not characterize the closure domain conversely, identify the chosen Cayley
spectral measure with the Hilbert eigenbasis, bound an energy expectation, prove energy convergence,
certify numerical Hamiltonian norms, or establish scientific/publication authority. The affected-target
run is not a new full repository build.

Bounded source identity for `AUD-VAL-073` through `AUD-VAL-076` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/HilbertBasis.lean`:
  `896fd446c793293f5307760df6765f32df966a35f4f6c80b634beb4cadca091c`;
- `ProjectKoios/QuantumMechanics/SpinDensity/OscillatorBasis.lean`:
  `f99bfd019f422c3cc2f91e843cd84277158f1fb22ce0e404e0125cb372d6880f`;
- `ProjectKoios/Audit.lean`:
  `313acd15511caf00463261939a7bae9fd27022d82b52c4bbeb4ed5197b773f91`.

These graph/energy runs retain the same toolchain and manifest hashes and supersede earlier bounded
module validation only on this changed descendant surface. They now establish explicit sum
Hamiltonian graph-norm convergence and analytic oscillator energy-expectation convergence using
Physlib's existing `LinearPMap.expectedValue`. Quadratic-value convergence requires an actual
selected-closure-domain target; Rayleigh convergence additionally requires a nonzero target, and
normalized-state convergence to the target's unscaled energy value requires unit target norm.
Early partial sums may vanish, and unit normalization is proved only eventually for nonzero targets.
These results do not follow from density `L¹` convergence alone, identify a Kohn--Sham eigenbasis,
prove convergence of a Kohn--Sham total-energy functional, certify numerical energy data, or grant
publication/scientific authority. This is targeted descendant evidence, not a new full build.

Bounded source identity for `AUD-VAL-077` through `AUD-VAL-080` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/HilbertBasis.lean`:
  `8d60f446ea6637e26472b258fcc9d760f9d0b118a8605ba0163ff9fe2c889cc2`;
- `ProjectKoios/Audit.lean`:
  `07bc9f14a94e7ad3318de322594530a86f3651a85cb60129a9a2721d26b086ab`.

These quantitative-energy runs retain the same toolchain and manifest hashes and supersede earlier
bounded module validation only for this changed descendant surface. The discarded first energy
moment is genuinely summable and equals the nonnegative raw quadratic-energy deficit; comparison
with the second energy moment gives `‖H̄ψ‖²/E_N`. The normalized absolute-error bound requires a
unit selected-closure-domain target and retained squared norm `r ≥ m > 0`, and includes the explicit
normalization contribution `‖H̄ψ‖ |1-r|`. Sufficient raw and normalized tolerance-cutoff conditions
are checked analytically. No normalized-energy monotonicity theorem, Kohn--Sham total-energy
convergence, numerical cutoff-selection routine, Hamiltonian-norm/energy certificate, or
scientific/publication authority follows. This remains targeted evidence, not a new full build.

Bounded changed-source identity for `AUD-VAL-081` through `AUD-VAL-085` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteSpectralCompression.lean`:
  `1ba20a912150d01b6f6376aa457ad0d0b0adb4e1995a5bc43f2cbefa341648ea`;
- `ProjectKoios/QuantumMechanics/HarmonicOscillator.lean`:
  `a936f7f9a8ba351189dbde7f97bc250f6ee118748a5b116332ce416b9f155db6`;
- `ProjectKoios/Audit.lean`:
  `369cceb328106d61c523e4864b31dc15c3f4c9ece81927d3e8a56821c0130774`.

These runs retain the same toolchain and manifest hashes. `AUD-VAL-083` supplies a new repository-wide
build for this formal source tree, while `AUD-VAL-081` separately records affected-target evidence.
The new embedding uses Euclidean complex coefficients and has an explicit lift into exactly
`Q.hamiltonian.closure.domain`; intertwining, adjoint compression, quadratic-energy equality, and
the `K+1`-term partial-sum crosswalk reuse the existing real diagonal Hamiltonian at scale `ℏω₀`.
They do not treat the whole continuum operator as bounded, infer a full-space resolution of identity,
identify a finite ladder-product reconstruction with the direct diagonal Hamiltonian, authenticate
sampled grids or floating-point matrices, verify numerical eigensolvers, or establish publication
or scientific-validation authority. The tree remains uncommitted, not an immutable release snapshot.

Bounded changed-source identity for `AUD-VAL-086` through `AUD-VAL-090` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteSpectralResidual.lean`:
  `57162443786a204b76c2a841973e45d1955fc575b3b273b29d024026c0109493`;
- `ProjectKoios/QuantumMechanics/HarmonicOscillator.lean`:
  `18def4d99e4e09ff5b14c326763a122512ae4d961bd8eb4016a59c5c4a18ad37`;
- `ProjectKoios/Audit.lean`:
  `22e8e9922add265b1bacb4258d3298f893cd72dc5f0664bef20be729ee88a036`.

These runs retain the same toolchain and manifest hashes. `AUD-VAL-088` supplies a new repository-wide
build for this formal source tree, separately from affected-target evidence `AUD-VAL-086`.
The exact finite residual transports through the same selected-closure-domain embedding with no
norm loss. Retained-energy proximity requires unit coefficient norm; use of a tolerance requires an
independently proved residual upper bound. The off-eigenstate estimate requires a positive gap from
the trial energy to every other retained energy and is homogeneous, without a normalization premise.
It controls the component orthogonal to the selected eigenstate span, not distance to a phase-fixed
vector. No omitted continuum tail, sampled/grid identification, residual-data checker, numerical
solver validation, or publication/scientific authority is supplied. Source-neutral finite diagonal
norm comparison and finite minimum selection do not identify the continuum spectral measure. The
tree remains uncommitted; this is not an immutable release snapshot.

Bounded changed-source identity for `AUD-VAL-091` through `AUD-VAL-095` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteResidualCertificate.lean`:
  `ea493dc852497986f8de684b87fc82c5ca673eede130734f8b3ca4062e6505d4`;
- `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteSpectralResidual.lean`:
  `3d6fc2dd4def65efc558d4ffe4249c7e4c6c8a9fbd07bb1d598f9ea5fc2b75e8`;
- `ProjectKoios/QuantumMechanics/HarmonicOscillator.lean`:
  `01a05c2678624d12e2da566892b12c0ef64d97030eeebeece8f4085a86bc773e`;
- `ProjectKoios/Audit.lean`:
  `d3534048cee68008b3275c8ecfaddedeb2d199e78206d28c86d182bb57abaa5b`.

These runs retain the same toolchain and manifest hashes. `AUD-VAL-093` is the new repository-wide
build for this formal source tree; `AUD-VAL-091` separately records affected-target evidence.
The checker consumes exact rational components and computes mass `S` and a conservative endpoint
squared-residual budget, instead of trusting a claimed normalization or solver-reported norm.
Acceptance plus separately proved containment of actual `ℏω₀` in the proposed interval yields a
unit continuum image after Mathlib normalization, continuum residual at most `sqrt (B/S)`, and some
retained exact energy within that tolerance of the trial energy. Acceptance alone does not prove
the physical-scale enclosure or model compatibility. The rich fixture has mass `6` and endpoint
budget `99/2`; a second accepted fixture covers `K=0`, non-unit complex mass, zero budget, and a
degenerate interval. Four rejected variants cover zero mass, underbudget, reversed endpoints, and
negative budget. Their proofs use `decide +kernel`, while separate executable checks merely confirm
runtime behavior on those exact fixtures. No physical oscillator is instantiated by the fixtures.
No runtime parser, float/solver-data binding, scale-enclosure producer, gap checker, general
direct-matrix schema implementation, omitted continuum-tail estimate, solver verification,
publication authority, or scientific validation follows. The tree remains uncommitted and is not an
immutable release snapshot.

`AUD-VAL-096` through `AUD-VAL-098` record a subsequent documentation-only upstream-reuse audit;
see [the oscillator map](../api-maps/harmonic-oscillator.md) for exact source locators, scope,
reproducible probes, and SHA-256 values. It preserves the preceding formal source tree, namespace
roots, toolchain/manifest identity, declaration IDs, and theorem status. It does not replace
Physlib's domain handling with another framework: the continuum Hamiltonian/eigenstates already
come from Physlib, the selected spectral/evolution machinery comes from Alpha, and public Alpha
Schwartz ladder/vacuum APIs are checked candidates for future work. The real legacy Hermite
polynomial overlap is recorded with a checked temporary coefficient-map identity, not migrated or
promoted. The inspected raw-sequence names' private export status is a reuse limitation, not a
reason to reference private implementation names. The dependency API build is separate from the
prior repository-wide Formal build, and no immutable release or new scientific claim is created.

Bounded changed-source identity for `AUD-VAL-099` through `AUD-VAL-102` (SHA-256):

- `ProjectKoios/QuantumMechanics/SpinDensity/FiniteBasis.lean`:
  `8e94e574704d8b1dcf15f44f6f3c997137a410c4071d7f18a5068ad5eaaaa150`;
- `ProjectKoios/QuantumMechanics/FiniteDimensional/SpinorDensityMatrix.lean`:
  `90a5f88d38e8c53d42d1b0e0519faf03af46c257bb5d90e1aa1fa1a171bac6c7`;
- `ProjectKoios/QuantumMechanics/FiniteDimensional/SpinSO3Covariance.lean`:
  `523223c3d88cc680994c4ccd8623641be0eb39afa84c555cefd274e6e80252bf`;
- `ProjectKoios/DensityFunctionalTheory/KohnSham/ContinuumSpinDensity.lean`:
  `f1e551c2a15560653cbf2bedcc76247c4996f63eb99eed7566b946dc08a6240f`.

The wave retains the same `lean-toolchain` SHA-256
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA-256
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.
Module/declaration documentation was completed without changing mathematical code, imports,
namespaces, stable IDs, theorem status, or assumptions. The four module checklist entries were
closed only after declaration review, schematic rendering, bounded compilation, and audit checks.
The diagrams distinguish supplied projection completeness from idempotence, positivity from
Hermiticity under real weights, and component-norm-square normalization from an unqualified
function-space norm. Scalar density integrals depend on orbital norm-square integral identities,
not on the matrix trace bridge alone. No normalization, particle number, completeness, or scientific
applicability is newly inferred. The legacy Hermite reuse refactor and unrelated documentation
migration remain deferred. Existing full-build evidence `AUD-VAL-093` is reused with this targeted,
documentation-only descendant evidence; this is not a new full build or an immutable release tree.

Bounded aggregate-review source identity for `AUD-VAL-103` through `AUD-VAL-106` (SHA-256):

| Candidate Lean source | SHA-256 |
|---|---|
| `ProjectKoios/Audit.lean` | `d3534048cee68008b3275c8ecfaddedeb2d199e78206d28c86d182bb57abaa5b` |
| `ProjectKoios/DensityFunctionalTheory.lean` | `40d1204027523c74bbf4071c48e770b5ffcf9330a150edff55ddbc105ab8f63f` |
| `ProjectKoios/QuantumMechanics.lean` | `b4c40267a4c69c39b19fc4fce27e91a0c4f714a116afc90add70574d2aef8838` |
| `ProjectKoios/QuantumMechanics/FiniteDimensional.lean` | `b9e535ca6c50049c077120ddd66ffb2d3489f038edbaae8f485c0816c0b83795` |
| `ProjectKoios/QuantumMechanics/HarmonicOscillator.lean` | `01a05c2678624d12e2da566892b12c0ef64d97030eeebeece8f4085a86bc773e` |
| `ProjectKoios/DensityFunctionalTheory/KohnSham/ContinuumSpinDensity.lean` | `f1e551c2a15560653cbf2bedcc76247c4996f63eb99eed7566b946dc08a6240f` |
| `ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisSpinDensity.lean` | `23d1ca0065a2396b1d86f91cced60af97519e32b05138bd6675349c318e4983c` |
| `ProjectKoios/QuantumMechanics/FiniteDimensional/SpinGlobalCollinearity.lean` | `a57407064b2b7e6b335de55c733add2c0a95b73e81c354ba93b00c80b5d33f0f` |
| `ProjectKoios/QuantumMechanics/FiniteDimensional/SpinSO3Covariance.lean` | `523223c3d88cc680994c4ccd8623641be0eb39afa84c555cefd274e6e80252bf` |
| `ProjectKoios/QuantumMechanics/FiniteDimensional/SpinorDensityMatrix.lean` | `90a5f88d38e8c53d42d1b0e0519faf03af46c257bb5d90e1aa1fa1a171bac6c7` |
| `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteResidualCertificate.lean` | `a4cc0a01418b88374b1394466d53e16299f3c2b346fdef5094e72133a7c9341b` |
| `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteSpectralCompression.lean` | `9c72ad59eb86041e2a01f1605b4ec49f15a642e5e6236fed387b5912d1b1e71c` |
| `ProjectKoios/QuantumMechanics/HarmonicOscillator/FiniteSpectralResidual.lean` | `183130a93b86752f61f8f88dafbfa0d9fa7f790513d3088e491c5e01fdde528b` |
| `ProjectKoios/QuantumMechanics/HarmonicOscillator/HilbertBasis.lean` | `328f1a61671ed3a446205a21b3ec8ccc7a053eb117ae58d4d9812fbeec191bf0` |
| `ProjectKoios/QuantumMechanics/SpinDensity.lean` | `92d6267fa5b1fd36b0ff59aea3e5979f7fcd802e1819d9d8fa0b60c404afc1c4` |
| `ProjectKoios/QuantumMechanics/SpinDensity/Continuum.lean` | `bed2dcec79082c8aa72c272436707e3c3d42f2a08c64b7e57423498621a4f48a` |
| `ProjectKoios/QuantumMechanics/SpinDensity/FiniteBasis.lean` | `8e94e574704d8b1dcf15f44f6f3c997137a410c4071d7f18a5068ad5eaaaa150` |
| `ProjectKoios/QuantumMechanics/SpinDensity/HilbertBasis.lean` | `f848f01717e0e3f7850edfd0076293773a862e34e9443758a97414700e892e9b` |
| `ProjectKoios/QuantumMechanics/SpinDensity/OscillatorBasis.lean` | `36aafdaf319f7c6c83f578acdeaa0e7e444438280ac582b1afc1270affc90b6a` |

The aggregate review retains the toolchain and manifest hashes recorded above. It corrects a
missing contents entry/duplicated schematic letter, makes schematic assumptions explicit, and
reduces wide layouts; it changes no declaration, import, namespace, mathematical proposition,
proof body, or stable ID. The audit summary now distinguishes an eigenfunction Hilbert basis from
its still-open identification with the selected Cayley spectral measure. The formal, exact-data,
numerical, scientific, and publication boundaries remain unchanged. The Hermite reuse refactor
and broader documentation migration remain deferred. Logs, comparisons, diagrams, and the
35-path candidate inventory remain under `/tmp`; they are development evidence, not immutable
release artifacts. No commit or push is authorized or performed by this review. Local cached
upstream `c210b1d81511b318f23b7438e33d2a78871f0a1c` has 13 existing commits behind HEAD; a normal
push after one further commit would include all 14, subject to fresh remote state and server
requirements that have not been verified. No repository-local CI workflow or active default-path
pre-commit/pre-push hook was found; this does not establish the absence of server-side checks.

Bounded Hermite-reuse source identity for `AUD-VAL-107` through `AUD-VAL-111` (SHA-256):

- `ProjectKoios/QuantumMechanics/HarmonicOscillator/HermiteEigenfunction.lean`:
  `136c5f1c277e26eb53242cf9d99d71df360d326ee6edab7dfeab1326d845c8ad`;
- `ProjectKoios/Audit.lean`:
  `720b596a6f1a16f683396fd3154f050235d40ed6b642022f68b143db7bbe4571`.

This pass retains the same toolchain and dependency-manifest hashes recorded above. It implements
the previously deferred public Hermite coefficient-map bridge without replacing the old construction,
renaming a declaration, relabeling a historical `THM`, or strengthening a statement. Four polynomial
proofs intentionally use the adopted lowering/recurrence route; redundant `all_goals` wrappers in
three Gaussian/product derivative proofs are removed. All 21 public declarations have reviewed
source documentation and the source-defined proof schematic renders. The two theorem dossiers
retain their original validation context explicitly as historical evidence and record current
Lean 4.36.0/Mathlib/Physlib reuse evidence separately. Their corrected conventions concern real
polynomials and pointwise real functions, not finite matrices or a number-state cutoff.

The operator additionally required full textbook-style exposition and literal `amsthm` use. That
requirement is now mandatory in `proofs/README.md` and linked from `docs/lean-code-standards.md`;
the template and shared preamble supply the actual environments. The polynomial dossier proves the
coefficient-map/derivative calculation, construction bridge, lowering induction, residual equation,
and evaluation identity explicitly. The function dossier states its exact imported Hermite input,
proves the polynomial-evaluation and Gaussian/product derivative formulas, and displays every
claim-specific substitution and cancellation in the eigenfunction calculation. Their mathematical
statements and stable IDs remain unchanged. Exposition-only supporting claims do not create new
Lean exports or imply additional audited formal status. Compilation of the nine older shared-preamble
consumers checks formatting compatibility only; those dossiers are not thereby declared migrated to
the textbook-proof requirement. Neither prose nor formatting establishes physical applicability,
References-owned canonical textbook identity, independent expert review, or publication authority.

The source/axiom evidence is affected-target descendant validation, not a new repository-wide build
or an immutable release snapshot. No namespace root, pin, Lake configuration, owner source, or
upstream repository is modified. Logs, probes, comparisons, diagrams, and twelve bounded TeX outputs
remain under `/tmp`. The new pass is uncommitted and does not inherit the previous milestone's
commit/push authorization. Its documentation-only source-reference descendant records Zwiebach's
located candidate in `AUD-SRC-031`: the DLSU textbook title/copyright identifies the 2022 MIT Press
work, exact §9.1/§9.2 equation locators were visually checked, and the dated local errata was read.
Source PDFs and review images remain outside Formal under the separately authorized temporary
export. The additional source header and dossier comparisons change no Lean proposition or proof;
the current source hash above includes those citations. In particular `ℰ = 2E/(ℏω)` is translated
to the local eigenvalue `ℰ/2`, the local real coordinate is the book's unit-free `u`, and no
normalization factor or physical-domain identification is inferred. References authority and
external evidence IDs remain unresolved; located equations are not a completed governed crosswalk.

`AUD-VAL-112/113` record a later documentation-only correction requested by the operator: the
proof companions must be motivated by science and their bibliographic provenance must use `.bib`
and footnotes. They now begin with the physical question and model reduction, retain every existing
`amsthm` mathematical block, and discuss energies, spatial probabilities, normalization, and the
purpose/limits of an exact finite-basis reference. Detailed audit material follows in appendices.
The science-facing template and guidance require the same reading order while forbidding invented
physical interpretations of source-neutral algebra. Bibliographic sources are rendered through
`biblatex`/`biber` from `harmonic-oscillator-sources.bib`; its five labels are explicitly local display
labels, not canonical References identities or accepted citekeys. Point-of-use source citations and
short provenance footnotes replace manual bibliography/provenance tables; exact asset observations
remain in `AUD-SRC-031`. The new Taylor context explicitly assumes a nondegenerate minimum and a
valid small-displacement regime; it does not follow from kernel checking that a real potential is
harmonic. All Lean source bytes and dependency identities remain unchanged by this descendant,
so its validation is document/citation-focused rather than another Lean compilation.

`AUD-VAL-114` is a subsequent presentation-only descendant. Its source-numbered equations identify
what comes from Zwiebach rather than leaving an equation-number footnote to stand in for the source
statement. Local coordinate/energy rewrites and probability calculations remain explicitly distinct.
The shared style lives under `proofs/fragments/`, so the existing dossier-discovery rule excludes it
without changing the builder or compendium manifest. It preserves actual `amsthm` environments and
all original mathematical blocks, and does not turn color or exposition into formal status. Because
the shared presentation changed, all twelve bounded TeX targets were compiled for this descendant,
rather than reusing the nine prior consumer renders as in `AUD-VAL-113`. No broader dossier-corpus
migration, new mathematical statement, or new Lean validation result is asserted.

The repository-wide results `AUD-VAL-009` and `AUD-VAL-027` remain historical and must not be
represented as full builds of their later descendants. `AUD-VAL-033` is the repository-wide result
for the exact current source tree at its recorded run. Historical tranche evidence is recorded separately in
[`validation-history.md`](validation-history.md).

The results prove representative-safe scalar and spin-density identities; finite quantum-information
bindings; continuum orbital-angular-momentum domain, symmetry, closability, and commutator
statements; and domain, action, symmetry, dense-definedness, and closability statements for the
adopted Physlib Schrödinger operators, including the unregularized hydrogenic potential. The
oscillator's general essential-self-adjointness result remains conditional on an explicit
`d`-dimensional eigenstate dense-span premise, while the dimension-one Hamiltonian is
unconditionally essentially self-adjoint through direct pointwise Fourier-integral injectivity.
Its closure is packaged as a self-adjoint Physlib `QuantumSystem`, bound to PhyslibAlpha's concrete
Cayley-transform domain-aware spectral measure, and evolved through the physical convention
`U(t)=exp(-itH/ℏ)` with all-time domain-vector derivatives, domain invariance, and generator
commutation. The oscillator eigenfunction Hilbert basis is not yet identified with that selected
spectral measure. These results do not determine an exact singular Coulomb domain, a continuum or
DFT spin-orbit Hamiltonian, or physical applicability.

## Kohn–Sham 1965 local-equation tranche

This is an uncommitted descendant of `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`.
The operator-requested scope is the KS paper, not further oscillator editorial work. The thirteen
KS-touched paths share seven audit/inventory files with the pre-existing twenty-two-path candidate;
the other fifteen pre-existing paths, including the oscillator Lean module and both TeX companions,
remain byte-identical to the before-KS snapshot. The aggregate dirty scope is twenty-eight paths.
Nothing is staged, committed, pushed, published, or released by these checks.

| Validation ID | Exact scope | Command or review | Result |
|---|---|---|---|
| <a id="aud-val-115"></a>`AUD-VAL-115` | source-specific local-density calculus, atomic core/conditional selected closure, finite weak matrices, changed DFT namespace root, and all repository Lean consumers | `LEAN_NUM_THREADS=1 lake build` | repository-wide build passed, 9,391 jobs; root-change escalation gate; 23 replayed warnings in six unchanged repository modules, none in the new modules; exact pre-presentation source hashes below |
| <a id="aud-val-116"></a>`AUD-VAL-116` | same mathematical tree and unchanged dependency/toolchain identity | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; `scripts/check-pins.py`; `scripts/check-audit-coverage.py`; direct inspection of all ten package checkout identities/branches/tracked state | passed: 1,534 proved manifest rows, 1,538 unique named reports, no repository admission markers; all reports standard-only and all 23 new lemmas use exactly `propext`, `Classical.choice`, `Quot.sound`; all ten immutable package revisions match clean tracked detached checkouts; ignored/untracked dependency state not audited |
| <a id="aud-val-117"></a>`AUD-VAL-117` | portrait-schematic documentation descendant of the three new modules; DFT/root/audit consumers | `LEAN_NUM_THREADS=1 lake build ProjectKoios.DensityFunctionalTheory.KohnSham.LocalDensity ProjectKoios.DensityFunctionalTheory.KohnSham.AtomicOperator ProjectKoios.DensityFunctionalTheory.KohnSham.FiniteOperator ProjectKoios.DensityFunctionalTheory ProjectKoios ProjectKoios.Audit` | affected-target build passed, 9,391 jobs; **not** a second repository-wide build; comment-stripped non-comment code is identical to `AUD-VAL-115`; named reports replayed without nonstandard dependencies; no new-module warnings |
| <a id="aud-val-118"></a>`AUD-VAL-118` | source/manifest/API/doc review, exact thirteen-path KS delta and preserved prior work, proof schematics, and edge contracts | exact source image review (`AUD-SRC-032`); declaration/docstring/manifest/report matching; historical manifest/report preservation; local import/cycle, link, pin-hash, generated-state and whitespace checks; four Mermaid renders, visual inspection of the three portrait module schematics; six kernel-checked scratch contract cases | passed: 17 definitions and 23 supporting lemmas, all forty attached IDs/kinds/names matched; 187 local Lean modules and 405 resolved acyclic local import edges; constant-XC, zero-density Hartree, and zero-trial-family overlap/Hamiltonian/reconstruction/weak-equation cases checked; a matrix equation does not establish nonzero reconstruction; no old dossier/PDF validation or full-paper completion is implied |

The unchanged identities are Lean 4.36.0, commit
`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, Lake `5.0.0-src+611c117`, Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and Physlib
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Thread count is an execution setting, not a new
dependency or proof primitive. The populated `.lake` state was reused; no update, dependency-source
edit, rematerialization, or new integration worktree was used.

| Identity | SHA-256 |
|---|---|
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |
| `ProjectKoios/DensityFunctionalTheory.lean`, both build records | `284508d733a25a8c82a56dc72e85faafd2a09094b4b969cf2f53195b43ed5dbe` |
| `ProjectKoios/Audit.lean`, both build records | `f5957da18d49ba7660b6ad894c488284b7eef51a539e3d5dfe986350e1a5fe9a` |
| `LocalDensity.lean`, `AUD-VAL-115` full-build source | `779c652e13d8a04decd9136852878ba99b29b660fa7d64f3b0e776294928198b` |
| `AtomicOperator.lean`, `AUD-VAL-115` full-build source | `1cc2cc008d38a48a81017fd20b7bd7e94a8d2da4f9f806d522e05cccaa84c212` |
| `FiniteOperator.lean`, `AUD-VAL-115` full-build source | `207dd57da3ca4f2101327caf0f586b64fea41283e430cef86b12e4f40db4e5fa` |
| `LocalDensity.lean`, final documentation/targeted descendant | `31590e569a480f269af63146ad3dde64d4ed722c0191bd8db95b8ee0e6975876` |
| `AtomicOperator.lean`, final documentation/targeted descendant | `3e672b232cac552dc04b670c86048ed83ea7f1cc51d659f991cae67cc40f169b` |
| `FiniteOperator.lean`, final documentation/targeted descendant | `47974b2ccc98985b72fa9617c86b712d4a1b80949b7504251c1eb1ce3460ce8e` |

The replayed warnings concern existing tactic/section-variable lint or deprecated names in
`FiniteDifference/CenteredDirichlet1D`, `Papers/Ragasa2026A/ConstructedFalsePositive`,
`Fourier/Support/CyclicQuotientRadius`, `Fourier/Support/LatticeRadius`,
`Alignment/PrincipalAngleBridge`, and `Decision/AlignedOperatorBudget` under their existing
quantum-mechanics/BandGauge owners. Their source bytes match HEAD; they were not suppressed or
silently described as a warning-free full build.

These are conditional mathematical facts about actual source-specific objects, not a proof that
all source analytic premises hold physically. Symmetry does not discharge essential
self-adjointness; the packaged Hamiltonian selects exactly the closure only under the stated ESA
hypothesis. The double-counting identity takes the spectral band balance as input. The full
constrained Euler derivation, concrete general-density/Coulomb realization, solution existence,
lowest-level filling, SCF convergence, later source sections, and appendix accuracy arguments
remain open as detailed in [the source map](../api-maps/kohn-sham-1965.md). No scientific-validation
claim, solver-data authentication, numerical convergence guarantee, canonical References promotion,
or completion of the old oscillator editorial/PDF candidate follows from this ledger.

## Hohenberg–Kohn shared-eigenstate support

This operator-authorized milestone adds three leaf modules and eight supporting lemmas to the
uncommitted descendant of `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`. The exact theorem/source
boundary is in [the dedicated map](../api-maps/hohenberg-kohn-shared-eigenstate.md) and
[`AUD-SRC-034`](source-literature.md#aud-src-034). `HohenbergKohn.lean` and `Variational.lean`
are byte-identical to the before-milestone source, including their established declarations and
explicit hypotheses. Earlier dirty work is preserved outside the bounded shared ledgers.

| Validation ID | Exact scope | Command or review | Result |
|---|---|---|---|
| <a id="aud-val-119"></a>`AUD-VAL-119` | `MeasureTheory/SeparatedCoordinates`, `QuantumMechanics/Operator/SharedEigenstate`, `DensityFunctionalTheory/Foundations/SharedEigenstate`, and their bounded `Audit` consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.MeasureTheory.SeparatedCoordinates ProjectKoios.QuantumMechanics.Operator.SharedEigenstate ProjectKoios.DensityFunctionalTheory.Foundations.SharedEigenstate ProjectKoios.Audit` | affected-target build passed, 9,366 jobs; no new-module warnings; 23 warnings replayed from the same six unchanged modules listed above; no namespace initializer, package configuration, or dependency identity changed; **not a repository-wide build** |
| <a id="aud-val-120"></a>`AUD-VAL-120` | admission markers, every proved declaration's report coverage, immutable pins, and all ten package checkout identities | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; `scripts/check-pins.py`; `scripts/check-audit-coverage.py`; read-only package HEAD/branch/tracked-state inspection | passed: 1,542 proved manifest rows, 1,546 unique named reports, all standard-only; each of the eight new lemmas has exactly `propext`, `Classical.choice`, `Quot.sound`; package revisions match detached tracked-clean checkouts; ignored/untracked package state not exhaustively audited |
| <a id="aud-val-121"></a>`AUD-VAL-121` | exact source/ID/kind/doc/manifest/report agreement; preserved old source and prior dirty work; bounded local links/imports; source schematics; edge contracts | final source/assumption rereview; static preservation and generated-state checks; three portrait module and one module-layout Mermaid renders; eight kernel-checked scratch contract cases | passed: 190 local Lean modules, 410 resolved acyclic import edges; count-one and count-two cases, an empty-sum/nonconstant control, a unit-squared-mass vector with a zero component, uncancellable zero products, and a fully domain-valued two-coordinate constant-potential composition checked; no new state/operator carrier, hidden nonvanishing inference, pointwise conclusion, or physical HK-completion claim |

These are targeted results for the exact source identities below. The earlier repository-wide
`AUD-VAL-115` receipt remains evidence for its own tree under the unchanged Lean/toolchain/pin
identity; it is not relabeled as a full build of this descendant. The populated `.lake` state was
reused without `lake update`, dependency rematerialization, or another integration worktree.
No staging, commit, push, publication, release, canonical reference acceptance, or source-owner
mutation was performed.

| Identity | SHA-256 |
|---|---|
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |
| `MeasureTheory/SeparatedCoordinates.lean` | `be039bd6d77a5854ac1b3870081d4b2944dc61154ab4050483fb9a99c438ece0` |
| `QuantumMechanics/Operator/SharedEigenstate.lean` | `440615ad9442ff95732c11b0b6817ce316d73b095c791ddf8fb1f6388c80299b` |
| `DensityFunctionalTheory/Foundations/SharedEigenstate.lean` | `be9a4fc293b9a4a3678b768a2dce06ef7dbdbef469c8b04fbd2b827b16c3f715` |
| `ProjectKoios/Audit.lean` | `fd2a4fb5667d440f16411b11d61e8f80e1f7c206d7ad92e43fb9b96c3f7f2eb9` |
| preserved `Foundations/HohenbergKohn.lean` | `7eea26101420f82956cb5b98f22162b1a90d5b5c88eb0876ed2fee50651a1ffb` |
| preserved `Foundations/Variational.lean` | `55fd3da9cf446a83701eac4817db44f676273747e203f4594d50c499e78e814d` |

The last operator cancellation is conditional on a.e. nonvanishing. The separated-coordinate
step retains positive count and the full-product a.e. identity. Geometric coordinate transport
and separated potential action are supplied bindings. No concrete Coulomb realization, physical
phase quotient, density-energy pairing, unique-continuation theorem, or upgrade of a.e. potential
equality to the older pointwise model-wide hypothesis has been proved by this milestone.

## Original HK1964 proof-method implementation

The operator selected `DensityFunctionalTheory/HohenbergKohn1964/` and authorized the original
paper-method proof chain with its remaining analytic obligations explicit. This uncommitted
descendant of `ac275efec23aa90905c0b67c02ab4361dc8f3bc5` adds six definitions, nine supporting
lemmas and two principal theorems to the audited surface. The
[method/assumption map](../api-maps/hohenberg-kohn-1964.md) and
[`AUD-SRC-035`](source-literature.md#aud-src-035) identify the source and exact adaptation.

| Validation ID | Exact scope | Command or review | Result |
|---|---|---|---|
| <a id="aud-val-122"></a>`AUD-VAL-122` | `HohenbergKohn1964/DensityPotential`, `HohenbergKohn1964/DensityFunctional`, and their bounded `Audit` consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964.DensityPotential ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964.DensityFunctional ProjectKoios.Audit` | affected-target build passed, 9,370 jobs; no warnings from the new modules; 23 existing warnings replayed from the same six unchanged owners; **not a repository-wide build** |
| <a id="aud-val-123"></a>`AUD-VAL-123` | admission markers, manifest/report coverage, named proof dependencies, immutable pins and all ten package checkout identities | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; pin and audit-coverage scripts; read-only package HEAD/branch/tracked-state inspection | passed: 1,553 proved rows and 1,557 unique named reports; all standard-only; each of the eleven new proved declarations has exactly `propext`, `Classical.choice`, `Quot.sound`; ten manifest revisions match detached tracked-clean checkouts; ignored/untracked package state not exhaustively audited |
| <a id="aud-val-124"></a>`AUD-VAL-124` | exact source/ID/kind/docs/reports, source-method and dossier review, bounded contracts, diagrams, import/dossier/link coverage and prior-work preservation | nine kernel-checked scratch contracts; two portrait module and one layout renders; two standalone `latexmk`/`biber` checks with `-no-shell-escape`; static and source/assumption rereview | passed: 192 local Lean modules and 415 resolved acyclic import edges; 373 dossier entries pass discovery/ownership/contiguity checks without a global typesetting run; both new companions render to four pages with resolved citations, no overfull/underfull or unresolved-reference diagnostics; one expected `epstopdf` no-shell-escape warning in each companion; previous source/proofs/dirty work preserved outside the explicit shared-ledger additions |

The nine contract cases check two distinct functional values, selected-state uniqueness, the
minimum, a nontrivial strict trial comparison, the equality case, a state-representable density
outside the original HK domain, an empty nondegenerate domain, and an actual domain-valued
operator composition whose eigenvalues are the model energies. They are exact interface controls,
not electronic Coulomb examples or numerical/scientific validation. All nine compile without
warnings after bounded elaboration and arithmetic fixes in the scratch tests; no admission or
new repository assumption was used.

The EPS-converter warnings are retained, not suppressed: shell escape was intentionally disabled
and neither companion has EPS inputs. They do not prevent these bounded typesetting checks;
revisit conversion/input handling if EPS figures or a zero-diagnostic publication gate is introduced.
The earlier oscillator editorial candidate and other dossiers are not typeset or certified by this
pair's result.

### Exact checked source identity

The Lean source-tree digest is SHA-256 of sorted lines `repository-relative-path SHA256\n` for
all `.lean` files under `ProjectKoios/` plus `ProjectKoios.lean`. It identifies the entire Lean
source tree used by the bounded build; it does not turn that build into a repository-wide result.

| Identity | SHA-256 |
|---|---|
| repository-owned Lean source tree | `44680d29e700c1cb97c4312921ddaff5b24ff662e2b74fc88989998c30ababb5` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |
| `HohenbergKohn1964/DensityPotential.lean` | `ca5ce276ca3d11db3a75fcf6ade7ed9a073df4fd96ce1598ce912606f124bddb` |
| `HohenbergKohn1964/DensityFunctional.lean` | `7fce483b34534d0c3bc60f89ea661597eeee9ae1a51fba1a310db771bd64f22e` |
| `ProjectKoios/Audit.lean` | `7d2dfc295601b1a6684191eab18956b09d84c95c929f4b546c626ac6dc28cadf` |

The earlier repository-wide `AUD-VAL-115` remains evidence for its own tree with the unchanged
Lean/toolchain/dependency identity. No dependency update/rematerialization, new integration
worktree, namespace-initializer change, package configuration change, staging, commit, push,
release, publication, source-owner mutation or canonical reference promotion was performed.
The original HK foundation theorem and all established propositions remain unchanged; the later
functional source adjustment only makes its proof schematic portrait-readable.

These are proofs of the conditional encoded statements. They do not establish a concrete
many-electron Coulomb operator/form realization, physical phase quotient, normalized density and
external-energy pairing, nonvanishing from unique continuation, arbitrary-density potential
representability, or a pointwise upgrade. The paper's original reductio and associated-state
functional are retained rather than replaced by an assumed potential-uniqueness conclusion or a
constrained-search construction.

## Global Sobolev/Laplacian and localization milestone

The operator authorized reusing the adopted forward/smooth APIs, proving the missing global
converse and nonsmooth localization, and organizing new work as explicit promotion candidates
in the appropriate upstream semantic space. This milestone adds eleven supporting lemmas across
two generic ForMathlib-staged modules and their adopted Physlib carrier consumer. It adds no
state/distribution/operator carrier, actual partial Laplacian or scientific input assumption.
Provenance and intended destinations are in [`AUD-SRC-037`](source-library-provenance.md#aud-src-037).

| Record | Scope | Validation | Result and limitation |
|---|---|---|---|
| <a id="aud-val-125"></a>`AUD-VAL-125` | three new modules and their bounded `Audit` consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.TemperedLocalization ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevLaplacian ProjectKoios.QuantumMechanics.HilbertSpaces.SpaceD.SobolevLaplacian ProjectKoios.Audit` | passed, 9,384 jobs; no new-module warnings; the same 23 existing warnings in six unchanged modules were replayed; affected-target evidence, **not a repository-wide build** |
| <a id="aud-val-126"></a>`AUD-VAL-126` | admission markers, named reports, declaration coverage and immutable dependencies | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; `scripts/check-pins.py`; read-only package identity and tracked-state checks | passed: 1,564 proved lemma/theorem rows, 1,568 named reports, standard-only; all eleven new results use exactly `propext`, `Classical.choice`, `Quot.sound`; ten resolved revisions are commit IDs; relevant Mathlib/Physlib checkouts pinned, detached and tracked-clean |
| <a id="aud-val-127"></a>`AUD-VAL-127` | semantic placement, manifest/ID/statement matching, contracts, source schematics, proof companions and earlier-work preservation | static import/cycle/ForMathlib boundary and real-consumer checks; nine scratch Lean contracts; three Mermaid renders; three `latexmk`/`biber` renders with shell escape disabled; bounded source/assumption rereview and byte/hash checks | passed: exact old APIs/IDs preserved; 195 local modules and 418 acyclic import edges including the narrow root; 78 local document links and 376 dossier ownership/discovery entries checked; no local physics/paper imports in the generic staging space; complete proof companions each render to three pages with resolved citations and no overfull/underfull or unresolved-reference diagnostics; one expected no-shell-escape `epstopdf` warning per companion; no full-corpus typesetting or upstream port is implied |

The nine contracts cover the adopted three-dimensional characterization, the zero-dimensional
case, the actual L∞-by-L² carrier product, use of the missing converse, a zero Schwartz multiplier,
a genuinely singular Dirac-distribution input to the weak product rule, the factor-two second
product rule, the explicit `2π` normalization and a pre-existing Schwartz/Sobolev control. They
are analytic interface tests, not physical Coulomb or numerical validation. The only final
zero-dimensional test correction was an explicit zero-preservation identity for the adopted
L² distribution embedding; no statement or assumption was weakened.

Biber's concurrent first-run shared extraction failed during development. Independent private
`PAR_TMPDIR` directories resolved that tool-cache race without deleting shared state. The final
standalone results above include actual bibliography resolution. Two long footnotes were given
ragged-right layout to remove underfull boxes, and one mathematical PDF-bookmark heading was
made explicit; these are presentation corrections, not proof validation. The retained `epstopdf`
warning has disposition `SAFE_TO_DEFER`: no companion has EPS input; revisit if EPS conversion
or a zero-warning frozen-publication gate is requested.

### Exact source identity and promotion boundary

| Identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention used above | `bd1b9f700113b49cf4f62067932ae929a3bc51d99f3314490354e3c9cb3dbbff` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base is branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus the byte-identified dirty source tree. Prior
repository-wide evidence remains evidence for its own tree only; dependency identity is unchanged.
The new generic files mirror `Mathematics/ForMathlib/Analysis/Distribution/`, with intended
promotion into Mathlib's existing distribution/Sobolev files. The carrier binding mirrors
Physlib's existing subject/namespace and targets its `SobolevSubmodule.lean`; no maturity label
is inserted into semantic namespaces. Actual upstream toolchain/linter/human review certification
is not supplied by the local import-boundary check.

No established declaration, proposition, ID or initializer is renamed. No dependency checkout,
reference owner, source PDF, or earlier dossier is mutated; no compatibility facade, workflow
service, build product or private source asset is added to tracked source. The original 729-file
baseline is preserved outside the explicitly edited policy/audit/manifest/index/map surface.
No commit, push, external submission, publication or canonical reference promotion occurred.

Review outcome for this bounded milestone: `NO_BLOCKING_FINDINGS`; operator request: `NONE`.
This does not certify a physical operator, self-adjointness, source-defined local Sobolev
regularity, local-energy/fractional/Carleman estimates, UCP, electronic HK, or upstream acceptance.
Those obligations are explicit in the live map and are not encoded as new assumed conclusions.

## Maintained pointwise and a.e. HK interface boundaries

The operator authorized the concept-owned analytic foundation / independent HK core / separate
concrete application split, including retention of the existing pointwise interface. This pass
updates the two owning module docstrings, conventions, module layout and supplementary Garrigue
map. No declaration, proof, hypothesis, import, stable ID or namespace initializer changes.
The obsolete private wrapper-first Garrigue proposal is explicitly marked superseded, not executed.

| Record | Scope | Validation | Result and limitation |
|---|---|---|---|
| <a id="aud-val-128"></a>`AUD-VAL-128` | pointwise/a.e. interface documentation, prospective import boundaries and prior-work preservation | affected build of both foundation leaves, their two HK1964 consumers, the DFT initializer and `ProjectKoios.Audit`; `scripts/audit.sh`; `scripts/check-pins.py`; five scratch interface contracts; comment-stripped source comparison; import/consumer/link checks; Mermaid rendering and inspection; owner-state and byte/mode checks | passed: targeted build, 9,386 jobs, no new-module warnings and the same 23 existing warnings in six unchanged modules; 1,564 proved rows / 1,568 named reports, standard-only; both changed Lean modules have identical noncomment tokens to their baseline; all HK1964 source, declaration manifests, audit reports, dependency configuration and earlier dossiers unchanged; 195 local modules / 418 acyclic import edges; no new module or dependency |

The five private scratch contracts check the existing conditional pointwise API, the existing a.e.
separated-sum API with its energy/count identity, a real singleton-spike function equal to zero a.e.,
its failure to be a pointwise constant shift of zero, and a continuous-potential pointwise upgrade
using the already pinned `Continuous.ae_eq_iff_eq`. Each reports exactly `propext`, `Classical.choice`,
`Quot.sound`. The spike is an interface-separation control, not a physical ground-state example.
The continuity contract is not added as a new public lemma or an automatic continuum assumption.

The documentation retains both interfaces but gives continuum development one primary a.e. route.
Any pointwise upgrade needs a separately justified representative/regularity argument. Garrigue's
analytic proof does not become a hard dependency of the generic HK core, and no empty author-named
module, second conditional HK endpoint or compulsory global operator construction is introduced.
The schematic labels future analytic/application edges as planned, not implemented imports.

| Current validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `0de90d847f1ad93d5bde63b1caabfe89ec4d59f811a3b5e707144cebf9026723` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The branch/HEAD remain `review/conjugate-linear-coordinate-algebra` /
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5` plus the identified dirty tree. The Lean fingerprint
changes only because of the two module-comment edits. This is affected-target evidence, not a
repository-wide build or a frozen publication snapshot. All ten resolved package checkouts remain
pinned, detached and tracked-clean; ignored/untracked dependency content is not exhaustively audited.
The other 730 baselined files/modes and the three inspected owner-repository states are preserved.
No reference note, private source asset, publication crosswalk or proof companion changes.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, bounded to interface organization
and regression checks. No new mathematical or scientific-validation claim, UCP proof, concrete HK
realization, upstream port, staging, commit, push, publication or owner contact results from this pass.

## Ordinary weak-local Sobolev and guarded localization milestone

The authorized analytic continuation adds a genuine concept-owned `LocalSobolev.lean` module and
two bindings in the existing Physlib carrier consumer. Three predicates and twenty-one supporting
lemmas are registered, including the nineteen generic lemmas. There is no new carrier, public
multiplication operator, actual partial Laplacian, UCP premise/conclusion or HK endpoint.
The owning Lean docstrings and complete `ANALYSIS-LOCAL-LEM-017` companion carry the mathematics;
provenance and intended destinations are [`AUD-SRC-038`](source-library-provenance.md#aud-src-038).

| Record | Scope | Validation | Result and limitation |
|---|---|---|---|
| <a id="aud-val-129"></a>`AUD-VAL-129` | new local-analysis module, existing adopted-carrier consumer and bounded audit consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.LocalSobolev ProjectKoios.QuantumMechanics.HilbertSpaces.SpaceD.SobolevLaplacian ProjectKoios.Audit` | passed, 9,394 jobs; no warnings in either mathematical module; the same 23 existing warnings in six unchanged modules replayed; targeted evidence, not a repository-wide build |
| <a id="aud-val-130"></a>`AUD-VAL-130` | all new declarations, reports, admissions and immutable dependencies | `scripts/audit.sh`; `scripts/check-pins.py`; named reports including the three predicates; read-only checkout identity/state checks | passed: 1,585 proved rows / 1,592 named reports, standard-only; each of the twenty-four new named declarations reports exactly `propext`, `Classical.choice`, `Quot.sound`; all ten package checkouts pinned, detached and tracked-clean |
| <a id="aud-val-131"></a>`AUD-VAL-131` | rough/local interfaces, semantic placement, dossier and preservation | eight scratch contracts; import/cycle/affected-consumer checks; manifest and old-report byte recovery; local-link checks; two Mermaid renders; complete `latexmk`/`biber` render; visual/assumption rereview; file/mode and source-owner-state checks | passed: 196 local modules / 419 acyclic import edges; three generic staging modules with actual outside consumers; 377 dossier discovery/ownership entries; one new five-page companion with resolved point-of-use citations and no final overfull/underfull/unresolved-reference or TeX warning diagnostics; all HK1964 and both HK-interface sources preserved |

The eight controls exercise actual adopted H²-to-weak-local and rough-potential-product bindings;
a genuine compact bump cutoff; a singular Dirac input to the ordinary product rule; zero dimension;
guarded reflection of local L² through `ofFun`; its explicit nonintegrable totalization control;
and local L² of the potential product derived from a weak H²-local equation. These are analytic
interface controls, not a physical eigenstate or UCP validation. No extra normalization, operator
domain or nonvanishing assumption is used to manufacture their conclusions.

The scratch development corrected native test derivative/coercion elaboration, the real-to-complex
test derivative, a.e. `MemLp` transport names and explicit finite-sum evaluation. No enlarged
heartbeat limit, admitted result, assumption weakening or copied upstream proof was needed.
The rendered complete proof separately displays the rough-product bound, transposed Leibniz
calculation, mixed derivative expansion, finite trace, guarded reflection and compact-test transport.
No full-corpus typesetting or external expert certification is implied by these bounded checks.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `6b16c6341208591f8a671b3787f1db1365dd84bd5f40d063fa09e2f04bb23bbf` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus the byte-identified dirty source tree. Dependency
identity is unchanged. The other 723 of 736 baselined files and all original modes are preserved;
there are only two new repository files (the owning generic module and its companion). The old
manifest rows, audit reports and dossier-index bytes recover exactly by removing the new additions.
The existing bibliography entries remain byte-identical before the appended noncanonical display
entry. The three inspected source-owner repository identities, statuses and diffs are unchanged.
Ignored/untracked package contents are not exhaustively audited; tracked-clean is the stated limit.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, bounded to these supporting
lemmas and checks. The converse local weak / compact-cutoff Bessel-H² equivalence, physical-domain
regularity, quantitative/local-energy/fractional/Carleman estimates, continuation/nonvanishing and
concrete electronic HK remain unproved. No Git promotion, dependency change, external port,
publication, canonical reference acceptance, PF/GptLean integration or owner contact occurred.

## First substantive Garrigue analytic slice

The operator authorized progressively proved source-specific analytic steps, not a requirement to
wait for full UCP before creating the source-facing module. `Analysis/UniqueContinuation/Garrigue.lean`
now owns one predicate and two supporting lemmas for corrected §2 Step 2's weighted-finiteness
implication. One generic weighted ball-mass lemma is staged separately with this source-facing
leaf as its real outside consumer. Source scope and intended destinations are
[`AUD-SRC-039`](source-library-provenance.md#aud-src-039).

| Record | Scope | Validation | Result and limitation |
|---|---|---|---|
| <a id="aud-val-132"></a>`AUD-VAL-132` | generic weighted ball-mass module, source-facing Garrigue module and bounded audit consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Integral.WeightedBallMass ProjectKoios.Analysis.UniqueContinuation.Garrigue ProjectKoios.Audit` | passed, 9,398 jobs; no new-module warnings; the same 23 existing warnings in six unchanged modules replayed; targeted evidence, not a repository-wide build |
| <a id="aud-val-133"></a>`AUD-VAL-133` | new predicate and supporting lemmas, report/admission coverage and dependency pins | `scripts/audit.sh`; `scripts/check-pins.py`; four named reports; read-only resolved-checkout checks | passed: 1,588 proved rows / 1,596 named reports, standard-only; all four new declarations report exactly `propext`, `Classical.choice`, `Quot.sound`; ten package revisions pinned, detached and tracked-clean |
| <a id="aud-val-134"></a>`AUD-VAL-134` | source/assumption match, center and exponent controls, placement, companion and preservation | six scratch controls; import/cycle/affected-consumer checks; declaration/old-ledger recovery; local-link and dossier ownership checks; two Mermaid renders; `latexmk`/`biber` render and visual review; byte/mode and source-owner-state checks | passed: 198 local modules / 421 acyclic edges; four generic staging modules with actual outside consumers; 378 dossier ownership/discovery entries; complete new three-page companion with resolved citations and no final TeX warnings, overfull/underfull boxes or unresolved references; no old API, proposition, ID, proof or namespace-root change |

The six controls cover the adopted three-dimensional Physlib L² carrier, exponent zero, the real
fractional order `5/2`, a translated center in the generic bound, a Dirac-at-center failure when
the null-singleton premise is absent, and the actual zero state. Each accepted control reports
exactly the three standard axioms. The Dirac example is a measure-theoretic guard control, not a
physical eigenstate or UCP counterexample. Positive dimension/nontriviality in the source lemma
must not be dropped merely because inverse powers are totalized at zero.

The source unit scale and all nonnegative real exponents are retained. `IntegrableOn` supplies
actual finiteness before weighted integrals are used as coefficients. The complete companion
proves the generic a.e. comparison, restriction argument, complex L² specialization and positive
radius-independent coefficient construction. Earlier development fixes made ball membership
explicit and supplied the classical decidability required to evaluate restricted Dirac integrals;
no theorem hypothesis was weakened, no admission or enlarged heartbeat was used.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `153e2e9485e7e6ea52e2a40c7438625afbb116d7fe9f338d2df29cb304a55b30` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with the byte-identified dirty tree and unchanged
Lean/dependency identity. All 738 pre-existing files/modes are baselined; the other 727 are
preserved outside eleven intentional audit/index/map changes, with only four new source/companion
files. The old declaration manifest, Audit reports/imports and dossier-index bytes recover by
removing only the new additions. All prior Lean modules other than the mechanical Audit driver,
including both HK interfaces, HK1964 and all local-Sobolev support, are byte-identical.
The three source-owner Git identities/statuses/diffs are unchanged; ignored/untracked package
contents are not exhaustively audited. No full-corpus rendering or frozen snapshot is implied.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, bounded to this source-specific
implication. The reverse equivalence, Lemma 2.2 derivative propagation, corrected Carleman and its
extension, absorption, propagation, UCP/nonvanishing and electronic HK remain unproved and are
not packaged as assumed endpoints. No staging, commit, push, dependency change, external port,
publication, canonical reference promotion, PF/GptLean integration or owner contact occurred.

## Garrigue opening weighted-finiteness equivalence

The operator authorized the reverse implication on the existing complex L² carrier and assembly
of the full opening §2 Step 2 equivalence. Four supporting lemmas are added: two source-neutral
finite-measure/density estimates and two source-facing results. The old infinite-order-zero
predicate, quantitative comparison, weighted-finiteness implication, IDs and proof bodies are
unchanged. Provenance and the reciprocal-radius representation of the source's Tonelli argument
are [`AUD-SRC-040`](source-library-provenance.md#aud-src-040).

| Record | Scope | Validation | Result and limitation |
|---|---|---|---|
| <a id="aud-val-135"></a>`AUD-VAL-135` | new generic inverse-moment module, expanded Garrigue leaf and bounded audit consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Integral.InverseMoments ProjectKoios.Analysis.UniqueContinuation.Garrigue ProjectKoios.Audit` | passed, 9,402 jobs; no mathematical-module warnings; the same 23 existing warnings in six unchanged modules replayed; targeted evidence, not a repository-wide build |
| <a id="aud-val-136"></a>`AUD-VAL-136` | new proof reports, admissions, declaration coverage and pins | `scripts/audit.sh`; `scripts/check-pins.py`; four new named reports; read-only resolved-package checks | passed: 1,592 proved rows / 1,600 named reports, standard-only; all four new lemmas report exactly `propext`, `Classical.choice`, `Quot.sound`; ten package checkouts pinned, detached and tracked-clean |
| <a id="aud-val-137"></a>`AUD-VAL-137` | source/assumption fit, boundary contracts, placement, companions and preservation | eight scratch controls; old declaration-token/ledger recovery; import/cycle/consumer and link checks; two Mermaid renders; two isolated-cache `latexmk`/`biber` renders with visual review; byte/mode and source-owner checks | passed: 199 local modules / 422 acyclic edges; five generic staging modules with real outside consumers; 379 dossier discovery/ownership entries; new complete four-page equivalence companion and updated three-page original implication companion, with resolved citations and no final TeX warnings, box or unresolved-reference diagnostics |

The controls cover the actual three-dimensional Physlib carrier equivalence, real fractional
order `5/2`, the order-zero endpoint, the reverse implication alone in zero dimension, a translated
density for an arbitrary measure with only a.e. measurability supplied by integrability, a finite
atomic off-center measure, a null density and compatibility with the original implication.
Each reports exactly the three standard axioms. The reverse direction does not require null
singletons; the full source equivalence retains its existing nontrivial-domain premise.

The finite density measure is proved finite from actual integrability. The near-zero layer-cake
kernel is integrable because k > 0, while decay at order k+1 gives the large-t kernel t⁻².
Density-integral transport then establishes actual weighted Bochner integrability. Order zero
uses L² directly. No Carleman/UCP premise or analytic-background package is introduced.
Development corrected pinned multiplication/lintegral signatures and an explicit a.e. zero-density
control; final proofs require neither an enlarged heartbeat allowance nor an admitted result.
The new companion initially had a `tcolorbox` no-break warning at a page boundary; an explicit
page break before the source-facing section resolved it without changing mathematics.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `d03c308cb47d2a8b1d95f5fa06b9fc505a3bff2575539e2460010a6d9d6998f0` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus the byte-identified dirty source tree. Dependency
identity is unchanged. All 742 earlier files/modes are baselined; the other 729 are preserved
outside thirteen intentional source/audit/index/companion changes, with only two new repository
files. The original manifest, Audit and dossier-index bytes recover by removing the new additions.
The old Garrigue declaration/proof tokens and the original companion's mathematical proof are
preserved; its only change is the remaining-work appendix. Other mathematical Lean modules,
HK1964, both HK interfaces, all bibliographic entries and source-reading notes are unchanged.
The three source-owner repository identities/statuses/diffs are preserved. Ignored/untracked
package contents are not exhaustively audited; full-corpus rendering is not implied.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, bounded to the opening
equivalence under its encoded hypotheses. Lemma 2.2 derivative flatness, local weak/Bessel
converse, physical-domain regularity, local-energy/fractional/lifting/Carleman estimates and
extension, absorption, propagation, UCP/nonvanishing and electronic HK remain unproved. No
staging, commit, push, dependency change, external port, publication, canonical reference
promotion, PF/GptLean reuse or owner contact occurs.

## First-order approximation and potential-form preparation

This bounded slice prepares corrected Garrigue §2 Step 2, Lemma 2.2(i), pp. 5–6. It does not
complete the authorized weak-testing/local-energy target. Provenance, source attribution and
assumption deltas are in [`AUD-SRC-041`](source-library-provenance.md#aud-src-041). Mathematical
content is owned by the Lean modules and their three new complete companions.

| Validation ID | Scope | Command / check | Result |
|---|---|---|---|
| <a id="aud-val-138"></a>`AUD-VAL-138` | four new generic modules, comment-only local-Sobolev update, source/carrier consumers and smallest audit target | affected-target `lake build` for eight named modules | passed, 9,414 jobs; no warnings from changed mathematical modules; 23 existing warnings in six unchanged modules replayed; targeted compilation, not a repository-wide build |
| <a id="aud-val-139"></a>`AUD-VAL-139` | declaration reports, admission coverage and immutable dependency identity | `scripts/audit.sh`, `scripts/check-pins.py`, thirty new named reports and resolved-checkout inspection | passed: 1,614 proved rows / 1,630 named reports; twenty-two new supporting lemmas and eight constructions, all reports using only standard axioms; ten packages pinned, detached and tracked-clean |
| <a id="aud-val-140"></a>`AUD-VAL-140` | source/assumption review, preservation, controls, imports, links and expositions | ten scratch controls; old proof-token/manifest/Audit recovery; DAG and outside-consumer checks; six Mermaid renders; three isolated-cache `latexmk`/`biber` renders and visual inspection | passed: 203 local modules / 428 acyclic import edges; nine generic staging modules with real outside consumers; 382 dossier discovery/ownership entries; complete approximation/form/source companions of four/three/four pages; citations resolved and no box or unresolved-reference diagnostics |

The named constructions and lemmas are the appended `ANALYSIS-DENSITY-DEF-001`–`008`,
`ANALYSIS-DENSITY-LEM-001`–`012`, `ANALYSIS-SOBOLEV-LEM-007/008`, `ANALYSIS-CUTOFF-LEM-001`,
`ANALYSIS-FORM-LEM-001`–`003`, `GARRIGUE2018-UCP-LEM-005`–`007` and `QM-SOBOLEV-LEM-005`.
The source-equivalence predicate and its four earlier lemmas, all earlier carrier propositions,
HK1964 and the pointwise/a.e. HK interfaces retain their mathematical declaration/proof tokens.
The existing ordinary local-Sobolev module changes only a scope comment acknowledging the later
preparation; its executable tokens are unchanged.

The checked controls cover the actual three-dimensional adopted H¹ carrier; strict unit-ball
support at r = 1/2; zero-dimensional cutoffs; translated centers; negative-order Bessel density;
fixed-cutoff support inside a supplied region; H¹ from first weak derivatives without H²;
actual zero-weight form closure; zero-potential weighted convergence; and nonzero atomic-measure
Fatou closure. All ten named reports use only `propext`, `Classical.choice`, `Quot.sound`.

The Bessel isometry is native Mathlib; the local extensions do not create a competing carrier.
Actual Bessel-norm density, first-derivative convergence and guarded Fatou closure are proved,
not supplied as analytic packages. The source's real integral bound is used only after local L¹
has supplied every compact-test integrability guard. Native `toLp` is not mistaken for the
original function. No H² premise, global partial Laplacian or source kinetic/Fourier rescaling
is introduced. The source-facing docstrings distinguish Garrigue's own Step 2 proof without a
separate external citation, Step 1's Figueiredo–Gossez attribution, the introductory Georgescu
credit and Step 3's separate sequel Carleman citation. No mathematical originality is claimed.

The six source-defined Mermaid diagrams were rendered and inspected. A reserved Mermaid node
identifier `graph` initially failed to parse; renaming only that node to `closedGraph` resolved
it. The three new proof companions use literal lemma/proof environments, complete derivations
and point-of-use bibliography citations. Each final TeX log has one expected `epstopdf` warning
that shell escape is disabled; no EPS conversion is required or attempted. Shell escape remains
disabled. There are no final overfull/underfull boxes, unresolved citations or references. This
is a bounded three-dossier render, not a full-corpus or publication-snapshot render.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `431628670dc5d5086153fde7c9aa0a3466191809dcd217a5282399e61f1897af` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus the byte-identified dirty tree. Of 744 baseline
files/modes, 730 are preserved outside fourteen intentional source/comment/audit/index changes;
eight new source/companion/bibliography files are added. All prior companions and bibliography
entries are unchanged. References, Ingestion and Obsidian repository identities/statuses/diffs
remain unchanged; ignored/untracked package contents are not exhaustively audited. The source
transcript remains a draft, not a new acceptance or canonical reference promotion.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, for these exact precursor
statements and their bounded agent self-review, not independent expert or scientific certification.
Ordinary compact-local weak-H¹ transport, complex potential pairing, admissible weak testing,
Laplacian-trace cutoff conversion, Caccioppoli, gradient flatness, Carleman, UCP and electronic HK
remain open. No staging, commit, push, dependency edit, publication, port, submission, PF/GptLean
reuse, source-owner mutation or contact occurs.

## Weak-local first-derivative cutoff realization

This slice closes the needed local-first-weak-derivative to cutoff global Bessel-H¹ direction,
not the full weak-testing/local-energy target. The owning declarations are `ANALYSIS-LOCAL-LEM-020`
through `023` and `GARRIGUE2018-UCP-LEM-008`. Source interpretation, exact guards and placement are
in [`AUD-SRC-042`](source-library-provenance.md#aud-src-042). The complete new companion is
`ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex`.

| Validation ID | Scope | Command / check | Result |
|---|---|---|---|
| <a id="aud-val-141"></a>`AUD-VAL-141` | local-Sobolev extension, comment-only Bessel scope update, source/carrier consumers, form consumer and smallest audit target | six affected-target `lake build` modules | passed, 9,414 jobs; no changed-module warnings; 23 existing warnings in six unchanged modules replayed; targeted evidence, not a repository-wide build |
| <a id="aud-val-142"></a>`AUD-VAL-142` | five new lemma reports, admission coverage and immutable dependency identity | `scripts/audit.sh`, `scripts/check-pins.py`, named reports and ten resolved-checkout inspections | passed: 1,619 proved rows / 1,635 named reports; all five new lemmas report exactly `propext`, `Classical.choice`, `Quot.sound`; ten packages pinned, detached and tracked-clean |
| <a id="aud-val-143"></a>`AUD-VAL-143` | local/global and real/complex boundaries, preservation, imports, links and companion scope | seven scratch controls; old proof-token/manifest/Audit recovery; DAG and outside-consumer checks; two Mermaid renders; isolated-cache new/updated companion renders and visual inspection | passed: 203 local modules / 430 acyclic import edges; nine generic staging modules retain real outside consumers; 383 dossier discovery/ownership entries; complete four-page new bridge companion and updated four-page source-preparation companion; resolved citations and no box or unresolved-reference diagnostics |

The controls check ordinary/tempered reflection against the earlier forward transport; actual
three-dimensional cutoff regularity at r = 1/2 with strict unit-ball support; compatibility with
the older global-H² interpretation; arbitrary replacement of all outside-open-set values without
any measurability/integrability premise on that replacement, both for global L² products and for
the full H¹ bridge; zero cutoffs; and zero dimension. The generic production statements themselves
require no H² or global L² of the original local function. All seven final controls and named
reports are admission-free and diagnostic-free, using only standard axioms.

The existing ordinary distribution `ofFun` guard is established from compact-local L² before
it is evaluated. Each local-to-global test is constructed with actual compact support inside
the open set, and all derivative-integral splittings have genuine integrability proofs. Reflection
uses real/imaginary decomposition plus density in the Schwartz topology, not merely L² density.
Only a.e. equality of the constructed cutoff state with its function product is asserted. No
new carrier, physical domain, global partial Laplacian, classical derivative or assumed analytic
estimate is introduced.

Both source-defined changed schematics were rendered and inspected, including the explicit
compact-inside-open-set support premise and the existing first-order global characterization.
The new companion gives complete proofs with actual lemma/proof environments and point-of-use
citations. The earlier source-preparation companion changes only its remaining-work appendix,
retaining all mathematical statement/proof bytes. Each of the two final TeX logs has the one
expected `epstopdf` warning that shell escape is disabled; no EPS conversion is required or
attempted. Shell escape stays disabled, with no final box/reference/citation diagnostics.
Prior byte-identical companion renders and the completed precursor evidence are reused, not
presented as a new full-corpus render or repository-wide build.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `a5cc0b651e9a4d021ce10ced39b61c7b1a39bf29faae6d62826b7942abd9c654` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The checked base is branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus precursor tree
`431628670dc5d5086153fde7c9aa0a3466191809dcd217a5282399e61f1897af` and these byte-identified
changes. Of 752 baseline files/modes, 737 are preserved outside fifteen intentional source/comment/
audit/index/appendix changes; the new proof companion is the only new repository file. All earlier
Lean propositions/proof tokens are preserved. No namespace root, Lake/toolchain identity, historical
HK1964 or generic pointwise/a.e. HK interface changes. References, Ingestion and Obsidian repository
identities/statuses/diffs remain unchanged; ignored/untracked package contents are not exhaustively
audited. Source-reading assets, transcript draft status and canonical reference authority are unchanged.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, bounded to these five supporting
lemmas and agent self-review, not independent expert or human scientific acceptance. Complex
potential pairing, η² conjugate ψ weak testing and energy identities, Laplacian-trace cutoff
bounds, Caccioppoli, gradient flatness, corrected Carleman, UCP and electronic HK remain open.
No staging/commit/push, dependency edit, external port/submission/publication, PF/GptLean reuse,
source-owner mutation or contact occurs.

## Actual complex potential pairing and its H¹ limit

This slice proves actual complex potential-pairing integrability, weighted Cauchy–Schwarz and
fixed-first-slot convergence, not admissible weak equation testing or an energy estimate.
The four supporting declarations are `ANALYSIS-PAIRING-LEM-001/002` and
`GARRIGUE2018-UCP-LEM-009/010`. Exact assumptions, placement and source deltas are recorded in
[`AUD-SRC-043`](source-library-provenance.md#aud-src-043).

| Validation ID | Scope | Command / check | Result |
|---|---|---|---|
| <a id="aud-val-144"></a>`AUD-VAL-144` | new generic integral module, actual Garrigue consumer and smallest audit target | three affected-target `lake build` modules | passed, 9,416 jobs; no changed-module warnings; 23 existing warnings in six unchanged modules; targeted evidence, not a repository-wide build |
| <a id="aud-val-145"></a>`AUD-VAL-145` | four new lemma reports, admission/axiom coverage and immutable identity | `scripts/audit.sh`, `scripts/check-pins.py`, named reports and ten resolved-checkout inspections | passed: 1,623 proved rows / 1,639 named reports; each new report exactly `propext`, `Classical.choice`, `Quot.sound`; ten packages pinned, detached and tracked-clean |
| <a id="aud-val-146"></a>`AUD-VAL-146` | complex coefficient/conjugation, representatives, degenerate boundaries, preservation and exposition | eight accepted scratch controls; old statement/proof-token and index recovery; import DAG/outside-consumer/link/dossier checks; two schematic renders; isolated-cache new/updated companion renders and inspection | passed: 204 modules / 431 acyclic import edges; ten generic staging modules with real outside consumers; 384 dossier discovery/ownership entries; complete four-page pairing companion and four-page earlier source-preparation companion with scope appendix updated only |

The nonzero atomic controls check that I·2·conjugate(3I) integrates to 6, the complex norm bound,
retention of an imaginary coefficient, and actual pairing convergence for a nonzero complex
target perturbed by an arbitrary real sequence tending to zero. Other controls cover a.e.
representative transport, zero coefficient on infinite Lebesgue volume without unweighted global
L² premises, and zero-dimensional source integrability/convergence. All eight final controls
are admission-free, diagnostic-free and standard-only. Their source-assembly zero-potential
controls are not presented as nonzero physical Schrödinger models.

Actual integrability is established before integral subtraction. The source bindings explicitly
transport the L² class realization of v_n-v to differences of actual original-function values,
not to native Bessel toLp fields. No a.e. sequence convergence, global H², smallness condition or
unproved analytic endpoint is substituted. The generic statements permit complex V only for
this supporting norm-controlled step, not as a generalization of the whole corrected source theorem.

The new complete companion contains four literal lemma/proof derivations with bibliography-backed
point-of-use references. The previous source-preparation companion retains all mathematical
statements/proof bytes, changing its scope appendix only. Both render to four pages with resolved
citations and no final box/reference/citation diagnostics. Each final TeX log has the expected
`epstopdf` warning that shell escape is disabled; no EPS conversion is required. Shell escape
remains disabled. Both source-defined Mermaid schematics were rendered and inspected; the source
schematic explicitly displays the potential/test-bound and actual H¹ convergence inputs.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `7f1b08739e8d77534185194a20eeb4cf4454cec94b26008ec92d0de8eef30b6c` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The base is branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus checked predecessor Lean tree
`a5cc0b651e9a4d021ce10ced39b61c7b1a39bf29faae6d62826b7942abd9c654`. Of 753 baseline files/modes,
740 are unchanged; thirteen intentional source/audit/index/appendix files change, with one new
generic module and one new companion. Older propositions, declaration kinds/IDs and proof tokens
are preserved; one old manifest scope annotation now points to the separately proved pairing.
Owner identities/statuses/diffs and pins remain unchanged. Ignored/untracked package contents
are not exhaustively audited. No full-corpus rendering, new worktree, dependency rematerialization,
repository-wide build or release/publication snapshot is claimed.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, for bounded agent self-review,
not independent expert or human scientific certification. Identification with the uncut weak-local
solution on common supports, weak equation complexification/extension, admissible η² conjugate ψ
testing, Green/energy identities, cutoff Laplacian bounds, Caccioppoli and gradient flatness remain
open. Corrected Carleman, UCP and electronic HK remain further work. No source-owner mutation,
Git promotion, dependency edit, external contact/port/submission/publication, canonical acceptance,
scientific validation claim or PF/GptLean reuse occurs.

## Mathlib-shaped generic helper path alignment

This is a three-file source-path alignment with no new or changed mathematical declaration.
[`AUD-SRC-044`](source-library-provenance.md#aud-src-044) records the exact old/new path map,
pre-move placement review of the finite-product helper and pinned Mathlib subject ownership.
All declaration namespaces remain semantic beneath `ProjectKoios.MeasureTheory`.

| Validation ID | Scope | Command / check | Result |
|---|---|---|---|
| <a id="aud-val-147"></a>`AUD-VAL-147` | three relocated generic modules, Garrigue, the a.e. HK foundation, both bounded historical HK1964 consumers and Audit | eight affected-target `lake build` modules | passed, 9,416 jobs; no changed-module warnings; 23 existing warnings in six unchanged modules; targeted evidence, not a repository-wide build |
| <a id="aud-val-148"></a>`AUD-VAL-148` | unchanged declaration/axiom coverage and immutable dependency identity | `scripts/audit.sh`, `scripts/check-pins.py`, ten resolved-checkout inspections, eight public API checks and six named helper reports | passed: unchanged 1,623 proved rows / 1,639 named reports; all six helper reports exactly `propext`, `Classical.choice`, `Quot.sound`; both HK interfaces remain available; ten packages pinned, detached and tracked-clean |
| <a id="aud-val-149"></a>`AUD-VAL-149` | old/new path bijection, mathematical and unrelated-state preservation, retired active references, graph and exposition | move-aware baseline checks; exact code/proof/manifest/Audit recovery; import-graph isomorphism, staging consumers, links and dossier discovery; three isolated-cache companion renders and changed layout schematic inspection | passed: 204 modules / 431 acyclic edges; eleven generic staging modules with real outside consumers; unchanged 384 dossier discovery/ownership entries; three existing companions render to 3/4/4 pages, citations resolved with no box/reference/citation diagnostics |

The ball-mass and inverse-moment modules move byte-for-byte to their already declared Mathlib
subject/file paths. The finite-product module has only an overview addition recording its reviewed
`MeasureTheory/Constructions/Pi.lean` destination and real a.e. HK consumer; all mathematical
code/proof tokens remain identical. Consumers change imports and source-path prose only. No
forwarding facade remains at an old source path, no native library file is copied and no carrier,
kind, ID, proposition or mathematical proof is introduced or renamed.

The theorem manifest, publication crosswalk and compendium manifest remain byte-identical.
Historical source/validation receipts are preserved as prefixes and appended to, not rewritten:
old path/hash evidence describes its recorded tree. Three existing companions change exactly one
source path string each, preserving all other bytes including their complete mathematical proofs.
Their final TeX logs each contain only the expected `epstopdf` warning that shell escape is disabled;
shell escape stays disabled and no EPS conversion is required. The changed layout schematic's
finite-product/HK region was rendered at readable resolution and inspected. Its other schematic
and all three relocated modules' mathematical schematics are byte-identical and reuse earlier
render evidence. No full-corpus render or new mathematical proof milestone is claimed.

| Exact validation identity | SHA-256 |
|---|---|
| repository-owned Lean source tree, sorted path/hash convention | `fc3622594b7402378a63b95821624318050448e7cc87e2cda437c12b50a8e72c` |
| `lean-toolchain` | `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` |
| `lake-manifest.json` | `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` |

The checked base is branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, plus predecessor Lean tree
`7f1b08739e8d77534185194a20eeb4cf4454cec94b26008ec92d0de8eef30b6c`. Of 755 baseline files/modes,
736 are unchanged in place; three are relocated (two byte-identical, one overview-only), and
sixteen existing import/document/audit files intentionally change. There are no net new repository
files. All source-owner identities/statuses/diffs, pins, roots and unrelated dirty work are
preserved; ignored/untracked package contents are not exhaustively audited. Existing ignored
retired-module `.olean` caches were not deleted, so source retirement is not presented as a claim
that old imports cannot resolve from historical caches.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, for bounded agent self-review,
not independent expert, upstream maintainer or human scientific acceptance. This placement
alignment does not establish port readiness or migrate every earlier staging path. All prior
weak-testing, local-energy, Carleman, UCP/nonvanishing and concrete electronic-HK obligations
remain unchanged. No staging/commit/push, dependency or namespace-root change, new worktree,
owner mutation/contact, external port/submission/publication, canonical promotion, scientific
validation claim or PF/GptLean reuse occurs.

## Admissible cutoff testing in the first-order weak formulation

<a id="aud-val-150"></a>
### `AUD-VAL-150` — Affected-target compilation of actual weak-testing support

The eight supporting lemmas recorded in `AUD-SRC-045` compile on Lean 4.36.0 / Lake
`5.0.0-src+611c117`, with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The exact sorted-path Lean tree SHA-256 is
`6b9dd679bed9bb8a5ffa685aee7aa17e2d8d1ec5757d0122e5af6fb54b3d1e3b`, including `ProjectKoios.lean`.
`lean-toolchain` remains `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`;
`lake-manifest.json` remains `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.

`LEAN_NUM_THREADS=1 lake build` was supplied exactly these seven affected targets, derived from
the complete current import graph:

- `ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.BesselPotentialSpace`;
- `ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.SobolevForm`;
- `ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.LocalSobolev`;
- `ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SchwartzSpace.ScaledCutoff`;
- `ProjectKoios.Analysis.UniqueContinuation.Garrigue`;
- bounded unchanged consumer `ProjectKoios.QuantumMechanics.HilbertSpaces.SpaceD.SobolevLaplacian`;
- `ProjectKoios.Audit`.

Lake completed successfully, 9,416 jobs. The 23 existing warnings remain confined to the same six
unchanged modules; the five changed mathematical modules have no diagnostics. This is targeted
compilation, not a new repository-wide build. Toolchain/dependency/root identity is unchanged,
and all import consumers are explicitly covered. Prior full-build evidence remains historical
rather than being relabelled as a full build of this descendant tree. Populated .lake state is
reused; nothing is updated, deleted or rematerialized.

Evidence workspace: `/private/tmp/projectkoios-admissible-weak-testing.f0oOksgh/`, especially
`commands.json`, `affected.json` and `targeted-build.log`. Exploratory failed probes and the
resolved initial namespace ambiguity are not accepted final evidence.

<a id="aud-val-151"></a>
### `AUD-VAL-151` — Axioms, admissions, pins and eight weak-testing controls

`LEAN_NUM_THREADS=1 bash scripts/audit.sh` passes: **1,631 proved manifest theorem/lemma rows and
1,647 unique named reports**. All reports, including the eight additions, use only `propext`,
`Classical.choice` and `Quot.sound`, or a subset thereof. The predecessor's entire named-report
map is preserved, with exactly the eight new names. Admission/axiom-declaration scans cover
repository-owned Lean sources including comments; accepted controls are also scanned. No
scientific axiom, admission, placeholder endpoint, native-decision bypass or new carrier is used.

`./scripts/check-pins.py` passes. All ten resolved dependencies remain pinned to their selected
immutable revisions, detached and tracked-clean. Ignored/untracked dependency bytes are not
exhaustively certified. Owner repository branches, HEADs, recorded status and diff hashes match
the 755-file baseline, including References' pre-existing dirty bibliography.

`lake env lean -j 1 …/Contracts.lean` passes without diagnostics. Its eight standard-axiom-only
controls cover ordinary differentiation of a constant; complex weak multiplication; an auxiliary
near-one compact cutoff; a genuinely nonzero imaginary constant local solution at r = 1/2;
zero dimension; continuity with arbitrary L² coefficients not asserted to be gradients; arbitrary
values outside B1 without measurability there; and conjugated scalar behavior in the kinetic
slot. The nonzero local solution uses zero potential and no original global-L² premise; it is
not advertised as a normalized physical ground state or a nonzero-potential electronic model.

Accepted evidence: `audit.log`, `pins.log`, `final-contracts.log`, `records.json` and exact-tree
`validation.json` in the workspace. The first-order complex compact-test equation is an explicit
starting formulation; compatibility with an alternate second-order ordinary real-test encoding
has not been certified by these controls.

<a id="aud-val-152"></a>
### `AUD-VAL-152` — Preservation, exposition and bounded self-review

Against the 755-file baseline, **737 files and modes are unchanged, 18 files intentionally
edited and one companion added**. Original declaration kinds, IDs, proposition/proof tokens and
prior manifest rows are preserved; Audit appends eight reports. Historical HK1964 leaves, both
reusable HK interfaces, namespace roots, package configuration, dependencies, source crosswalks
and unrelated dirty work retain their baseline bytes. The two older companions change only
remaining-work scope appendices; all prior mathematical exposition/proofs remain unchanged.
Historical source/validation receipts are append-preserved at their original paths and trees.

The import graph remains acyclic: **204 modules and 433 project-local edges**, exactly the two
new staging edges needed for Bessel realization and weighted pairing. All eleven staging modules
retain actual outside consumers; staging still imports only Mathlib or same-staging modules.
Current relative document links/anchors and all **385 compendium entries** resolve with unique
owning modules and contiguous ownership groups. No historical-path facade is created.

The new complete eight-lemma/proof admissible-testing companion renders to **six pages**. The
scope-updated source-preparation and complex-pairing companions render to **four pages each**.
The final TeX logs have no missing citations, boxes or other diagnostics beyond one expected
shell-escape-disabled epstopdf warning per document. The changed pages and all five source
schematics were visually inspected. A schematic edge incorrectly suggesting reuse of the fixed
quantitative bump for the qualitative auxiliary cutoff was removed; the latter has its own
intermediate radii. The source graph was enlarged for readable inspection of its new testing
region. These are bounded renders, not a full-corpus or compendium render.

The complete companion proofs, ordinary weak/local integrability guards, actual L² representative
transport, conjugation and source kinetic convention, strict compact support at the endpoint,
real outside consumers, evidence identity, and remaining-work claims were reread against code
and controls. The source slice proves actual η²ψ testing in the explicitly stated first-order
complex weak formulation, without original global L²/H¹ or H² assumptions. It does not prove
alternate-encoding equivalence, real energy, Caccioppoli, gradient flatness, corrected Carleman,
UCP/nonvanishing or a concrete physical HK theorem.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent
self-review, not independent expert review, human source/reference acceptance, upstream readiness,
publication or scientific validation. The goal remains faithful implementation of the author's
corrected v7 proof, with prerequisites and formulation obligations made explicit; Garrigue's
non-strict/degenerate HK method is not rewritten as the original strict HK1964 method. No staging,
commit/push, dependency/root change, new worktree, cleanup, owner mutation/contact, external
submission/publication, canonical promotion or PF/GptLean reuse occurs.

## Cited UCP proof-source intake

<a id="aud-val-153"></a>
### `AUD-VAL-153` — Source-only preservation and bounded acquisition/locator checks

`AUD-SRC-046` records a **partial source inspection**, not a completed UCP proof or source-chain
audit. The operator selected corrected Garrigue2018's cited mathematical route. New mathematical
code is paused while exact source versions, locators and proof dependencies are checked.

Source tree: branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; all owned Lean bytes remain at sorted-path tree SHA-256
`6b9dd679bed9bb8a5ffa685aee7aa17e2d8d1ec5757d0122e5af6fb54b3d1e3b`. Lean 4.36.0 / Lake
`5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` are unchanged. `lean-toolchain` and
`lake-manifest.json` retain SHA-256 values
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` respectively.

Of the 756 baseline files, **752 files and modes are byte-identical and four documentation files
are intentionally edited**, with no new repository file. All Lean declarations, assumptions,
IDs/proof tokens, Audit, manifest, crosswalks, roots/configuration, proof companions and unrelated
dirty work remain unchanged. The previous exact-tree build/audit receipts remain their own
accepted evidence; no Lean build or axiom report is rerun or relabelled as new source-reading
proof. Documentation inspection introduces no theorem-status, scientific axiom, toolchain or
dependency change. Historical literature/validation receipts are append-preserved.

In `/private/tmp/projectkoios-ucp-source-chain.RX9GqWOb/`, the References-owned API creates,
round-trips and verifies three schema-4 acquisition manifests on an explicitly local private root.
Their sizes/hashes match the independently read PDF observations. No canonical asset or accepted
citekey is materialized, and no rights assertion is elevated to clearance. The apparent Georgescu
PDF is rejected as a two-page crawler stub despite its valid PDF header. Its official public
IIIF article manifest instead supplies sixteen actual page scans, pp. 655–670, with individually
verified hashes, dimensions and ordered labels. OCR/native text is only machine aid; selected
pages are visually checked, not accepted as complete transcripts or a full-paper proofread.

Checked source locators include Georgescu §1 pp. 655–656, Lemma 1 p. 657 and Theorem 2/proof
pp. 662–663; sequel v1 Theorem 1.1 p. 3/Corollary 1.2 p. 4 and selected §2 proof pages; published
Theorem 2.1 p. 872/Corollary 2.2 p. 873 and §3 proof pages; and later v3 Theorem 1.1 p. 3,
Corollary 1.2 p. 5 and §2 proof pages. Actual images—not just extracted text—support the observed
numbering, α/δ/constant differences and printed radius mismatch. These are inspection facts,
not verified replacements for the source statements. Additional Hardy/conjugation/coordinate
steps still require proof-source checking and formal derivation.

The original de Figueiredo–Gossez publisher endpoint denied access; its subscription reprint
provides only preview/metadata/references. Reed–Simon IV has no inspected relevant book pages.
Neither source's proof is called read merely because a DOI/ISBN or secondary quotation was found.
No unverified theorem number is assigned to Garrigue's Reed–Simon citation. The actual complete
source chain therefore remains **inconclusive for implementation readiness**. Lawful copies or
explicit local paths for these source portions are the immediate resource clarification; no
operator mathematical certification is requested.

The exact four-file diff, all current relative links/anchors, retained receipt prefixes, primary
asset hashes and owner repository branches/HEADs/recorded status/diff hashes pass the bounded
validator. No private PDF, source page, extracted transcript or generated publication artifact
is copied into Formal. No repository-wide build, staging/commit/push, dependency update/cleanup,
source-owner mutation, new worktree, login/purchase/contact, external submission/publication,
canonical promotion, scientific-validation claim or PF/GptLean reuse occurs.

Review outcome: `REVIEW_INCONCLUSIVE` for closing the full UCP proof-source chain; operator
request: `CLARIFICATION_REQUIRED` only for lawful missing-source access/paths. The bounded
source-only preservation checks pass; this is not independent expert review, human source
acceptance or a finding that the cited UCP theorem is false.

<a id="aud-val-154"></a>
### `AUD-VAL-154` — Supplied-copy inspection and source-only preservation

The operator supplied a local Reed–Simon IV PDF and identified de Figueiredo–Gossez in Downloads.
`AUD-SRC-047` records the resulting original-text inspection and its explicit applicability
limits. This resolves the previous **access** request, not the entire UCP source-chain readiness.
No new Lean theorem, energy estimate, source theorem acceptance or scientific-validation claim
is introduced.

Source identity remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, owned Lean tree
`6b9dd679bed9bb8a5ffa685aee7aa17e2d8d1ec5757d0122e5af6fb54b3d1e3b`. The toolchain,
`lean-toolchain` SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`
and `lake-manifest.json` SHA-256
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` are unchanged.
No Lean build or axiom audit is rerun: this is documentation-only source inspection, not a
change to formal theorem/assumption status, pins or reproducibility claims. Earlier compilation
and audit receipts remain evidence for their exact trees and unchanged Lean bytes, not evidence
that a newly read external proof has been formalized.

The 756-file baseline in `/private/tmp/projectkoios-ucp-local-sources.EqrxejFI/` is preserved
except for **four intentional documentation edits**; **752 files/modes are unchanged**, no
repository file is added or removed, and all Lean/Audit/manifest/crosswalk/configuration/roots,
proof companions and unrelated dirty work retain their bytes. Earlier source/validation records
are exact append-preserved prefixes; source-map sections 1–16 remain unchanged. All relative
links/anchors in the four changed documents, `git diff --check`, recorded owner repository
branches/HEADs/status/diff hashes and unchanged empty index pass the private preservation
validator. These checks do not stage, commit or mutate any owner repository.

The two original PDFs retain their bytes, mode, size, device, inode, mtime and flags. Their private
mode-0400 copies match independently recorded size/hash observations. The References-owned
schema-4 two-entry acquisition manifest is canonically replayed and verified; candidate identities
remain unaccepted and rights/manuscript status not-assessed. Ingestion's byte-owned native
extraction bundles were semantically replayed, with every artifact hash/size checked. The article
has nine PDF pages, including its cover; the 404-page book has **no native text**, despite the
existence of machine page-marker artifacts.

The native renderer supplies nine article and thirty selected book images. Thirty book OCR
results strictly deserialize through the owner API and match their source/page frames, request,
processor and image bytes; decoded image dimensions are independently checked. Rendering the
book at 144 DPI was correctly refused by the unchanged 25-million-pixel cap; reducing to 48 DPI
permits bounded rendering without weakening that cap. Failed profile/render/API attempts are
kept as diagnostics, not accepted source or proof evidence. Successful acquisition, native
extraction and selected-page reading logs are separately identified in the private README.
No full-book OCR or manual transcript acceptance is claimed.

All eight original article pages were visually inspected: Proposition 3 p. 343, Lemma 1
pp. 343–344, and the density-point/Sobolev/dyadic proof pp. 344–345. Selected book images verify
XIII.57 p. 226, XIII.63 p. 240, Appendix to XIII.13 pp. 239–244, especially local enlargement and
compact-path/finite-ball propagation pp. 242–243. The book's operator-bound/bounded-coefficient
hypotheses are not mistaken for Garrigue's rough form/fractional ones. The original article's
N ≥ 3 and real-scalar setting, finite local masses, actual double-radius domain, complex/a.e.
transport and translated propagation are recorded as implementation obligations. Reading them
is not a kernel derivation; all new mathematical code remains paused.

No private PDF, page image, OCR/native transcript or generated source artifact enters Formal;
no canonical identity/citekey, rights clearance, CleanTranscript, publication, contact, purchase,
login, dependency change, `.lake` cleanup, new worktree or PF/GptLean reuse is authorized or
performed. The earlier `AUD-SRC-046` / `AUD-VAL-153` outcomes are not retroactively rewritten.

Bounded local-copy inspection/preservation outcome: `NO_BLOCKING_FINDINGS`. Complete corrected
UCP source-chain readiness: `REVIEW_INCONCLUSIVE`, with the sequel version/domain/Hardy/operator
calculations still to check. Immediate operator request: `NONE`; the two lawful-copy resources
have been supplied and no operator mathematical certification is required. This is bounded
agent self-review, not independent expert or human source/scientific acceptance.

## Exact weak real energy and uniform local gradient estimate

<a id="aud-val-155"></a>
### `AUD-VAL-155` — Affected-target production compilation

`AUD-SRC-048` records six new supporting lemmas: the ordinary smooth-cutoff square-Laplacian
formula and guarded integral, actual H¹ first-order Green, weak-local cutoff Green, exact source
real energy/form rearrangement, and Garrigue's local gradient-energy estimate (a Caccioppoli
estimate). The source is corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), proof p. 6;
de Figueiredo–Gossez Lemma 1, equation (8), pp. 343–344 is a comparison, not a substituted proof.

Source identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, owned Lean sorted-path tree SHA-256
`a2b395a6fcc61e9b45b6fabf3758ad34dcb792658389af8a4a9384e63e972822`. Lean remains 4.36.0,
Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. `lean-toolchain` and `lake-manifest.json` retain
SHA-256 values `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` respectively.

Production validation uses the bounded reverse-import closure: Schwartz `Deriv`,
`BesselPotentialSpace`, `LocalSobolev`, unchanged `SobolevForm`, Garrigue, unchanged SpaceD
`SobolevLaplacian`, and Audit. `LEAN_NUM_THREADS=1 lake build` with these seven explicit targets
succeeds (**9,418 jobs**). This is affected-target compilation, not a repository-wide build.
The 23 replayed warnings occur only in the same six unchanged baseline modules; no changed module
introduces a warning. No dependency/toolchain, root or package configuration changes require
escalating to a repository-wide build. Prior full-build evidence is not relabelled as validation
of this descendant or a publication snapshot.

Workspace: `/private/tmp/projectkoios-garrigue-local-energy.monaWYk8/`. Accepted production
logs are `targeted-build.log`, `audit.log` and `final-contracts.log`; `commands.json` records the
actual command vectors and exit statuses. The earlier private `Caccioppoli2.lean` harness and
development/attempt logs are diagnostic development evidence, not substituted production proof.
An unused automatically included finite-dimensional section parameter in a new private smooth
product helper was removed before this final build; the six public statements were unchanged.

<a id="aud-val-156"></a>
### `AUD-VAL-156` — Named axioms, analytic guards and boundary controls

The admission scan, manifest coverage check and production Audit compilation pass:
**1,637 proved theorem/lemma rows and 1,653 unique named axiom reports**, six additional reports.
All reports are axiom-free or use only `propext`, `Classical.choice` and `Quot.sound`; every new
lemma uses only those three standard axioms. The preceding 1,647-name axiom map is preserved.
No admitted declaration marker, scientific axiom, native-decision bypass or unsafe implementation
is introduced. The complete owned-Lean scan includes comments. All ten resolved dependency
revisions remain pinned, detached and tracked-clean; ignored/untracked dependency bytes are not
exhaustively certified. `pins.log` is reused across the final private-helper warning fix because
the dependency/toolchain identity and configuration bytes were unchanged.

Eight named private controls compile against the production modules and have standard-only
axiom reports. They cover ordinary differentiation of a constant; Green with a nonreal phase;
empty-basis/zero-dimensional square Laplacian; a nonzero imaginary constant local solution;
the uniform gradient bound including r = 1/2; zero-dimensional exact energy with a = −2,c = 0;
arbitrary, not globally measurable outside-B1 values; and conjugated scalar behavior in the
kinetic test slot. These are analytic interface controls, not normalized physical-ground-state
or nonzero-potential electronic examples.

The exact identity and form rearrangement require no signs on a,c. Only the uniform bound uses
a < 1,c > 0 and actual B1 squared-mass integrability, explicitly retained at r = 1/2. No a ≥ 0,
original global L²/H¹/H² or classical derivative assumption is added. Actual integrability is
proved before integral algebra and monotonicity; a.e. realizations are not promoted to pointwise
equality. Native kinetic −Δ and Fourier 2π conventions are unchanged. The source-facing starting
equation remains the explicit first-order complex compact-test equation, not a certified conversion
from an alternate second-order ordinary real-test encoding.

<a id="aud-val-157"></a>
### `AUD-VAL-157` — Preservation, exposition and bounded self-review

Against the 756-file baseline, **738 files and modes are unchanged, 18 files intentionally
edited and two files added**: the narrow generic Schwartz derivative staging module and the
complete local-energy companion. Original declaration kinds, stable IDs, outer variables and
proposition/proof tokens in the extended modules are preserved. Removing the six appended rows
and reports recovers the preceding manifest and Audit bytes; historical source/validation records
are exact append-preserved prefixes. Historical HK1964 leaves, both reusable HK interfaces,
publication crosswalks, roots/configuration and unrelated dirty work retain their baseline bytes.
Recorded source-owner branches, revisions, status/diff hashes and the unchanged empty Formal index
pass preservation checks. No owner repository is edited.

The import graph is acyclic with **205 modules and 434 project-local edges**: the one new edge
is Garrigue's actual import of the narrow Schwartz derivative module. All twelve generic staging
modules have outside consumers and import only Mathlib or same-staging subjects. Relative document
links/anchors and all **386 compendium entries** resolve with unique owning modules and contiguous
ownership groups. There is no forwarding facade or broad new namespace root.

The new six-lemma/proof textbook companion renders to **six pages**, with point-of-use source
citations and all supporting Green, integrability, norm and absorption arguments. The scope-updated
admissible-testing, preparation and pairing companions render to six, four and four pages. Their
prior mathematical statements/proofs remain byte-identical. Final TeX logs have no unresolved
citations, missing bibliography, box diagnostics or other warnings except one expected
shell-escape-disabled epstopdf warning per document. The new companion, changed scope pages and
four source schematics were visually inspected. These are bounded renders, not a full-corpus
or compendium render. Local display bibliography metadata does not accept source identity,
transcripts, rights or scientific correctness.

The exact candidate, analytic hypotheses, complex/real factors, weak derivative carriers,
radius-uniform constant order, strict support and mass guard at the endpoint, empty basis,
arbitrary outside behavior, historical preservation and remaining-work boundaries were reread
against code, companion and controls. A new private-helper linter warning was fixed and the
production evidence replayed; exploratory failures remain diagnostics. The bounded validator
records exact file hashes, all-three-library candidate hashes, import closure, links, ownership,
render identities and preservation in `validation.json`.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent
self-review, not independent expert review, human source/reference acceptance, upstream readiness,
publication or scientific validation. Derivative infinite-order decay, Proposition 2.1,
Lemma 2.2(ii), alternate equation-encoding compatibility, corrected Carleman, propagation,
UCP/nonvanishing and concrete electronic HK remain unproved by this slice. The separately proved
abstract strict-ground-state equality for equal densities remains independent of this continuum
analysis. No staging/commit/push, dependency/root change, worktree creation, .lake cleanup,
owner mutation/contact, external submission/publication, canonical promotion or PF/GptLean reuse
is performed.

## First-derivative infinite-order mass decay

<a id="aud-val-158"></a>
### `AUD-VAL-158` — Affected source/Audit compilation

`AUD-SRC-049` records the single new supporting `GARRIGUE2018-UCP-LEM-014`: the proved uniform
local gradient-energy bound transfers every nonnegative real original mass-decay order to first
weak basis derivatives, choosing input order q+2. The direct source is corrected Garrigue v7,
§2 Step 2, Lemma 2.2(i), final implication in the proof p. 6. No gradient-decay endpoint is assumed.

Source identity remains branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with owned Lean sorted-path SHA-256
`7cf019b54448eceaa54244b0de1c92e414f1996f8db41a2fe172fcca2d7bdb5d`. Lean 4.36.0 / Lake
`5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` are unchanged. `lean-toolchain` SHA-256 remains
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json`
remains `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.

The reverse-import closure of the changed Lean surface is Garrigue and Audit. The two explicit
Lake targets compile successfully (**9,418 jobs**); the matching job count to the preceding
tranche does not turn this into a repository-wide build. The same 23 warnings are replayed from
six unchanged baseline modules; no new production warning is introduced. No dependency, root,
package or broad-foundation change requires a full-build escalation. Workspace:
`/private/tmp/projectkoios-garrigue-gradient-decay.f8x98wsj/`; accepted commands and logs are
`commands.json`, `targeted-build.log`, `audit.log`, `pins.log` and `final-contracts.log`.
Earlier scratch/development logs remain diagnostic, not substituted production evidence.

<a id="aud-val-159"></a>
### `AUD-VAL-159` — Named reports, radius controls and analytic boundaries

The owned-Lean admission scan including comments, manifest coverage and production Audit pass:
**1,638 proved theorem/lemma rows and 1,654 unique named reports**, exactly one additional
report. The predecessor 1,653-name axiom map is preserved. Every report is axiom-free or uses
only `propext`, `Classical.choice`, `Quot.sound`; the new lemma uses those three standard axioms.
All ten dependencies remain immutable, detached and tracked-clean at the recorded revisions;
ignored/untracked dependency bytes are not exhaustively certified.

Four named private controls compile warning-free with standard-only reports: ordinary derivative
of a constant; all real orders for a function zero inside B1 with arbitrary, not assumed measurable
outside values; fractional output order 1/2 at radius 1/2; and empty basis/zero dimension with
output order zero. The ordinary local function is actually constructed in the controls and
passed through the production weak-equation interfaces. An unused named local let in the control
statement was underscored, and only that changed control was recompiled; unchanged production
build/audit/pin results are reused.

The mass hypothesis is stated directly for the ordinary local ψ, without a new predicate or
an original global-L²/H¹/H² premise. The established L²-class `HasInfiniteOrderZero` definition
is unchanged. The conclusion returns actual inner gradient integrability and a positive constant
before all 0 < r ≤ 1/2, for every real q ≥ 0. A half-unit neighborhood suffices for the local
infinite-order conclusion; original gradient mass on all B1 is not claimed. The explicit B1
original mass guard remains at the radius endpoint. No a ≥ 0, classical derivative, Carleman,
UCP or alternate equation-encoding equivalence is assumed.

<a id="aud-val-160"></a>
### `AUD-VAL-160` — Preservation, exposition and bounded self-review

Against the 758-file closed-energy baseline, **742 files and modes are unchanged, 16 files
intentionally edited and one complete companion added**. The earlier Garrigue declarations,
outer variables and proposition/proof tokens, all prior manifest rows and Audit reports,
historical HK1964 proofs/IDs and both reusable HK interfaces are preserved. The four older
companions change only scope appendices; all previous mathematical statements and proofs retain
their bytes. Earlier source/validation receipts remain append-preserved and exact-tree-specific.
Recorded owner branches/revisions/status/diff hashes, roots/configuration, crosswalks, unrelated
dirty work and the unchanged empty Formal index pass preservation checks.

The graph remains acyclic at **205 modules and 434 local edges**, with no new import or staging
subject. All twelve staging modules retain real outside consumers. Current relative document
links/anchors and **387 compendium entries** resolve with unique owning modules and contiguous
ownership groups. Native real-power algebra is reused instead of introducing a wrapper framework.

The new complete gradient-decay companion renders to **three pages**. Updated energy,
admissible-testing, preparation and pairing companions render to six, six, four and four pages.
All final logs are free of unresolved citations, empty bibliographies and box diagnostics;
only one expected shell-escape-disabled epstopdf warning occurs per document. All three new pages,
changed older scope pages and the updated source schematic were visually inspected. This is
bounded rendering, not a full-corpus/compendium render. The selected source's existing page-6
image was reread and its v7 PDF hash replayed, without another extraction/transcription pipeline.

The real-order q+2 shift, constant/radius quantifiers, weak/local regularity, finite-mass guards,
zero-dimensional and arbitrary-outside controls, unchanged native carriers, source fidelity,
preservation and remaining claims were reread against code and companion. The private validator
records exact candidate/evidence hashes, all-three-library candidate hashes, import closure,
links, ownership, renders and preservation in `validation.json`.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent
self-review, not independent expert review, human source/reference/transcript acceptance,
scientific validation, publication authority or novelty evidence. The first-derivative mass-decay
conclusion is proved for the explicitly stated first-order weak equation; alternate second-order
ordinary real-test encoding compatibility remains unproved. Proposition 2.1, Lemma 2.2(ii),
corrected Carleman, propagation/UCP/nonvanishing and concrete electronic HK remain further work.
No staging/commit/push, dependency/root change, new worktree, cleanup, owner mutation/contact,
external submission/publication, canonical promotion or PF/GptLean reuse is performed.

## Critical Sobolev on actual H¹ local cutoffs

<a id="aud-val-161"></a>
### `AUD-VAL-161` — Affected-target production compilation

`AUD-SRC-050` records four supporting lemmas: smooth basis-derivative L² comparison, native
smooth critical GNS with actual power integrability, guarded actual-H¹ critical Lq closure,
and the local weak cutoff assembly with nonnegative kinetic correction A−L. The critical
estimate explicitly requires n > 2 and positive finite q with 1/q = 1/2−1/n. It is a
Proposition 2.1 prerequisite, not the positive-measure reduction or an all-dimension claim.

Source identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, owned Lean sorted-path SHA-256
`390ec2a5fbfff5f4b78359ff7d62d5256b8658a3d8e12cf7d46366e11ad4bd29`. Lean remains 4.36.0,
Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. `lean-toolchain` and `lake-manifest.json` retain
SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` respectively.

The bounded reverse-import closure consists of the new generic `SobolevInequality`, Garrigue
and Audit. The three explicit targets compile successfully (**9,434 jobs**). This is targeted
compilation, not a repository-wide build; the increased job count reflects newly reached native
imports, not dependency identity changes. The same 23 warnings occur only in six unchanged
baseline modules; changed production modules and final controls have no warnings. No root,
package, toolchain/dependency or broad-foundation change requires full-build escalation.

Workspace: `/private/tmp/projectkoios-h1-critical-sobolev.oeci9r1k/`. Accepted commands and logs:
`commands.json`, `targeted-build.log`, `audit.log`, `pins.log`, `final-contracts.log`. Earlier
private smooth/H¹/cutoff harnesses and failed development elaborations are diagnostic evidence,
not production acceptance. No full build is relabelled from an earlier tree.

<a id="aud-val-162"></a>
### `AUD-VAL-162` — Named reports, analytic guards and boundary controls

The admission scan including comments, manifest coverage check and production Audit compilation
pass: **1,642 proved theorem/lemma rows and 1,658 unique named axiom reports**, four additions.
The preceding 1,654-name map is preserved. Every report is axiom-free or uses only `propext`,
`Classical.choice`, `Quot.sound`; all four new lemmas use those standard axioms. Local operator-
norm/integral subclaims are proof steps inside the audited first lemma, not unreported top-level
proof declarations. All ten dependency revisions are immutable, detached and tracked-clean;
ignored/untracked dependency bytes are not exhaustively certified.

Seven named private controls compile warning-free and have standard-only reports: ordinary
weak derivative of a constant; actual three-dimensional H¹ to L6/power bound; six-dimensional
critical L3; noninteger exponent 10/3 in dimension five; rejection of a finite positive critical
q under the two-dimensional critical relation; empty-basis smooth derivative comparison; and
an actual nonzero imaginary constant inside B1 with arbitrary, not assumed measurable outside
values. The last control constructs the existing scaled cutoff at r = 1/2 and verifies actual
critical L6/power integrability without a global-L² premise on the original function. These
are analytic controls, not normalized physical-state or concrete electronic-potential bindings.

Native GNS is applied only to smooth compact approximants, with finite extended seminorms
checked before real conversion. Actual q-power integrability of the rough original-function
realization is established by nonnegative Fatou before Lq membership. Native Bessel J¹-valued
toLp is not confused with Pu, a.e. identities are not promoted to pointwise equalities, and
ordinary derivative/Fourier conventions are unchanged. The source cutoff result uses no potential
or PDE, no original global H¹/H², and no zero boundary trace. Its signed correction A−L is
proved nonnegative via the exact kinetic norm, not silently estimated with the wrong sign.

<a id="aud-val-163"></a>
### `AUD-VAL-163` — Preservation, exposition and bounded self-review

Against the 759-file closed-gradient-decay baseline, **746 files and modes are unchanged,
13 files intentionally edited and two files added**: the narrow generic Sobolev inequality
module and the complete four-proof companion. Original Garrigue statements, IDs, outer variables
and proposition/proof tokens, historical HK1964 and both reusable HK interfaces are preserved.
Removing the four new manifest rows/Audit reports recovers their preceding bytes. Existing
bibliography entries remain byte-identical; one noncanonical display entry is added. Every
older companion remains unchanged. Historical source/validation receipts retain exact prefixes
and tree identity. Owner branches/revisions/status/diff hashes, roots/configuration/crosswalks,
unrelated dirty work and the unchanged empty Formal index pass preservation checks.

The graph is acyclic at **206 modules and 436 project-local edges**, with exactly the two new
edges needed for generic closure and its actual Garrigue consumer. All thirteen staging modules
retain outside consumers and import only Mathlib/same staging. Relative document links/anchors
and **388 compendium entries** resolve with unique owning modules and contiguous ownership groups.
There is no forwarding facade, competing carrier or broad new initializer.

The new four-lemma/proof textbook companion renders to **five pages**, with point-of-use native
GNS/source citations, explicit operator-norm and guarded integral algebra, full a.e.-subsequence/
Fatou closure, and the local kinetic correction. Final TeX has no unresolved references/citations,
empty bibliography, box diagnostics or unexpected warnings beyond the expected shell-escape-
disabled epstopdf warning. A math-bearing heading's PDF bookmark was made explicit before the
accepted final render. The smooth-proof exposition says real inner-product space, not complete
Hilbert space: codomain completeness is required only for the H¹ closure. All five pages and
the two source schematics were visually inspected;
this is not a full-corpus or compendium render. No duplicate source transcription is created.

The finite-dimensional/critical-exponent hypotheses, native real view of the complex codomain,
actual integrability and finite-seminorm guards, representative-safe limit, constant quantifiers,
local cutoff support, nonnegative signed correction, real outside consumer, historical preservation
and source/remaining-work boundaries were reread against code, controls and complete exposition.
The bounded validator records exact candidate hashes, twelve native candidate-file hashes,
imports/affected targets, ownership/links and render/preservation evidence in `validation.json`.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent
self-review, not independent expert review, human source/reference/transcript acceptance,
scientific validation, novelty evidence or publication authority. Quantitative cutoff kinetic
control by doubled-ball mass, zero-set Hölder, density-point selection, translation and dyadic
assembly remain open, as do lower-dimensional cases, alternate equation encoding, Lemma 2.2(ii),
corrected Carleman, propagation/UCP/nonvanishing and concrete electronic HK. The separately
proved abstract same-density strict-state equality remains independent. No Git promotion,
dependency/root change, cleanup, worktree creation, owner mutation/contact, external submission,
canonical promotion or PF/GptLean reuse is performed.

## Cutoff kinetic control and critical a.e. zero-set Hölder

`AUD-SRC-051` closes the kinetic and Hölder prerequisites left open at the preceding checkpoint,
not Proposition 2.1 or its density-point/iteration conclusion. Four supporting `lemma` declarations
were added: `ANALYSIS-HOLDER-LEM-001/002`, `GARRIGUE2018-UCP-LEM-016/017`. No old stable ID,
proposition, proof, outer variables or declaration presentation kind is changed. The exact signed
correction cancels, with fixed a < 1,c > 0 and actual B1 mass; original global regularity, a ≥ 0,
L ≥ 0, pointwise zeros, assumed energy/Sobolev endpoints and zero boundary trace are not introduced.

Identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; Lean 4.36.0, Lake `5.0.0-src+611c117`.
Accepted owned-Lean tree SHA-256:
`f964951c58fcb384dbcddf4b92c1e40e435409bb06e7b4bd4b1f87c08e2a6b7a`.
Recipe: SHA-256 of concatenated `relative-path + space + file-SHA256 + newline`, ordered by
Python `sorted(Path)` over owned Lean modules and `ProjectKoios.lean`. `lean-toolchain` hash
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and manifest hash
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` are unchanged.
Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha remain
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. All ten dependencies are pinned/detached/tracked-clean;
ignored/untracked dependency bytes are not exhaustively certified. No update/cleanup was run.

Workspace: `/private/tmp/projectkoios-cutoff-kinetic-holder.u5l70ct5/`. Baseline/source snapshots,
plan, candidate searches/hashes, production records, command logs, controls, render receipts and
the new exact-tree preservation validator are retained there. Failed development/early-control
logs remain diagnostic history, not accepted proof evidence. Historical validators were not
executed as acceptance programs on this descendant; only four pure parsing helpers are reused.

| ID | Scope | Exact command/evidence | Result |
| --- | --- | --- | --- |
| <a id="aud-val-164"></a>`AUD-VAL-164` | changed generic/source modules and bounded audit consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Analysis.UniqueContinuation.Garrigue ProjectKoios.Audit ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Function.LpSeminorm.CompareExp` | passed, 9,436 jobs; three affected targets, not a repository-wide build; same 23 warnings in six unchanged modules, none in changed mathematical modules |
| <a id="aud-val-165"></a>`AUD-VAL-165` | owned declarations/admissions, named axioms and pins | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; `./scripts/check-pins.py`; final seven-control `lake env lean -j 1` | passed: 1,646 proved rows/1,662 unique named reports, exactly four additions, old 1,658-name map preserved; all reports standard-only or axiom-free; all seven controls standard-only/warning-free; owned source scan includes comments and has no admissions |
| <a id="aud-val-166"></a>`AUD-VAL-166` | exact-tree preservation, source/API/manifest, import/consumer graph, links, dossier ownership and bounded renders | `validation.json`, `records.json`, `commands.json`, `affected.json`; two no-shell-escape TeX/Biber renders and two Mermaid renders | passed: 761 baseline files, 747 unchanged files/modes, 14 reviewed edits/two additions; 207 modules/437 acyclic local edges, exactly one new edge; all fourteen staging subjects have outside consumers; 389 contiguous uniquely owned dossiers; new complete four-proof companion and prior scope-updated critical companion each five pages, all ten pages/two schematics inspected; only expected final epstopdf shell-escape-disabled warnings; no full-corpus/compendium PDF render |

The seven controls exercise: ordinary constant weak derivatives; nonzero atomic q = 2; null-set
q = 2 including 0^0; finite-set restriction under infinite ambient counting measure; a singleton
spike equal to zero a.e. but nonzero pointwise; nonzero imaginary local constant with a = −2 in
zero dimension; and the three-dimensional critical q = 6 mass comparison at r = 1/2 with nonzero
imaginary constant inside B1 and arbitrary outside values. These are bounded interface/kernel
controls, not independent proof review or scientific evidence. Initial controls' coercion,
restricted-zero-filter and local-function simplification issues were fixed without changing the
production mathematical tree. No linter suppression or native-decision bypass was used.

The new helper imports only Mathlib; source assembly applies the already proved actual-H¹
Sobolev estimate to the **same energy-produced v**, not independently chosen witnesses. Hölder
requires actual Lq and finite set measure; square integrability precedes decomposition, and
extended factors are finite before real conversion. A.e. zero transport is not pointwise promotion.
Critical q is positive/finite with 1/q = 1/2−1/n, n > 2; q > 2 and 1−2/q = 2/n are derived.
The positive constant precedes every zero set and radius. The exact comparison is
M(r) ≤ C vol(Bᵣ minus Z)^(2/n) r⁻² M(2r), with unchanged radii r,2r and actual mass guards.

Older companions are byte-preserved except the preceding critical companion's remaining-work
appendix; its mathematical body is unchanged. New-companion citation placement and norm notation
were polished after first render, then only that changed companion was rerendered/reread. Final
TeX logs have resolved references/bibliographies and no overfull/underfull, missing-glyph or
hyperref math-bookmark warnings. Initial automatic multipass citation warnings are not final
warnings. New display bibliography does not modify old entries or confer canonical identity.

The new validator checks preserved historical mathematical tokens/outer variables, prior manifest
and audit rows, old bibliography entries and receipt prefixes; unchanged roots/configuration,
HK1964 leaves/interfaces and all unrelated baseline bytes/modes; package pins and recorded owner
Git states, with their dirty-state limits. It checks actual affected import coverage, staging
boundaries/real outside consumers, links and complete-dossier discovery. No generated output
enters the repository. Source images/pages and the selected v7 PDF identity were reread/replayed
without new transcription, acquisition or owner mutation.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent self-review,
not independent expert review, human source/reference/transcript acceptance, scientific validation,
novelty or publication authority. Ball-volume scaling, fixed density-point choice, translated
weak forms/domains, order-dependent radii/thresholds and finite dyadic iteration remain open.
So do lower-dimensional cases, alternate equation encoding, Lemma 2.2(ii), corrected Carleman/
sequel/Hardy obligations, propagation/UCP/nonvanishing and concrete electronic HK. Independently
proved abstract equal-density strict-state equality and both potential-recovery interfaces remain
unchanged. No Git promotion, dependency/root change, cleanup, worktree creation, owner contact,
external submission, canonical promotion or PF/GptLean reuse is performed.

## Volume normalization, fixed density point and origin mass contraction

`AUD-SRC-052` records five supporting lemmas, closing native Haar normalization, selection of
one fixed density point, uniform complement thresholds, relative mass control and every positive
mass contraction at a supplied origin density point. It does not close actual selected-point
weak-PDE/form transport, finite dyadic decay, full Proposition 2.1 or UCP. The critical PDE route
is n > 2; generic volume has n > 0 and generic density includes zero dimension/infinite-measure
sets. No old proposition/proof/ID/kind is changed, and no new carrier/predicate is introduced.

Identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; Lean 4.36.0 / Lake `5.0.0-src+611c117`.
Accepted owned-Lean tree SHA-256:
`febc026a38c37a3eff1a87753078b4612e335d4f3bd4a758bbd9d702ef6bb55a`.
Recipe: SHA-256 of concatenated `relative-path + space + file-SHA256 + newline`, Python
`sorted(Path)` over owned Lean modules and the narrow root. Toolchain hash
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and manifest hash
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5` are unchanged.
Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib/Alpha
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Ten dependencies are pinned/detached/tracked-clean;
ignored/untracked dependency bytes are not exhaustively certified. No update or cleanup occurred.

Workspace `/private/tmp/projectkoios-density-volume-cjwd3qja/` contains the fresh 763-file baseline,
source snapshots, frozen plan, all-three-library candidates/hashes, development history, accepted
commands/logs, controls, exposition/render receipts and the new exact-tree validator. Historical
acceptance programs were not replayed on this descendant; only four pure parser helpers are reused.

| ID | Scope | Command/evidence | Result |
| --- | --- | --- | --- |
| <a id="aud-val-167"></a>`AUD-VAL-167` | changed source/new generic modules and bounded audit consumer | `LEAN_NUM_THREADS=1 lake build ProjectKoios.Analysis.UniqueContinuation.Garrigue ProjectKoios.Audit ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Measure.Lebesgue.EqHaar ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Covering.DensityTheorem` | passed, 9,444 jobs; four affected targets, not a repository-wide build; same 23 existing warnings/six unchanged modules, no changed-module warnings; extra imports/jobs are not changed pins |
| <a id="aud-val-168"></a>`AUD-VAL-168` | declaration/admission/axiom coverage and pins | `LEAN_NUM_THREADS=1 bash scripts/audit.sh`; `./scripts/check-pins.py`; eight final `lake env lean -j 1` controls | passed: 1,651 proved rows/1,667 unique named reports, exactly five additions; predecessor 1,662-name map preserved; all standard-only or axiom-free; eight controls standard-only and warning-free; owned admission scan includes comments |
| <a id="aud-val-169"></a>`AUD-VAL-169` | exact-tree/older-work preservation, source/API/manifest, graph/consumers, links/dossier ownership and bounded renders | `validation.json`, exact input/command/record hashes; two isolated no-shell-escape TeX/Biber renders and three Mermaid renders | passed: 763 baseline files, 749 unchanged files/modes, 14 reviewed edits/three additions; 209 modules/439 acyclic local edges, exactly two new edges; sixteen staging subjects have real outside consumers; 390 contiguous uniquely owned dossiers; new complete five-proof companion and prior scope-updated companion each five pages, all ten pages/three schematics inspected; final warnings only expected epstopdf shell-escape-disabled notices; not a full-corpus/compendium PDF render |

Controls exercise ordinary weak constant derivatives, one point in a positive real interval,
a zero set of infinite ambient measure, zero-dimensional density-point selection, zero geometric
threshold, the noninteger critical volume exponent 2/5, a nonzero imaginary constant inside B1
with arbitrary outside values at radius 1/2, and origin mass contraction for every κ > 0 with
zero inside B1/arbitrary outside values. They are bounded interface/kernel controls, not
independent proof or scientific acceptance. Early probe/control notation, coercion and finite-
filter issues were fixed; a control-window timeout was isolated without increasing heartbeats
or suppressing linters. Failed/partial logs are diagnostic, not accepted axiom evidence.

Actual finite closed-ball/complement measures precede real monotonicity. Open complements are
only majorized by closed complements; no boundary equality is assumed. Native Haar scaling
cancels r⁻² with r > 0,n > 0. Native density is instantiated, not assumed as a custom package;
nonzero restricted measure selects one fixed point before all thresholds. Real ratio conversion
is continuous at one, ball denominators are positive/finite for tested r > 0, and real measurable
intersection/complement decomposition is guarded. The threshold radius includes its upper
endpoint via an Ioc right-neighborhood interval. No pointwise function zero is inferred.

The source C = K ν^(2/n) > 0 precedes Z,ε,r. The same prior exact weak-local/energy/Sobolev state
is reused through the proved mass estimate; original global L²/H¹/H²/measurability, zero trace,
a ≥ 0 and a lower/absolute signed-correction bound are not added. Actual B1 mass remains explicit,
including r = 1/2. At a supplied fixed origin density point, ε = (κ/C)^(n/2) yields each positive
contraction uniformly below a chosen radius. No density point is reselected per κ, and no dyadic
or infinite-order endpoint is assumed. Complex V remains only norm-controlled support.

All older companions are byte-preserved except the preceding kinetic/Hölder remaining-work
appendix; its mathematical body is unchanged. Old bibliography entries, prior manifest/Audit
rows, source/API/validation prefixes, historical HK1964 declarations/proof tokens/outer variables,
both HK interfaces, roots/configuration and unrelated baseline bytes/modes are preserved. All
ten pins and the recorded References/Obsidian Git states are unchanged within stated dirty-state
limits. During final closeout, read-only inspection observed Ingestion master advance externally
from `968c917601dc5f8bd9fdf46e5c98935def31b41b` to
`f12dd15b163a45b178d890e358a81fa2d4c63910`, with its tracked/status/diff state still clean.
The starting baseline is not rewritten: a separate owner-advance receipt records the old/new
identities, ancestry and read-only inspection. No actor or content acceptance is inferred.
Ingestion is not a pinned Lean dependency, and changed tracked owner source was not a proof/render
input. Formal's HEAD/tree and all twelve native candidate hashes remain unchanged; this session
performed no owner mutation, restoration or contact. Owner-wide byte preservation is therefore
not claimed for Ingestion.

The initial bounded TeX window ended after first-pass PDFs, before Biber completed; this was
not accepted. The same isolated output/cache state was resumed, without deletion/rematerialization,
and both final renders completed with resolved citations/references, no overfull/underfull or
missing-glyph diagnostics, and only the expected final no-shell-escape epstopdf warning each.
Existing selected source images/extraction were reused and reread, and the v7 PDF hash replayed;
no new transcript, acquisition or owner mutation/contact occurred.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. Bounded agent self-review, not
independent expert review, human source/reference/transcript acceptance, scientific validation,
novelty or publication authority. Actual selected-point weak-function/domain/test/form transport
with exact derivative norm preservation, finite dyadic decay/initial mass/monotonicity,
lower-dimensional cases, alternate equation encoding, Lemma 2.2(ii), corrected Carleman/sequel/
Hardy inputs, propagation/UCP/nonvanishing and concrete electronic HK remain unproved. Existing
`HasInfiniteOrderZero` and independently proved strict-state equality remain unchanged. No Git
promotion, dependency/root change, cleanup, worktree creation, owner contact, external submission,
canonical promotion or PF/GptLean reuse is performed.

## Centered norm mass and selected scalar positive-measure reduction

The operator requested continuation of one coherent centered, spinor-ready mass/dyadic batch
and selected scalar n>2 assembly. This closes that bounded implication under its explicit
first-order weak interface, not the whole printed proposition in every dimension/encoding,
Carleman/UCP/nonvanishing, coupled Pauli/SOC operators, matrix-potential uniqueness or physical HK.
Five generic supporting lemmas, eight source supporting lemmas and one principal theorem have
new stable IDs; established propositions/proofs/kinds and historical HK remain unchanged.
Source/native fit and exact candidates are `AUD-SRC-053`; the living origin-interface manifest
scope note is updated without changing its ID/name/kind/status/content or attached proposition.

Private evidence workspace: `/private/tmp/projectkoios-centered-dyadic-h7glh0nm/`.
Starting baseline: 766 files and the closed `febc026a…` owned-Lean tree, preserving unrelated
uncommitted work. Current validated owned-Lean tree:
`803d9ce84c15f387296a72a9b782504227c2b3ec9904ecba494571a6f669c9d6`.
Recipe remains SHA-256 over relative path, space, file SHA-256 and newline, ordered by Python
`sorted(Path)` over owned modules and root. Formal HEAD remains
`ac275efec23aa90905c0b67c02ab4361dc8f3bc5`; branch `review/conjugate-linear-coordinate-algebra`.
Lean 4.36.0 / Lake 5.0.0-src+611c117; `lean-toolchain` SHA-256
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and
`lake-manifest.json` SHA-256 `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.
Mathlib is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha are
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Ten dependencies remain immutable, detached and
tracked-clean. Ignored/untracked owner/dependency bytes are not exhaustively certified.

| Record | Scope | Exact evidence | Result and limit |
|---|---|---|---|
| <a id="aud-val-170"></a>`AUD-VAL-170` | affected-target production compilation and immutable pins | `lean-identity.json`, `commands.json`, `targeted-build.log`, `pins.log`, `affected.json` | passed: seven exact affected modules/consumers including source, four changed/new generic subjects, bounded SpaceD consumer and Audit; 9,446 jobs; unchanged 23 warnings in six byte-preserved older modules, none in the new surface; populated .lake reused; not a repository-wide build |
| <a id="aud-val-171"></a>`AUD-VAL-171` | named proof reports, admissions and typed boundary controls | `audit.log`, final `Controls.lean` / `final-contracts.log`, `records.json` | passed: 1,665 proved lemma/theorem rows, 1,681 unique named reports; old 1,667-name report map preserved, exactly fourteen additions; every report standard-only or axiom-free, new results and thirteen controls standard-only; owned admission-marker scan includes comments; no accepted placeholder or native-decision bypass |
| <a id="aud-val-172"></a>`AUD-VAL-172` | exact-tree/old-work preservation, graph/real consumers, source/API/manifest, links/dossiers and bounded visuals | `validation.json`, `visual-review.json`, `render-results.json`, `diagram-results.json`, `tex/pages.json`, source/input/record hashes | passed: 766 baseline files, 748 unchanged files/modes, 18 reviewed edits and three additions; every old mathematical token/outer-variable context preserved in changed mathematical modules; old companion body/bibliography entries and historical receipt prefixes preserved; 210 modules/440 acyclic local edges, exactly one new edge; seventeen generic staging subjects have real non-Audit outside consumers; 392 unique contiguous owned dossiers; three bounded dossiers, 4/6/5 pages, and six schematics inspected; not a full-corpus/compendium PDF render |

The finite core selects a positive contraction radius before the tested radius, checks every
intermediate dyadic input and the actual terminal mass, and covers zero mass/order, fractional
orders, exact dyadic scales and the rest of the unit interval. It is norm-valued, not an assumed
decay endpoint. Native compact-test inclusion restricts the same ordinary weak derivatives; the
larger original-coordinate form window replaces the API-induced translation detour. The same
actual energy state supplies Sobolev/Hölder, and the signed correction cancels without a≥0/L≥0.
The principal theorem constructs critical q and selects one native density point before all
orders. Its actual centered unit mass comes from compact-local L² on the compact closed ball,
not solely local data on an open unit ball or a totalized integral. No pointwise zero is inferred.

The thirteen fresh controls cover a nonzero terminal profile; all real orders and fractional/
exact dyadic endpoints; zero terminal mass/order zero; constructed critical q in dimension five;
impossibility of a positive critical q in dimension two; atomic norm-mass monotonicity with the
incomplete rational codomain; arbitrary-center native complex two-spinor mass with nonzero
outside values and no original global L²; native weak restriction to a non-origin interval and
an empty domain with spinor codomain; the principal real-potential theorem for an a.e.-zero spike
whose point value is I; an actual larger source window with nonzero local imaginary solution,
arbitrary possibly nonmeasurable outside values, arbitrary center and radius 1/2; and a=-2 in
zero dimension for the centered kinetic source interface. The latter does not assert the
critical endpoint in dimension zero. Control elaboration diagnostics are not accepted results.

The new generic five-proof companion is four pages and the new source nine-proof companion six;
the prior volume/density companion is five pages with only its scope appendix changed. All
fifteen pages and six diagrams were inspected, with full-size reads of dense mathematical and
updated regions. The new energy statement is kept together and the authority paragraph no
longer orphans at a page boundary. Final logs have no overfull/underfull, missing-glyph,
unresolved citation/reference or empty-bibliography diagnostics; each has only the expected
epstopdf shell-escape-disabled warning. Rendering uses isolated output/Biber cache, no shell
escape, and does not rematerialize dependencies or regenerate a source transcript.

New exact-tree validation reuses only four pure parsing-function ASTs from a historical helper;
no historical acceptance program is executed on this descendant. Prior full-build evidence is
reused under unchanged toolchain/dependencies; all descendant affected modules are compiled.
A publication/release freeze would still require a full build of its exact frozen tree. Formal
HEAD, roots/configuration, all older work and the recorded References/Obsidian/Ingestion states
are preserved. The Ingestion baseline is already the separately recorded f12dd15b… descendant;
no owner is restored, mutated, contacted or newly accepted by this batch.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is bounded agent
self-review, not independent expert review, human transcript/reference acceptance, scientific
validation, novelty, rights clearance or publication authority. Scalar energy does not prove
coupled Pauli/SOC estimates or spin conservation/collinearity; AΨ=0 and Ψ≠0 do not imply a matrix
A=0. Lower-dimensional/alternate-encoding cases, Lemma 2.2(ii), corrected Carleman/sequel/Hardy
inputs, propagation/UCP/nonvanishing and concrete electronic HK remain separate. No Git staging,
commit, push, dependency/root change, cleanup, worktree, external submission, canonical promotion,
owner contact/mutation or PF/GptLean reuse is performed.

## Actual weak-local H² derivative-mass transfer

The operator authorized the recommended coherent corrected-v7 Lemma 2.2(ii) batch. This closes
its selected **scalar real-potential ordinary weak-H² derivative-mass implication**, not the
whole printed source in every encoding, an unbounded square-root/form-order bridge, corrected
Carleman, UCP/nonvanishing, physical electronic HK or coupled Pauli/SOC recovery.
[`AUD-SRC-054`](source-library-provenance.md#aud-src-054) records source identity, all-three-library
fit and the two disclosed adaptations; the [living API map](../api-maps/garrigue-2018-scalar-ucp.md#25-actual-weak-local-h2-derivative-mass-transfer)
records exact inputs and results. Three constructions and 31 supporting lemmas retain new
`DEF`/`LEM` IDs and their exact presentation kinds; no supporting result is promoted to THM.

Private evidence workspace: `/private/tmp/projectkoios-h2-laplacian-decay-s88pwkxk/`.
Starting baseline: 769 inventory files and 210 owned Lean files, closed tree
`803d9ce84c15f387296a72a9b782504227c2b3ec9904ecba494571a6f669c9d6`.
Current validated owned-Lean tree, over 212 files:
`000f166747ecc260c54925e5fbaa2ae284d84341d25e642fa6b0e232dc4e7a99`.
Recipe is SHA-256 of relative path, space, file SHA-256 and newline in Python `sorted(Path)`
order. Formal HEAD stays `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, branch
`review/conjugate-linear-coordinate-algebra`; all changes remain uncommitted.
Lean is 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake 5.0.0-src+611c117.
`lean-toolchain` SHA-256 is
`582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`;
`lake-manifest.json` SHA-256 is
`4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`.
Mathlib remains `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/Alpha remains
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Ten dependencies are immutable, detached and
tracked-clean. Ignored/untracked owner/dependency bytes are not exhaustively certified.

| Record | Scope | Exact evidence | Result and limit |
|---|---|---|---|
| <a id="aud-val-173"></a>`AUD-VAL-173` | current-tree affected production compilation and immutable pins | `lean-identity.json`, `commands.json`, `affected.json`, `targeted-build.log`, `pins.log` | passed: eleven exact changed/affected modules and bounded consumers, 9,450 jobs; all six generic subjects, source, SobolevInequality/Bochner Set/physical SpaceD consumers and Audit; unchanged 23 warnings in six byte-preserved older modules, none in the new surface; populated .lake reused; **not** a repository-wide build |
| <a id="aud-val-174"></a>`AUD-VAL-174` | named reports, admissions and fresh typed boundary controls | `audit.log`, final module-boundary `Controls.lean` / `contracts.log`, `records.json` | passed: 1,696 proved lemma/theorem rows, 1,715 unique named reports; predecessor 1,681-name map preserved exactly, 34 additions; all reports standard-only or axiom-free; 14 controls plus three named helpers; owned marker scan includes comments; no admitted endpoint, native-decision bypass, opacity change, raised heartbeat budget or linter suppression |
| <a id="aud-val-175"></a>`AUD-VAL-175` | current-tree preservation, source/API/manifest, graph/consumers, links/dossiers and bounded visuals | `validate.py`, `validation.json`, `visual-review.json`, `render-results.json`, `diagram-results.json`, `tex/pages.json`, frozen evidence hashes | passed: 769 baseline files, 751 unchanged bytes/modes, 18 reviewed edits and seven additions; old mathematical tokens/proofs/kinds/outer contexts, manifest rows, named report map, companions/bibliography entries and historical receipt prefixes preserved; 212 modules / 442 acyclic local edges, two new source imports; 19 generic subjects have real non-Audit outside consumers; reviewed local links resolve and 397 uniquely owned contiguous dossiers are discovered; five dossiers, 22 pages and eight current schematics inspected; not a full-corpus/compendium render |

The mathematical chain constructs actual original-function and ordinary Laplacian L² maps on
native H², one compact-smooth H² sequence controlling both norms, actual same-cutoff H² product
realization, exact H² Green and signed-a,c weighted closure with genuine integrability before
its real bound. Original ψ,V,G,H and derivative coordinates stay fixed at x₀. The explicit
compact closed unit ball inside Ω supplies actual terminal masses. No original global regularity,
classical rough derivative, zero trace, outside measurability or pointwise zero is added.

The gradient transfer uses proved H² interpolation, not an unimplemented unbounded operator-order
bridge. Laplacian localization retains the source product/form/absorption mechanism with proved
cross-error coefficient **eight**, not a certification of the printed four. The exact rational
four-coefficient diagnostic is not a PDE/source-lemma counterexample. Source a remains signed:
A=max(a,0)<1, positive Young parameter and strictly positive absorption denominator are derived
before all radii. Every real nonnegative output order has positive constants before all 0<r≤1.
These new supporting results impose no dimension restriction; the earlier n>2 theorem is unchanged.

Fresh module/public-interface controls cover native complex two-spinor original/Laplacian
realizations and simultaneous approximation; valid Young and signed remainder; exact printed-four
arithmetic; nonzero terminal/fractional/unit/order-zero/signed-upper profiles; empty-basis Laplacian;
arbitrary atomic spinor measure; empty-window real-Banach Hessian extraction; a=-2 in zero dimension;
a nonzero centered H² cutoff at r=1/2 retaining its nonhomogeneous cutoff Laplacian and arbitrary
possibly nonmeasurable outside values; and the final native derivative assembly on an a.e.-zero
spike with ψ(x₀)=I and real V=1 inside, arbitrary outside ψ/V. A.e. conclusions do not force the
chosen representative's point value to vanish. Failed elaborations remain diagnostics, not
accepted proof evidence.

All five new companions contain the full 31 supporting proofs and three constructions, with
source-role/hypothesis exposition, actual amsthm statements, exact factors and authority appendices.
Their final page counts are 4/4/3/4/7. Every page and all eight schematics were inspected; dense
realization/Green, local upgrade, weighted Fatou, interpolation, signed absorption, native principal
statement and source-delta regions were reread at full size. The principal statement and the
printed-four diagnostic/qualification are each kept together. Final logs have no overfull/underfull
boxes, missing glyphs, unresolved references/citations or empty bibliography diagnostics, only the expected
shell-escape-disabled epstopdf notice. Isolated no-shell-escape TeX/Biber output stays outside Git.
A reserved Mermaid node and misleading schematic role edges were corrected in comments, then the
exact descendant affected Lean tree was replayed. No older companion mathematics is edited.

This new validator reuses only the four pure `strip_comments`, `math_tokens`, `reports`,
`bib_entries` function ASTs, recording their identity; no historical acceptance program is executed
on a descendant. Historical full-build evidence is reused under unchanged dependency/toolchain
identity, while all current affected targets are checked. A release/publication freeze still
requires a full build of its exact frozen tree. Scratch and development receipts are not relabelled
as final production evidence. The original References/Obsidian/Ingestion states, including the
previously recorded Ingestion f12dd15b… advance, remain preserved, not newly accepted remediation.

Review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, for this bounded selected
tranche only. This is AI-assisted agent self-review, not independent expert review, human
transcript/reference acceptance, scientific validation, novelty, rights, upstream or publication
authority. Corrected sequel/Carleman/Hardy/normalization/cutoff-limit reconciliation remains the
next analytic gate; applicable UCP/nonvanishing and physical electronic HK remain unproved.
Spinor-ready native analysis does not imply spin conservation/collinearity, coupled Pauli/SOC
continuation, or matrix recovery from AΨ=0, Ψ≠0. Historical HK1964 state equality and both
conditional HK interfaces remain unchanged. No Git staging/commit/push, dependency/root change,
cleanup, worktree, owner contact/mutation, external submission/publication, canonical promotion
or PF/GptLean reuse is performed.

<a id="aud-val-176"></a>

## `AUD-VAL-176` — Initial source-only SciLean / LeanBLAS vendoring

This is bounded source/interface integration evidence for [`AUD-SRC-055`](source-library-provenance.md#aud-src-055) and [`AUD-DEP-007`](dependency-audit.md#aud-dep-007), not a verified native backend, numerical certificate or new mathematical theorem. Formal base: branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, dirty working tree with unrelated work preserved. The 212 existing ProjectKoios Lean files retain tree SHA-256 `000f166747ecc260c54925e5fbaa2ae284d84341d25e642fa6b0e232dc4e7a99`.

Lean remains 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`. `lean-toolchain` retains SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json` retains `4854285512498c87dc59f0e4d675212f0afcb7b8b65eafc91fbf47a5bbd667c5`. The changed `lakefile.toml` has SHA-256 `bf8b371492c023d92a002ec9a7e72e96dbdf17d20ea2f82cb25e07475dbd3118`; it adds only the two narrow source-library profiles and keeps the default ProjectKoios target. The [vendored inventory](../../vendor/upstream.json) identifies all selected upstream/local bytes.

| Check | Result and exact scope |
|---|---|
| Original source identity | All 605 SciLean and 31 LeanBLAS archive files matched their original Git blobs before selecting the 12-source-file slice; immutable commits and per-file provenance recorded |
| `python3 -B scripts/check-vendor.py` | Passed: five Lean files, five C files and two headers; 36,640 bytes including the two unchanged upstream licences; exact imports/symbol inventory, notices, local hashes and source-only build policy |
| Inventory controls | Ten `unittest` cases passed, including nine rejection controls for source tampering, unlisted source, floating identity, missing licence, a missing vendored-C ignore exception, a forbidden import with a refreshed hash, native-build settings, symlinks and FFI imports into the mathematical tree |
| Selected Lean profiles | `lake --no-cache --wfail build SciLean LeanBLAS`: passed, 13 Lake jobs, no warnings; original namespaces/signatures/symbols retained with explicit Lean 4.36 module visibility |
| Loaded vendored logical audit | `tests/lean/VendorFFI.lean`: exactly five modules / 29 loaded declarations; 27 axiom-free and two using only `propext` and/or `Quot.sound`; no custom, admitted or native-evaluation proof axiom |
| Lean boundary controls | Empty-buffer size checked by kernel reduction; Float ring/field instances absent; proposed reflexive conversion-preservation and empty-dot-product proofs fail; all seven opaque data interfaces have non-propositional types; no FFI call evaluated |
| Native-source compatibility | Five C files pass Apple Clang 21.0.0 `-std=c11 -Wall -Wextra -Werror -fsyntax-only` against the existing Lean/CBLAS headers; no object linking, library loading or numerical execution |
| Repository-wide gate | `LEAN_NUM_THREADS=1 lake build`: passed, 9,481 jobs, 2026-12-01 17:18:52Z–17:19:04Z; 23 preserved warnings in the unchanged ProjectKoios sources. This default-target full build is separate from the five-module selected-profile build |
| Full audit driver | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh`: passed, 17:26:33Z–17:27:38Z, no warnings; now also runs the vendor integrity/build/logical-boundary checks; unchanged 1,696 proved rows / 1,715 unique named ProjectKoios axiom reports |
| Pins / whitespace | Pin inspection passed with all ten unchanged resolved immutable Git revisions; `git diff --check` passed |

The C syntax-check environment used `/opt/homebrew/opt/openblas/include/cblas.h` SHA-256 `81f7d936ebf24a06f8d4012db34d90df4dadec55fae598e208d20679491ef4ab` and `openblas_config.h` SHA-256 `042ee5cc45acbde929d92b5679bd86d553c2b2fd6899a0c2be64ab95dafb680c`. These identify available compile-time headers only; no OpenBLAS version, binary identity, ABI or backend behavior is adopted or certified. Logical fallback bodies of opaque external declarations are not proved equivalent to their C replacements, even when their logical axiom reports are empty.

Final source-visibility review caught the pre-existing generated-`*.c` exclusion hiding the five retained native C files from ordinary Git inclusion. Exact path exceptions and a negative integrity test now prevent that omission; all 21 new files are visible to Git, while generated build output remains ignored. The earlier incomplete visibility receipt is retained as development history, not final acceptance evidence.

Private evidence is retained at `/private/tmp/projectkoios-numerics-candidates.qzzqoYOj/vendoring/`: original archives/tree/source receipts, the pre-edit Formal baseline, development diagnostics, final full-build/audit logs, `vendor-axioms.json`, inventory controls, C syntax checks, pin and preservation evidence. The full-build log SHA-256 is `41ed71ebc014381f05292ad74af06bdcf86d0edd8f14b71d71dbc4259b43035f`. Generated build output remains in ignored `.lake` state; no source archives, binaries or runtime state are added to Git.

Bounded author review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`, for the initial source-only profile. This is not independent/human/scientific acceptance. Native memory/ABI/numerical qualification and concrete certificate/input/output binding remain open before linking or execution; AD/specification vendoring remains a later consumer-specific selection, not an accepted clean SciLean cone. No existing mathematical status/ID, owner repository, runtime calculation or certificate is changed. No commit, remote, push, install, dependency update, new worktree, publication or release occurs.

<a id="aud-val-177"></a>

## `AUD-VAL-177` — Checked binary64 word-level dot product

This record validates the authorized [checked-dot slice](../tasks/numerics/dot-product.md), [`AUD-SRC-056`](source-library-provenance.md#aud-src-056) and selected dependency adoption [`AUD-DEP-008`](dependency-audit.md#aud-dep-008). Scope: local word-level acceptance soundness, exact strided-view arithmetic/extraction, selected library compatibility and logical trust. It is not native BLAS refinement, original-byte/parser authentication, runtime scientific-certificate acceptance, a physical result or whole-library acceptance.

Formal base: branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, dirty working tree with unrelated work preserved. The 214 owned Lean files have tree SHA-256 `6a88bc30567e4ff9d8766167c15f31acafccedaa675a6550eb43bfea457a4edf`: two new modules plus the explicit Audit import/reports, with all earlier mathematical modules unchanged. Lean remains 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`. `lean-toolchain` remains SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; new `lakefile.toml` is `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`, and new `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. Only the two recorded immutable numerical dependencies were added; all ten old resolved revisions are unchanged. All twelve dependency checkouts matched their locked commits and had clean tracked/visible-untracked status; ignored build state is excluded from that claim.

| Check | Result and exact scope |
|---|---|
| Selected API/source qualification | FloatLib `Model.RealSemantics` + `Format.Catalog` and LeanCert `API.Bounds`; 39/31 own source modules, including the generated-documentation frontend helper, inventoried/hashed and selected MIT/Apache-2.0 headers, root notices and compiler-equation surfaces reviewed; not all upstream modules or legal title |
| Named local reports | Eight supporting lemmas: seven use only `propext`, `Classical.choice`, `Quot.sound`; `spanBounds_index` uses only `propext`; thirteen definitions/constructions retain `DEF` IDs and no supporting lemma is relabelled `THM` |
| Affected-target build | `lake --no-cache --wfail build ProjectKoios.Numerics.Blas.DotProduct`: passed, 5,999 jobs, both new modules and bounded imports; no warnings |
| Kernel controls | `tests/lean/CheckedDot.lean`: 34 examples pass, including absence of Float ring/field instances, both error signs, nonfinite/noncanonical data, malformed arithmetic views, padding/strides, empty/signed-zero cases, subnormal errors down to `2^-2148`, cancellation and a derived real-error guarantee; no native verification tactic, scientific calculator or FFI call |
| Loaded logical profile | Exactly 68 modules / 4,203 declarations: 35 FloatLib modules / 1,241 declarations, 31 LeanCert modules / 2,871 declarations, two new local modules / 91 declarations; 1,654 axiom-free / 2,549 standard-only; no `sorryAx` or native-evaluation proof axiom |
| Replacement inventory | 29 proved compiler-equality declarations and nine generated constructor-index implementation replacements; audit rejects other replacement shapes. Logical equality/axiom checks do not prove compiler or processor behavior |
| Excluded imports | No SciLean/LeanBLAS execution module, LeanCert umbrella/admitted `CertifiedBounds.Li2` or `Tactic.Verification`, or unchecked host-FPU path in the accepted profile |
| Dependency-change repository-wide gate | `LEAN_NUM_THREADS=1 lake --no-cache build`: passed, 9,679 jobs, 2026-12-01 18:17:37Z–18:19:44Z; 23 preserved warnings in unchanged older modules. This is a default-target full build, distinct from the selected profile tests |
| Full audit driver | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh`: passed, 18:21:16Z–18:23:06Z, no warnings; includes both vendor and checked-dot profiles, existing admissions scan and unchanged old named reports plus the eight new ones |
| Coverage / pins | 1,704 proved theorem/lemma rows / 1,723 unique named axiom reports; all twelve resolved Git revisions and four direct dependency declarations pinned to immutable commits |
| Existing vendor integrity | Ten source-inventory unit tests passed; retained 12 source files / five Lean modules / seven opaque interfaces unchanged; no native linking or execution |
| Preservation / documentation | 867-file baseline: 846 unchanged, 21 scoped changes, zero missing, six new Git-visible files; 293 local Markdown links checked with explicit HTML-anchor support; 398 discovered dossiers exactly match the manifest, not rebuilt as a corpus; all old Audit bytes recovered after removing only the new import/reports and their separator |
| Proof companion | Five-page, bibliography-backed complete eight-lemma dossier compiled with no shell escape; no unresolved references/citations, empty bibliography, overfull/underfull boxes or missing glyphs; only expected shell-escape-disabled epstopdf warning. All pages visually inspected; a short split statement was kept together |
| Schematics | Both source-defined Mermaid blocks rendered and visually checked using the existing Chrome executable; no browser installation; generated outputs remain private |

The reconciled source inventory and loaded proof environment are different scopes: the 70-file source inventory includes the loaded `FloatLib.Util.Declaration` documentation-syntax helper and over-approximates the final loaded environment by four FloatLib source files; no claim is made that all four are kernel imports or serve a particular execution phase. Final reconciliation caught and added that MIT-licensed helper to the source/hash review; it defines documentation-comment syntax, not numerical operations or proof assumptions. Transitive axiom metadata covers the declarations actually loaded, including imported private-helper dependencies; no `import all` or logical audit of unused/unimported modules is claimed. Kernel-only closed checks prove their exact Boolean certificates, not correctness of compiled/native checker execution. The fixed Dyadic resolution is not a completeness or cost bound; no new heartbeat, linter suppression or native fallback was used.

The only physical/runtime conclusion is that none is supplied: the mathematical guarantee is about exact supplied words. Original bytes, parsing, data/result provenance, buffer contents/capacity/allocation, memory/ownership/aliasing/alignment, ABI/conversions and backend identity remain open before enabling any call. The C-int32/index64 guard is a necessary arithmetic profile, not host detection or a full memory-safety theorem. No KSD calculation validator, scientific runtime certificate or effective-mass bound is introduced. These limits are `SAFE_TO_DEFER` for this disabled-native word-level milestone and must be revisited before execution or application acceptance.

Private evidence: `/private/tmp/projectkoios-numerics-candidates.qzzqoYOj/checked-dot/`, including the exact pre-edit baseline, old manifest/config, selected-source profile, twelve dependency identities, development diagnostics, final controls/axiom/replacement profile, build/audit logs, complete dossier and both rendered diagrams, plus preservation/link/manifest checks. Full-build log SHA-256: `a2b61652a0df23169fc7af407f00299379dfc09d8693ca265eb7ec22eeeead60`; audit log SHA-256: `c73dc43fdbc1b99481e60290b0c43c1eb6801d1ea0dcf65420fdfba60e3ceb99`. These are local development receipts, not a release/archive or fresh-machine reproducibility attestation.

Bounded author review outcome: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. Review is not independent/human/scientific acceptance. Historical HK1964, its independent state equality, both conditional HK interfaces and all Garrigue/DFT progress remain unchanged. No existing theorem proposition or ID, source-owner checkout, runtime calculation or canonical/publication artifact is mutated. There is no Git staging/commit/push, repository remote change, new worktree, toolchain migration, OpenBLAS installation, scientific execution, publication or release. The one named dependency update and two new immutable dependency materializations are explicit above.

<a id="aud-val-178"></a>

## `AUD-VAL-178` — Adopted scalar Bloch/chain analytic curvature

Scope: the authorized exact-model extension in [`AUD-SRC-058`](source-library-provenance.md#aud-src-058) and its [model/API map](../api-maps/tight-binding-curvature.md). It proves finite one-orbital Alpha symbol derivatives, separate real projection/exact-Hermitian reality, reciprocal scaling, and a genuine existing core/Alpha chain consumer. It adds no runtime certificate, numerical calculation, byte binding or scientific-validation result.

Formal identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, dirty source tree with unrelated work preserved. There are 216 owned Lean files with tree SHA-256 `e0e309ca7420b76f4e362d85d02d42d9ad17aa7d7c50c0277839e8a86be96187`. The only changes to the 214 old owned Lean files are the explicit Audit import/reports; two new subject leaves add the model extension. There is no package/namespace-root initializer change. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, all twelve resolved Git revisions and direct pins are unchanged. `lean-toolchain` remains SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lakefile.toml` remains `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`; `lake-manifest.json` remains `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`.

| Check | Evidence / scope |
|---|---|
| Smallest adopted API harness | Selected pinned Alpha `Bloch.PointSymmetry`, `Crystal.BrillouinCoordinates`, `Bloch.TightBindingChain` build passed, 6,201 jobs; no warning; existing populated dependency state reused, no update/rematerialization |
| Affected production target | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.CondensedMatter.TightBindingChain.Dispersion`: passed, 6,804 jobs; both new modules and their bounded imports, no warnings |
| Named declarations | Five constructions, 23 supporting lemmas and two principal curvature theorems; all 25 proved named declarations have explicit reports using exactly `propext`, `Classical.choice`, `Quot.sound` |
| Exact-model controls | `tests/lean/BlochCurvature.lean`: 20 examples pass without warnings; displacement signs, missing $2\pi$/wrong-sign rejection, complex versus real projection, empty support, negative/zero scale, core/Alpha eigenstate action and finite-grid representative aliasing |
| Selected loaded profile | 431 declarations from the actually loaded condensed-matter modules: 90 axiom-free / 341 standard-only; 37 new local constants include 30 named declarations and seven generated proof helpers; all checked with transitive axiom metadata |
| Profile boundaries | No SciLean, LeanBLAS, FloatLib or LeanCert import in the exact-model control environment. This is not a whole-Physlib audit, hardware/compiler proof, or an audit of unimported upstream declarations |
| Full audit driver | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passed 2026-12-02 11:29:03Z–11:30:17Z, no warnings. Includes the new 6,804-job target/control profile, legacy 13-job vendor and 5,999-job word-checker profiles, named reports, coverage and admissions scan |
| Coverage / pins | 1,729 proved theorem/lemma rows / 1,748 unique named reports; immutable pin inspection passed; new supporting lemmas retain `LEM`, with the two genuinely principal results presented as `THM` |
| Proof expositions | Two complete bibliography-backed companions, five plus four pages, no undefined citations/references, missing glyphs, empty bibliography, overfull/underfull boxes or unresolved layout issue; only expected no-shell-escape epstopdf warning |
| Schematics | Both actual source-defined Mermaid diagrams rendered with the existing Chrome executable and visually inspected; generated files are private |
| Repository-wide evidence reuse | No new full build was required or run. Reuse [`AUD-VAL-177`](#aud-val-177)'s dependency-change full build of its recorded 214-file source tree: 9,679 jobs, log SHA-256 `a2b61652a0df23169fc7af407f00299379dfc09d8693ca265eb7ec22eeeead60`. This descendant is validated through the two new leaves, bounded consumer and current audit, not represented as a full build of the 216-file tree |

The earlier physical module selection exposed standard Lean 4.36 module visibility and a real/complex scalar-space inference mismatch; explicit public imports and Mathlib's existing `HasDerivAt.ofReal_comp` resolved them. No compatibility shim, new scalar instance, disabled linter, changed heartbeat, relaxed expectation or assumed endpoint was introduced. Prototype errors and diagnostics remain private development history, not accepted proof evidence. The admissions scanner also caught the ordinary prose verb “admit” in a header; that wording was changed without bypassing the scanner. The initial concurrent companion build encountered Biber's macOS extraction-cache/lipo error; serial bibliography replay and a forced complete LaTeX rule rerun after the failed cached state succeeded. Both final builds passed; the precise cache-error cause was not independently diagnosed. No `.lake` state was deleted or scientific calculation run.

The companions explicitly distinguish: positive infinite-lattice character versus negative finite-Bloch convention; fixed integer lifts versus cyclic labels; scalar symbol versus multiorbital eigenvalue Hessian; real projection versus exact Hermitian pairing; continuous dispersion versus finite-chain quantized eigenvalues; inherited positive spacing/nonzero site count versus a supplied spectral structure; and exact coordinate identities versus actual units/calibration. No extra $N\ge3$ or hopping-sign premise is imposed. Total zero-scale algebra is documented, not interpreted as a physical reciprocal coordinate. The particular KSD coefficient/lift inventory and rounded data, byte/parser/execution binding, weight/representation errors, omitted-tail/solver/interpolation bounds, effective mass and scientific acceptance remain open.

Private evidence is `/private/tmp/projectkoios-bloch-curvature.NT36yt/`: the 874-file original baseline, immutable source observations, smallest API harness/build, development/prototype logs, declarations and named reports, final selected profile and audit, complete rendered companions, both source schematics and scoped manifest/link/preservation receipts. Audit log SHA-256 is `cd4233aa94000a5ce76b7fdd166d4b4936e8f09a533354bf209f87a658fa7d9e`. These are development receipts, not a frozen release/publication or fresh-machine reproducibility attestation.

Bounded author review outcome: `NO_BLOCKING_FINDINGS`; operator request for this completed analytic milestone: `NONE`. This is not independent/human/scientific acceptance. Original HK1964, its independently proved state equality, both conditional HK interfaces, Garrigue/DFT mathematics, prior tight-binding work and the stopped fixture remain unchanged. No owner source, original result or private/canonical/publication artifact is mutated. No scientific/native execution, fresh capture, dependency/toolchain update, install, new worktree, staging/commit/push, repository remote change, publication or release is performed. The separate prospective runtime capture remains unexecuted and is not authorized by this analytic task.

<a id="aud-val-179"></a>

## `AUD-VAL-179` — Finite curvature truncation and source inventory

Scope: [`AUD-SRC-059`](source-owner-repositories.md#aud-src-059), extending the existing scalar dossier rather than creating a triangle-inequality dossier. The same-coefficient finite nested-support curvature bound is proved on the adopted Alpha carrier; a real Koios source consumer binds paired ordered positions, the actual range predicate and the inspected M1 fixed 64-label/range-one inventory. Exact coefficients remain supplied parameters. This is not a byte/parser/Float execution certificate, an infinite/continuum-tail estimate or scientific validation.

Formal identity: branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, dirty source tree with unrelated work preserved. The 217 owned Lean files have tree SHA-256 `9aa54f8b69f91fb70e088a86de21f963bf56813308bb183dfe72cde552b32661`. Among the 216 baseline owned Lean files, only the scoped scalar module extension and explicit Audit import/reports changed; the sole new Lean module is `BandGauge/Bloch/ScalarHopping.lean`. Established propositions/IDs, namespace/package roots and Lake configuration are unchanged. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, all twelve dependency revisions and pin files are unchanged. `lean-toolchain` SHA-256 remains `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json` remains `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; `lakefile.toml` remains `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`.

| Check | Evidence / boundary |
|---|---|
| Smallest proof development | Private generic finite-filter proof and ordered consumer compiled against existing pins; native finite sum/filter/image/norm APIs reused; diagnostics retained, no theorem assumptions relaxed |
| Affected warning-failing build | Scalar module, new `BandGauge.Bloch.ScalarHopping` consumer, bounded existing `CondensedMatter.TightBindingChain.Dispersion` consumer: passed, 6,806 jobs, no warnings; source-only comment clarification replayed through the final audit |
| New presentation | 17 named declarations: three constructions, twelve supporting lemmas, two principal theorems; append-only IDs and exact manifest rows; no old theorem relabelled |
| New named reports | All fourteen proved named constants standard-only: thirteen use `propext`, `Classical.choice`, `Quot.sound`; `coordinate_injective` uses only `propext` |
| Selected loaded profile | 450 declarations: 92 axiom-free / 358 standard-only; three local modules own 56 constants, including 48 proved constants and nine generated proof helpers; all selected transitive axiom sets checked |
| Controls | `tests/lean/BlochCurvature.lean` passes 35 exact examples: all twenty old controls plus finite empty/equal masks, inclusive range boundary, paired coefficient extraction, duplicate-label collision/injectivity failure, coefficient-position mismatch, squared-frequency scaling, nonreal projection, actual 64-label positions/formula, full-range selection and complex/real error-bound consumers |
| Audit driver | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passed, 2026-12-02 14:00:49Z–14:02:07Z, no warnings; includes 6,806-job affected targets, new controls/profile, old vendor/word-checker targets, named reports, admissions and coverage |
| Coverage / pins | 1,743 proved theorem/lemma rows / 1,762 unique named reports; immutable pin check passed; no update/rematerialization |
| Expanded existing dossier | Eight pages; full literal theorem/lemma/proof arguments for all new proved claims, resolved bibliography and source locators, author corrected to Eugene Joseph M. Ragasa as instructed; no undefined references/citations, missing glyphs or overfull/underfull boxes after shortening an overlong source footnote |
| Source schematics | Both affected actual source-defined Mermaid diagrams rendered with existing Chrome and visually inspected; strict label order is explicit in the application diagram; no generated artifacts retained in Git |
| Repository-wide reuse | No new full build required or run. The unchanged dependency/toolchain identity reuses `AUD-VAL-177`'s 9,679-job full build of its recorded 214-file tree, followed by `AUD-VAL-178` and this bounded descendant validation. It is not represented as a full build of the 217-file tree |

The profile is bounded to the actually loaded condensed-matter sources and the three owning local modules; it is not a whole-library census or hardware/compiler verification. The exact-model environment rejects SciLean, LeanBLAS, FloatLib and LeanCert imports. The mathematical adapter uses corresponding source positions and supplied exact coefficients; it does not implement an authentic parser, certify historical coefficient values, recover missing weights/imaginary outputs or validate a native reduction schedule. Actual source nonempty contracts remain additional runtime-object requirements even though the exact mathematics covers empty masks.

All seven observed owner files retain their pre-edit hashes; current source locators do not repair historical producer correlation. Both KSD display bibliography entries now name Eugene Joseph M. Ragasa, per the operator's correction, without changing canonical References entries or owner publications. Finite model truncation, source unweighted omitted-block norm, coefficient/weight representation, interpolation/solver, unrepresented infinite tails, units and mass conditioning remain distinct channels.

Private receipt root is `/private/tmp/projectkoios-curvature-tail.7lejI8/`: 881-file baseline, source identities/hashes, retained development diagnostics, seventeen declaration records, selected loaded profile, final build/audit and source/render/link/preservation checks. Final audit log SHA-256 is `1fe354d1b45f71ab21951bcecea5745bd67a14311c68221258daaec19c84fdce`. The 400-dossier discovery/manifest check is not a corpus build; only the affected existing scalar dossier is rebuilt.

Bounded author review: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. This is not independent expert, human or scientific acceptance. All unrelated mathematics, old companions, the stopped fixture, toolchain/dependencies and inspected owner files remain preserved. No owner tests, numerical/scientific calculator, native FFI, new capture, install, update, worktree, stage/commit/push, remote change, publication or release is performed.

<a id="aud-val-180"></a>

## `AUD-VAL-180` — Direct Mathlib reuse in established frame-coordinate proofs

Scope: [`AUD-SRC-060`](source-library-provenance.md#aud-src-060) and the [operator-reduction API map](../api-maps/operator-reduction.md). Existing `BG-ALIGNMENT-THM-001/006` directly invoke the matching native Mathlib matrix Hermiticity lemmas. No mathematical declaration, proposition, namespace, ID, definition, dependency or scientific assumption is added by this proof-reuse checkpoint. Later semantic `OperatorReduction` additions and further module documentation changes are separately validated under `AUD-VAL-181`; this record is not asserted to be a full build of that descendant.

The exact Lean source checkpoint has 217 owned files, tree SHA-256 `10ef73f6106a09730a69a2c56968c86dd5e0fbea88c6ad36f272727e541791a0`, on dirty branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`. Only the established frame-coordinate module changed among the old Lean files. Toolchain and dependency pins are unchanged: Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. `lean-toolchain` remains SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` remains `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`.

| Check | Evidence and boundary |
|---|---|
| Native API controls | 21 existing Mathlib declarations checked; Mathlib-only matrix representation of adjoint composition compiled; no ProjectKoios mathematical imports in that harness |
| Existing signatures and reports | Four exact controls cover old public signatures and direct native proofs, including absence of orthonormality and unnecessary finite-index premises; both named before/after reports remain exactly `propext`, `Classical.choice`, `Quot.sound` |
| Affected import cone | 16 owned reverse-import modules including Audit, computed from source imports; the cone is bounded, not guessed from namespace names |
| Strict changed leaf | `lake --no-cache --wfail build ProjectKoios.BandGauge.Alignment.FiniteFrame` passed, 5,023 jobs, no warnings |
| Strict Audit-root attempt | 2026-12-02 16:17:49Z–16:18:47Z: changed module and Audit elaborated, but `--wfail` returned failure for 23 pre-existing warnings replayed from six unchanged files; no new proof error. Failed log retained, not relabelled successful |
| Escalation repository-wide build | As required after that strict-target failure, `LEAN_NUM_THREADS=1 lake --no-cache build` passed, 9,727 jobs, 16:19:34Z–16:19:43Z; the same 23 known warnings remain. Their source files were not edited and no linter was disabled |
| Audit driver | Passed 16:22:21Z–16:23:16Z; 1,743 proved theorem/lemma rows / 1,762 unique named reports; existing admissions scan, vendor/checker/curvature controls and pin checks retained |
| Proof companions | Both affected existing dossiers are revised to literal statement/proof environments with complete calculations and bibliography-backed native-source credit; two pages each, with all four final pages inspected. Final builds have no unresolved citations, missing glyphs or overfull/underfull boxes; the no-shell-escape epstopdf warning is expected |
| Attribution and source limits | Mathematical identity is standard, implementation authorship is not discovery, and source-neutral does not mean novel. The native-code inspection is not a completed Saad transcript, Notes reading or canonical literature crosswalk |

Full-build log SHA-256: `3d854dec64ad32173dcf810a383a37119110f69e3924cd92af9115c970921d81`; audit log SHA-256: `ef50e4c0e7820afc383165ce9d2d8f2602407793e2f96b7a18d57f1dc1dab57e`. Private development receipts are retained under `/private/tmp/projectkoios-mathlib-reuse.Twhk7t/`, including the original baseline, import cone, exact old source, native controls, failed strict attempt, full build/audit and companion renderings. This is neither a frozen release/publication nor a fresh-machine reproducibility claim. Book acquisition and Ingestion work have their own owners and acceptance limits. No DFT work, working `Ragasa2026A` code, runtime calculator, source asset, canonical identity or publication is changed by this checkpoint.

<a id="aud-val-181"></a>

## `AUD-VAL-181` — Retained-state frame and coordinate representation

Scope: the actual `ProjectKoios/OperatorReduction/FiniteFrame.lean` and `FrameRepresentation.lean` modules, their [source/model binding `AUD-SRC-061`](source-owner-repositories.md#aud-src-061), exact controls and audit integration. The semantic frame is native isometric state synthesis with range exactly the independently selected subspace; its representation module is an actual non-Audit consumer, not an import-only facade. This implements the operator-selected domain root without migrating established APIs, adding a root initializer or introducing another state/Hilbert/operator framework. The old raw BandGauge `ComplexFrame` and all old ID/proposition attachments remain unchanged.

The checked owned Lean tree has 219 files and SHA-256 `97771f017dabcf83435c8786fe456a8eb967bd548c4ce80739747fb0774d5ee2`. Identity is dirty branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) / Lake `5.0.0-src+611c117`. `lean-toolchain` SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`, and `lake-manifest.json` `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` are unchanged. All dependencies retain their immutable pins; no update, install or rematerialization is used.

| Check | Evidence and limitation |
|---|---|
| Smallest current module build | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.OperatorReduction.FrameRepresentation` passed, 5,053 jobs, covering both new production modules; native finite-target carrier was separately built before the controls |
| Exact controls | `tests/lean/OperatorReduction.lean` passes: 15 examples, including real/complex models, actual Physlib finite-target states, rejection of raw-matrix substitution and wrong subspace binding, retained rank without ambient finite dimensionality, coordinate-dependent matrices for the same frame, old orthonormal-column/compression compatibility and empty inventory |
| Named axioms | All ten new supporting lemmas report exactly `propext`, `Classical.choice`, `Quot.sound`; no new mathematical axiom, admission, native-decision bypass, linter suppression or heartbeat change |
| Manifest and reports | Six construction rows / ten new proved lemma rows; coverage passes at 1,753 proved theorem/lemma rows / 1,772 unique named axiom reports. Existing propositions, IDs and presentation kinds are preserved |
| Current repository-wide build | Required after adding the new namespace/path surface: `LEAN_NUM_THREADS=1 lake --no-cache build` passed 2026-12-02 17:09:11Z–17:10:11Z, 9,731 jobs. The same 23 pre-existing warnings in six unchanged files remain; this is not a warning-free or strict Audit-root pass |
| Current audit driver | Passed 17:10:42Z–17:11:53Z, including newly integrated strict representation/native-carrier targets and frame controls, the existing admissions/coverage/pin/vendor/checked-dot/curvature controls and all named reports. Known strict Audit-root warning failure remains recorded separately in `AUD-VAL-180` |
| Proof companions and diagrams | One complete five-page frame/representation companion covers all ten supporting proofs, with literal definition/lemma/proof environments, model motivation, native-source credit and explicit limits. Both existing two-page Hermiticity companions have complete calculations and native bibliography. All nine final pages and all three source-defined Mermaid diagrams were rendered and visually inspected |
| TeX recovery | Initial new companion had long-code layout warnings; a first breakable-code repair failed because an unprotected URL macro occurred in a moving citation argument. The failed log is retained. A robust local code macro and breakable bibliography wording fix the actual defects; final no-shell-escape build passes with no missing glyphs, unresolved citations or overfull/underfull boxes. Only the expected epstopdf shell-escape warning remains |
| Compendium scope | Discovery/ordered-manifest agreement is 401 dossiers and the new dossier resolves to its actual representation module. An exploratory whole-corpus ownership check fails on the unchanged `checkedDot_error` short-name collision between the two numerical modules (`NUMERICS-DOT-CERT-LEM-004`), reproduced with the old 400-entry set and unchanged resolver/source bytes. That existing defect is not repaired here; no whole-compendium render or complete owning-module validation is claimed |
| Source and preservation boundary | Owner TeX is read-only, with exact primary/context hashes and dirty-state limits. Existing source results, deferred DFT work, checked-dot/Bloch/finite-tail mathematics, pins and source assets are preserved. New frame/model facts do not authenticate state selection, arrays, unbounded domains, runtime execution or scientific adequacy |

Full-build log SHA-256: `d2ef3409f4293c5d74a2a6e91971892f4dce90fafd7a2b5ee9f1b100bfcc705f`; audit log SHA-256: `2fa2e53df60016b7effbffb1f218030dd460b8233de7b625965a56b4239168f1`; ten-report log SHA-256: `aa876d716062f8551e5017b91786db9d4e0d381d025c82fcf857053557d498f8`. Private receipts are `/private/tmp/projectkoios-operator-frame.kOCkEG/`: 890-file baseline, source identity, smallest prototypes and diagnostics, controls, exact declaration/axiom inventories, full build/audit, final companion/schematic renders and scoped preservation/link review. The baseline includes unrelated dirty state; previously deleted tracked documentation remains absent and is not reintroduced or counted as new files merely because `git ls-files` still lists its paths. `AUD-VAL-180` closes the older direct-native-proof receipt separately rather than treating its prior build as this source tree's full build.

This is bounded AI-assisted author validation, not independent expert review, human acceptance, source-reading completeness, a frozen release or scientific/publication approval. The managed Saad reading chain remains incomplete and separate. Runtime scientific-certificate count remains zero. No source-owner mutation, scientific execution, native linking, DFT resumption, stage/commit/push, remote change, worktree, publication or release is performed.

<a id="aud-val-182"></a>

## `AUD-VAL-182` — Additive frame interoperability and general state matrix elements

Scope: the operator-authorized follow-through on the two-file critique, with the explicit preservation decision to retain useful finite mathematics. [`AUD-SRC-062`](source-library-provenance.md#aud-src-062) records native-source adaptation and the existing BandGauge consumer. The three affected mathematical modules are `OperatorReduction/FiniteFrame.lean`, `OperatorReduction/FrameRepresentation.lean` and `BandGauge/Alignment/FiniteFrame.lean`; Audit and exact controls are updated. All 32 pre-existing declarations across those three modules retain their signatures, bodies and stable IDs. No mathematical declaration is removed, no frame carrier is replaced, and no `v2` facade or attic is introduced.

Identity: dirty branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`. The checked owned Lean tree remains 219 files, now SHA-256 `265d11b27e0fe439bd973a580581d4e7825793f5ab9896724c95cb07762509ee`. `lean-toolchain` remains `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json` remains `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; Lake configuration and every dependency pin are unchanged. Populated `.lake` state is reused, without update, install or rematerialization.

| Check | Result and boundary |
|---|---|
| Native basis interoperability | existing native bases construct exact selected-space frames; recovered bases preserve each state; both round trips and embedding extensionality are proved; retained finite-dimensionality is exposed as local evidence without assuming finite ambient dimension |
| General and finite layers | `operatorMatrixElements` has no ambient basis/dimension/completeness hypothesis; total linear operator remains explicit. The existing finite adjoint definition and every old entry/Gram/compression proposition are preserved and connected by a new equality. No boundedness, continuity or partial-domain realization is inferred |
| Production consumption | existing BandGauge coordinate module imports the representation module and proves `BG-ALIGNMENT-LEM-020`; the source import graph gives one new local edge and an 18-module bounded reverse-import cone, including actual alignment, projection, gauge/Fourier consumers and Audit |
| Strict changed leaf | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.BandGauge.Alignment.FiniteFrame` passed, 5,057 jobs, compiling both new-interface modules and the existing consumer; no new warnings or proof errors |
| Current affected build | all 18 source-derived targets passed, 9,700 jobs, 2026-12-02 22:23:23Z–22:24:11Z. The same 23 pre-existing warnings in six byte-preserved older files remain; no linter is disabled |
| Current exact controls | 26 examples pass, including the old 15 unchanged examples, native/empty-rank round trips, basis-derived ambient dimension evidence, generic clients without ambient finite dimension/completeness, and proper complex rank-one reduction in a two-dimensional parent rather than only full-space coordinate changes |
| Named reports and audit | eight new supporting lemmas all report exactly `propext`, `Classical.choice`, `Quot.sound`. Audit passed 22:27:22Z–22:28:13Z, with 1,761 proved rows / 1,780 unique named reports and the existing admissions, pin, vendor, checked-dot and curvature controls retained |
| Human proof and diagrams | existing complete companion extended to six pages, covering the native conversions/state identities/round trips, usable retained dimension, general intrinsic entries, finite agreement and existing production binding. All six pages, three source-defined proof schematics and the updated bounded direct-import mirror diagram are rendered and visually inspected; no missing glyphs, unresolved citations or overfull/underfull boxes; expected no-shell-escape epstopdf warning only |
| Preservation and documentary scope | 897-file baseline; no new repository file or baseline deletion; unrelated dirty/deleted state, old proof companions, working `Ragasa2026A`, DFT/Garrigue, checked-dot/Bloch/finite-tail results, source assets and pins preserved. Generic frame prose now says labelled, not implicitly ordered. Workflow/upstream-intent commentary remains in existing task/audit documentation |

This is **affected-target validation**, not a fresh repository-wide build. The last repository-wide evidence is `AUD-VAL-181` for the prior 219-file Lean tree `97771f017dabcf83435c8786fe456a8eb967bd548c4ce80739747fb0774d5ee2`, with the identical toolchain/dependency identity. No namespace root or package configuration changes here; the source-derived import cone is bounded and passing, so that evidence is reused under the stated validation policy. This is not a release/publication freeze or a warning-clean strict Audit-root claim. The previously recorded whole-compendium ownership resolver collision is not repaired; standalone companion compilation, discovery/manifest agreement and scoped ownership are not a whole-compendium render.

Affected-build log SHA-256: `eece39d60597386d6ea289cc803c8c4ca1cd6ddb52efcd307cf606d1d2038cae`; audit log SHA-256: `9af1750efe961c9606d862441ba32c6c7c15711bd3fb0778c772fc503b3124d3`; eight-report log SHA-256: `f9da888791afd59e2ac1c19d6dfb7a59e8ecca5923cb998e613b0e1a334abde1`. Private development receipts are `/private/tmp/projectkoios-frame-interop.ZM9bHC/`, including baseline bytes for preservation, native API prototypes/retained diagnostics, hashes, affected graph/build, exact controls, reports, companion/diagram renders and bounded rereview.

The full source-reading chain, subspace selection, unbounded-operator domain binding, actual arrays/runtime execution and scientific adequacy remain separate obligations; runtime scientific-certificate count stays zero. This is bounded AI-assisted author validation, not independent mathematical, human or scientific acceptance. No source-owner mutation, DFT resumption, native/scientific execution, stage/commit/push, remote, worktree, publication or release is performed.

<a id="aud-val-183"></a>

## `AUD-VAL-183` — Science-oriented retained-state definition dossier

This is a documentation-only update to the existing frame/representation dossier, its local display bibliography, proof-directory description and the two relevant provenance/validation records. The physical opening now defines the selected quantum-state sector and its normalized orthogonal state vectors, explains amplitudes and the reconstruction map, and derives their normalization relation directly from the definition. Generic scalar/index/runtime-order bookkeeping is retained in a technical appendix. The title emphasizes the retained quantum states and frame definition, not an implementation tutorial. All ten existing literal textbook proof bodies remain intact; the added normalization calculation is expository and does not create a new named Lean theorem or alter any proposition.

Source interpretation is [the science-exposition addendum to `AUD-SRC-062`](source-library-provenance.md#aud-src-062): exact working-monograph path, revision, bounded reading and SHA-256 are recorded there. The added quantum-state bibliography record is local display metadata only. A physical state convention is not a newly derived quantum postulate, a completed external-literature reading package or scientific acceptance. Subspace selection, dynamical closure, discarded-state relevance and actual numerical data remain separate.

Preservation validation uses a fresh 897-file baseline: five scoped documentation/bibliography changes, 892 unchanged files, no new files, baseline deletions or mode changes. All 219 owned Lean files, tests, declaration manifest, audit driver, namespace roots, `lean-toolchain`, Lake configuration and `lake-manifest.json` remain byte-identical. The owned Lean tree stays `265d11b27e0fe439bd973a580581d4e7825793f5ab9896724c95cb07762509ee`; original proved declarations and axiom reports retain `AUD-VAL-182` status. Lean compilation is not repeated for this explanatory change; no new build or checker claim is made.

The updated dossier compiles with `latexmk -pdf -no-shell-escape` and Biber into a private seven-page PDF. All seven final pages are rendered and visually inspected; no overfull/underfull boxes, missing glyphs or unresolved references/citations are reported. Only the expected epstopdf shell-escape warning remains. Existing dossier discovery/ordered-manifest agreement and the dossier's scoped owning-module identity are unchanged; no whole-compendium render or repaired global owner resolver is claimed. The updated PDF is reopened for the operator.

Private evidence is `/private/tmp/projectkoios-frame-science.StFycj/`: the file baseline, original TeX, exact read-only science-source observation, typesetting log/PDF/page hashes, preservation/link checks and bounded author rereview. This is author/editorial validation, not independent expert, human, source-canonical, scientific or publication acceptance. No owner mutation, source asset copying, dependency update, native/scientific execution, DFT resumption, stage/commit/push, remote, worktree, publication or release is performed.

An operator-requested editorial follow-up swaps the opening sections: physical states/amplitudes/normalization now precede the explicit retained-state frame definition. The introduction supplies the parent space, retained sector and orthonormal state family before using their symbols; the physical-source citation moves with that introduction. All literal lemma/proof bodies, remaining sections and formal source/status are preserved. The rebuilt seven-page PDF has no layout, glyph or unresolved-reference errors; the four changed page images are inspected and the remaining three are pixel-identical to the previously inspected version. Follow-up preservation/typesetting receipts are `/private/tmp/projectkoios-frame-order.AMXYg5/`; this remains documentation-only and does not replay Lean compilation.

<a id="aud-val-184"></a>

## `AUD-VAL-184` — Whole-pending-tree main-integration preflight

The operator authorized committing all pending work and moving subsequent work to `main`. This preflight starts from dirty branch `review/conjugate-linear-coordinate-algebra`, HEAD `ac275efec23aa90905c0b67c02ab4361dc8f3bc5`, with fetched `origin/main` at `5dd2dca`. The remote contributes two merge commits but no source delta from the common ancestor `c210b1d81511b318f23b7438e33d2a78871f0a1c`; integration preserves both histories without rebasing or force-pushing. Earlier temporary validation directories are no longer present, so the following executions are fresh evidence, not recovery of their historical logs.

Identity: Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`; all 219 owned Lean files retain SHA-256 `265d11b27e0fe439bd973a580581d4e7825793f5ab9896724c95cb07762509ee`. Configuration hashes remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` for `lean-toolchain`, `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` for `lakefile.toml`, and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` for `lake-manifest.json`. No dependency source, pin, toolchain, Lean declaration, proposition or proof changes during preflight.

| Check | Fresh evidence and limitation |
| --- | --- |
| Repository-wide compilation | `LEAN_NUM_THREADS=1 lake --no-cache build` passed 2026-12-06 17:32:31Z–17:34:00Z, 9,731 jobs, with the same 23 known warnings in six previously recorded files; not a warning-clean strict build |
| Audit and exact controls | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passed 17:34:32Z–17:35:14Z, including all four Lean control files, source-only FFI targets, vendor inventory, admissions scan and named reports; reported axioms remain within `propext`, `Classical.choice`, `Quot.sound` |
| Pin and declaration coverage | Pin inspection passed for all 12 resolved immutable revisions; coverage passed for 1,761 proved lemma/theorem rows and 1,780 unique named axiom reports |
| Python controls | Six new ownership tests and ten vendor-integrity tests passed; the reading-consumer suite ran 17 cases with five passing and twelve explicitly skipped because existing source-reading fixtures were not supplied. Existing Ingestion/References environments were used read-only, without installs, extraction or synthetic source fixtures |
| Dossier metadata | All 401 standalone dossiers agree with the ordered manifest and resolve to 101 unique, contiguous owning-module groups after the bounded resolver fix; no whole-compendium PDF render or new visual acceptance is claimed |
| Source hygiene | No private source-reading directory, generated PDF/build artifact or high-confidence credential marker enters the candidate. First-party whitespace checks remain separate from the verbatim upstream SciLean license, whose existing final blank line is preserved rather than changing licensed-source hashes |

The first fresh full-build attempt failed because the ignored FloatLib and LeanCert `.lake` links pointed into deleted temporary build-output directories. Only those missing output directories were recreated at their existing link targets; the links, dependency checkouts, pins and remaining populated `.lake` state were preserved. The successful retry above rebuilds the required dependency outputs locally, without a dependency update, source rematerialization or network cache download. The failed run and cache-action record remain alongside the successful run; a missing old cache is not evidence that the earlier validation did not occur.

The previously recorded compendium ambiguity is repaired in the [existing builder](../architecture/python/projectkoios/formal/documents/proofs/implementation.md): explicit `Project Koios declaration ID:` markers disambiguate equal short names before incidental dossier citations are considered. The actual shared short name in this tree is `check_sound`, from `Certificate.check_sound` and `Request.check_sound`; earlier receipt prose called the collision `checkedDot_error`. No Lean API is renamed. Six isolated regression controls cover explicit ownership, duplicate and unmatched markers, legacy fallback, unique declarations and absent manifest IDs. Ownership remains source-metadata resolution, not a full Lean namespace parser or a proof of dossier fidelity.

Fresh private receipts are `/private/tmp/projectkoios-main-integration.ZhtUdg/`, including the 902-file starting baseline, failed and successful builds, cache repair, audit, pin/coverage and Python logs, source preservation and dossier ownership checks. Successful full-build log SHA-256 is `cf087ea99a6df63b63fa20d1447ec02e84982dbec941da78bea0f52c3850c001`; fresh audit log SHA-256 is `9af1750efe961c9606d862441ba32c6c7c15711bd3fb0778c772fc503b3124d3`. The audit output is byte-identical to the earlier recorded audit output; the new execution timestamps identify this replay separately.

Bounded author preflight outcome is `NO_BLOCKING_FINDINGS` for the requested source integration, not independent, human or scientific acceptance. The 23 existing warnings are `SAFE_TO_DEFER` for ordinary integration, not hidden or suppressed. Runtime scientific-certificate count remains zero; benchmark execution, accepted external-source reading, scientific adequacy, release and publication remain separate and are not authorized by the commit/push request.

<a id="aud-val-185"></a>

## `AUD-VAL-185` — Higham 1986 spectral-set clause and source-mirror audit closure

The operator requested continued Higham work. The existing writer froze and handed over the dirty Higham 1986 polar/Procrustes tranche on `main`, base commit `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. The continuation selects only Lemma 2.1(ii), not Higham's 2002 numerics book or another benchmark. The starting baseline has 914 visible source files and 222 owned Lean files, digest `739c59adf969932ec3d51b74bead5d5da625473df499045dad5e71f1baaf7a14`; unrelated and completed work remains in place, and `docs/definition-and-lemma-inventory.md` is unchanged.

Source: [`AUD-SRC-020`](source-literature.md#aud-src-020), Higham 1986, DOI `10.1137/0907079`, printed p. 1161 / physical PDF p. 3. The existing Notes-held PDF has 1,563,000 bytes, 16 physical pages and SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`. Its selected page was text-read and visually inspected. Higham explicitly defines the expressions in Lemma 2.1(ii) as sets and calls clauses (i)–(iii) immediate; the new proof expands that claim through native Gram spectra and continuous-functional-calculus spectral mapping. This is bounded source inspection, not accepted transcript production, full-paper reading completion or canonical References promotion. No Notes or source-publication bytes are changed or copied into Formal.

`MATH-MATRIX-POLAR-LEM-006`, `ProjectKoios.Matrix.RectangularPolarDecomposition.positiveFactor_spectral_sets`, proves the square-complex-matrix set equality $\lambda(H)=\sigma(H)=\sigma(A)$ from an exact supplied polar decomposition. Native `LinearMap.singularValues` is used on the Euclidean matrix realization, restricted to `Fin (Fintype.card n)`. Genuine zero modes remain, while infinite trailing padding is excluded. The result neither equates the eigenvalues of $A$ and $H$ nor claims ordering, multiplicity, condition-number, numerical-SVD or runtime correspondence. Seven exact Lean controls cover generic composition, zero and empty matrices, and the false extra zero introduced by using the entire native sequence for an invertible identity.

The source retains all seven earlier public declarations, their exact mathematical bodies and outer variable context. Preservation was checked against the original frozen source prefix in `/tmp/PolarDecompositionChecks.lean`, whose SHA-256 matches the starting baseline. The change adds one public supporting lemma and two private native-API bridges, not a new matrix, state, Hamiltonian or singular-value carrier. The complete existing polar companion now includes literal proofs of the canonical-factor and spectral-set clauses; existing mathematical proof bodies remain in place.

The handoff also exposed incomplete integration of its source-mirrored manifests: the old audit reader saw only 1,745 legacy proved rows, and the two new generic dossiers were absent from the ordered compendium manifest. A small shared reader now follows only the module ledgers explicitly linked by the root manifest, validates their exact source-mirror layout and headers, and rejects missing, repeated, malformed or escaping links. Audit coverage and compendium declaration lookup both use this reader; the latter also rejects duplicate IDs across ledgers. Unlinked documents do not silently become authorities. The two dossiers are added to the existing ordered manifest, without creating a second inventory or workflow registry.

Identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and unchanged immutable dependency pins. The current 222-file owned Lean digest is `823c915fa853b09cbe0ea7e0fa5bc093ae0277584300efc9f52d5a15b66f8778`; `lean-toolchain`, `lakefile.toml` and `lake-manifest.json` retain `AUD-VAL-184` hashes. New native imports are checked against the selected revision; dependency checkouts, package configuration, namespace roots and installed environments are not changed.

| Check | Evidence and result |
| --- | --- |
| Strict changed leaf | `lake --no-cache --wfail build ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition` passed, 5,651 jobs |
| Source-derived affected cone | Six modules, including the BandGauge consumers and `ProjectKoios.Audit`, passed 2026-12-07 03:44:52Z–03:45:27Z, 9,708 jobs; the same 23 known warnings in six previously recorded files remain |
| Current audit driver | Passed 03:50:35Z–03:51:29Z, including the seven new exact controls, all earlier control files, source-only vendor targets, admissions scan and named reports |
| Named axiom report | New lemma reports exactly `propext`, `Classical.choice`, `Quot.sound`; audited axiom sets stay within those standard axioms |
| Declaration lint and imports | All 15 declaration linters passed: zero errors in 18 declarations and 20 automatically generated declarations; imports minimal |
| Text-based style | Public pinned `lintModules` and module-name APIs passed on the selected files with all relevant options enabled, no exceptions and no automatic fixes. The workspace `lake exe lint-style` attempt remains separately blocked by missing `.lake/packages/floatlib/tests.lean`; no dependency file is fabricated or check disabled to hide that failure |
| Pin and manifest coverage | All 12 resolved revisions are immutable; combined root-and-mirror coverage passes for 1,780 proved lemma/theorem rows and 1,800 unique named axiom reports |
| Python controls | 46 cases ran: 34 passed and 12 existing-source-reading cases explicitly skipped; includes 13 new ledger-reader/coverage controls and the six existing owner-resolution regression controls; no installs, extraction or source-reading fixture restart |
| Dossier metadata and visuals | All 403 standalone dossiers agree with the ordered manifest and resolve to 103 unique contiguous owning-module groups; the changed polar companion renders to 11 inspected pages, with two Mermaid schematics rendered and inspected; no layout, glyph or unresolved-reference findings, only expected epstopdf no-shell-escape warning; no whole-compendium PDF render claimed |

This is **affected-target validation**, not a new repository-wide build or release/publication freeze. The last repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file owned Lean tree and the identical toolchain/dependency identity. The handed-over generic mathematics is checked through the affected dependency cone and audit; neither that earlier full build nor this target set is misrepresented as a full build of the current 222-file tree.

Private receipts are `/private/tmp/projectkoios-higham-next.oYeHmP/`: starting baseline, bounded source-page evidence, native declaration/source hashes, retained failed prototypes, exact preservation comparison, source-derived graph and commands, builds/audit/linters, Python and pin/coverage logs, metadata checks and dossier/schematic renders. Affected-build log SHA-256: `be681cc7a0b15a6985f27473770d16efa6757775345cff65f2cc35ae64d32714`; audit log SHA-256: `07760647fba8becf29bcc6defc47a4f8fc40497e6ddc23f69db6ce9e8983fd5c`; new named-report log SHA-256: `7fdff3cdb79df82c74dbe6b937564e972a7d7184c1965fe143158fa6bef20fcc`. The first private prototype's broad congruence search reached the default heartbeat limit; an explicit native eigenvalue/characteristic-polynomial bridge resolved it without changing heartbeat limits, assumptions or checks. The separate style-wrapper failure remains retained alongside the successful bounded public-API check.

Bounded author rereview outcome is `NO_BLOCKING_FINDINGS` for this lemma and metadata closure, not independent, human or scientific acceptance. The 23 old warnings and the workspace-style entrypoint limitation remain disclosed; native source-level style checks pass. Lemma 2.1(iii)–(iv), equation (2.5), numerical algorithms, scientific adequacy and runtime evidence remain outside this continuation. Runtime scientific-certificate count stays zero. No stage, commit, push, remote change, dependency update, new worktree, source-owner mutation, release or publication is performed.

<a id="aud-val-186"></a>

## `AUD-VAL-186` — Higham 1986 finite condition-number identity

The operator requested the next bounded Higham continuation. This selects the finite, nonsingular, positive-dimensional case of Lemma 2.1(iii), using the preceding source definition $\kappa_2(A)=\sigma_1(A)/\sigma_n(A)$ on printed p. 1161 / physical PDF p. 3. The existing source bytes retain [`AUD-SRC-020`](source-literature.md#aud-src-020) SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`; the earlier bounded page inspection is reused without claiming new accepted transcript, canonical identity, full-paper reading or publication authority.

`MATH-MATRIX-POLAR-LEM-007`, `ProjectKoios.Matrix.RectangularPolarDecomposition.positiveFactor_conditionNumber_eq`, assumes nonempty square-matrix indices and injective `A.mulVec`. It proves that the smallest native matrix singular values of both $A$ and $H$ are strictly positive and that their largest/smallest ratios agree. Native ordering and the already proved finite set equality identify the two extrema; native injectivity/positive-singular-value equivalence supplies denominator validity. The result uses Higham's displayed ratio directly, without another condition-number carrier, an inverse/operator-norm characterization, a conditioning bound, or a convention for singular or empty matrices. In particular a Lean equality between totalized zero-denominator quotients is not presented as a finite condition-number claim.

The 919-file starting baseline is a dirty descendant on `main`, HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`, with the 222-file Lean digest `823c915fa853b09cbe0ea7e0fa5bc093ae0277584300efc9f52d5a15b66f8778` from `AUD-VAL-185`. All eight earlier public polar declarations, their full mathematical bodies and outer variable context are preserved exactly. All 19 earlier literal dossier statement/proof blocks and the original seven Lean controls remain intact. The continuation adds one public supporting lemma, one private ordered-endpoint helper and seven further controls; no new source module, definition or initializer is introduced, and `docs/definition-and-lemma-inventory.md` is unchanged.

The current 222-file owned Lean digest is `1c1211a043dabbe7095a9803845168cc4cabceaf9503bac49055fc984649e713`. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and all dependency/configuration hashes retain `AUD-VAL-184`/`185` identity. Populated `.lake` state is reused without update, install or source changes in dependency checkouts.

| Check | Evidence and limitation |
| --- | --- |
| Strict changed leaf | Passed with `lake --no-cache --wfail build ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition`, 5,651 jobs |
| Affected compilation | The unchanged six-module source-derived reverse cone, including BandGauge consumers and `ProjectKoios.Audit`, passed 2026-12-07 04:34:55Z–04:35:25Z, 9,708 jobs; the same 23 known warnings in six previously recorded files remain |
| Current audit | `scripts/audit.sh` passed 04:36:56Z–04:37:40Z, including all fourteen Higham controls, earlier control suites, admissions scan, source-only vendor targets and named reports |
| New named report | Exactly `propext`, `Classical.choice`, `Quot.sound`; audited axiom sets remain within these standard axioms |
| Declaration/import/style checks | All 15 declaration linters passed: zero errors in 20 declarations plus 20 generated declarations; imports minimal. The same bounded public text-style APIs passed with every relevant option enabled and no exceptions or fixes; the unchanged workspace-style entrypoint limitation from `AUD-VAL-185` is not claimed repaired |
| Pins and declaration coverage | All 12 resolved revisions remain immutable; coverage passes for 1,781 proved lemma/theorem rows and 1,801 unique named axiom reports across the root and its linked source mirrors |
| Exact controls | Fourteen controls pass, retaining the original seven. New controls cover the finite identity case, zero-matrix raw division versus its failed positivity/injectivity guards, exclusion of empty indices, and a non-positive input with positive polar factor |
| Metadata and dossier | The existing 403 dossiers still resolve to 103 contiguous owners. The expanded polar companion renders to twelve inspected pages, with the new condition-number proof on pages 5–6 and the updated source Mermaid schematic rendered and inspected; no box, glyph or unresolved-reference findings, only expected epstopdf shell-escape-disabled warning |

This is **affected-target validation**, not a new bare repository-wide build or a release/publication freeze. The last repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file owned Lean tree and unchanged toolchain/dependency identity. The byte-identical Python implementation and unit-test surface retain `AUD-VAL-185` evidence; this continuation does not claim another Python-suite execution.

Private receipts are `/private/tmp/projectkoios-higham-condition.FqlHPk/`: exact baseline and before-bytes, first compiling prototype, native search/identity observations, source-derived targets, source-preservation comparison, builds/audit/linters, current metadata checks, complete dossier/page hashes and source schematic. Affected-build log SHA-256 is `9ad049930f4fa39f0ec9e95a0f4dd3ab00b19e2224ae82e1c7b3e9e5df15aee3`; audit log SHA-256 is `cad32797487459f5492cdcc5c2bc40e21337a1781c830f1ff6aa7b28f11e6c67`; new named-report log SHA-256 is `87348d5a2561f169bbd167f37d2c2ff804a188fb39b67e3fcf67e65deb0d59f0`.

Bounded author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The 23 earlier warnings and whole-workspace style-entrypoint limitation are `SAFE_TO_DEFER` for this affected scope and remain disclosed, not suppressed. This is local formal and editorial checking, not independent expert, human, source-canonical or scientific acceptance. The singular/empty condition-number regimes, Lemma 2.1(iv), equation (2.5), numerical algorithms, scientific adequacy and runtime evidence remain open; runtime scientific-certificate count remains zero. No stage, commit, push, remote mutation, new worktree, dependency update, owner-source mutation, release or publication is performed.

<a id="aud-val-187"></a>

## `AUD-VAL-187` — Higham square normality and commuting polar factors

The operator selected the next Higham clause, Lemma 2.1(iv), printed p. 1161 / physical PDF p. 3. A fresh read-only hash check, bounded extraction and visual page inspection retain [`AUD-SRC-020`](source-literature.md#aud-src-020) PDF SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`. Higham states $A^\dagger A=AA^\dagger$ iff $UH=HU$ and refers its proof to [13], p. 276. That referenced proof remains uninspected; the formal argument is locally derived, not attributed as a transcription. The local Notes copy's directory is not currently identifiable as a Git working tree: branch, commit and dirty state are unavailable, not clean. This limit does not replace the available immutable PDF identity or promote canonical/source-acceptance status.

`MATH-MATRIX-POLAR-LEM-008`, `ProjectKoios.Matrix.RectangularPolarDecomposition.isStarNormal_iff_commute`, proves the equivalence for every supplied finite square complex polar witness, using native `IsStarNormal` and `Commute`. There is no injectivity, nonempty-index or positive-definiteness hypothesis. Square column orthonormality gives native unitarity. The conjugate $K=UHU^\dagger$ is nonnegative, and the two Gram products are $H^2$ and $K^2$; native nonnegative-square-root uniqueness converts normality to $H=K$, hence to commutation. No step cancels the possibly singular positive factor.

The 921-file starting baseline is dirty `main`, HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. All nine earlier public polar declarations, their exact bodies, imports and outer variable context are preserved. All 21 earlier literal dossier statement/proof blocks and all fourteen earlier controls are preserved. The bounded addition is one supporting lemma and eight controls; the existing companion gains one complete lemma/proof pair. No source module, carrier, initializer, condition-number convention or generalization from the proposal catalog is added. The protected definition-and-lemma inventory, proposal pages and Python implementation/test surface remain byte-identical.

The current 222-file owned Lean digest is `20494ddffaa4c98ffe82f0da4e9d18db64f02778dd9b78b4327fb86dc9db0416`. Identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the unchanged configuration hashes recorded by `AUD-VAL-184`/`186`. Populated dependency state is reused without update or installation.

| Check | Evidence and limitation |
| --- | --- |
| Strict changed leaf | `lake --no-cache --wfail build ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition` passed, 5,651 jobs |
| Source-derived affected cone | Six modules, including the BandGauge consumers and `ProjectKoios.Audit`, passed 2026-12-07 05:22:52Z–05:23:28Z, 9,708 jobs; the same 23 known warnings in the six previously recorded files remain |
| Current audit | `scripts/audit.sh` passed 05:25:22Z–05:26:03Z, including all 22 Higham controls, earlier suites, admissions scan, source-only vendor targets and named reports |
| New named axiom report | Exactly `propext`, `Classical.choice`, `Quot.sound`; the audited axiom sets remain within these standard axioms |
| Declaration/import/style checks | All 15 declaration linters passed: zero errors in 21 declarations plus 20 generated declarations; imports minimal. The bounded public native text-style APIs passed with all required checks enabled, no exceptions and no fixes; the historical whole-workspace style-entrypoint limitation remains unrepaired and is not reported as passing |
| Pins and declaration coverage | All 12 resolved dependency revisions remain immutable; coverage passes for 1,782 proved lemma/theorem rows and 1,802 unique named axiom reports |
| Exact controls | Both directions, arbitrary unitary completion of the zero matrix, empty indices, normal-but-not-Hermitian phase $i$, a nonzero singular normal matrix with nonidentity completion, and a noncommuting/nonnormal nilpotent polar example; no runtime experiment |
| Metadata and complete companion | All 403 dossiers resolve to 103 contiguous owners; public polar source/manifest parity is 10/10. The expanded companion renders to thirteen inspected pages, with the new complete proof on pages 6–7; the updated source Mermaid schematic is rendered and inspected, with no layout, glyph or unresolved-reference findings |

This is **affected-target validation**, not a new bare repository-wide build or a release/publication freeze. The last repository-wide evidence remains `AUD-VAL-184` on its earlier 219-file owned Lean tree with unchanged toolchain/dependency identity. The unchanged Python surface reuses `AUD-VAL-185` unit-test evidence; no fresh Python-suite run is claimed. The final source-preservation and generated-state checks distinguish the eleven scoped edits from the other 910 unchanged baseline files, with no additions, deletions or mode changes.

Private receipts are `/private/tmp/projectkoios-higham-normal.0OT0gZ/`: baseline/before-bytes, selected page and source-identity attempts, statement and native source hashes, compiling prototype, source-derived target graph, builds/audit/linters, preservation comparison and complete PDF/page/schematic renders. Affected-build log SHA-256: `401450f9a5d0fb46782fd6928d16cecab4c8d3de29f311e9434732971e98cba5`; audit log SHA-256: `5fd1d30c79990484aafdd87b187789619744e206ed6c70b5ae38a6fe75181638`; new named-report log SHA-256: `d8a3eb23b6d2cd691784efb432d635ba7d0411ac2ece72d88c7c5f4f17afd505`. Retained development diagnostics distinguish a corrected API/let-normalization prototype, a rejected Lake-only `--wfail` flag on the Lean CLI, and a corrected historical-versus-current dossier-block counter from the successful final checks. No heartbeat budget, proof assumption or enabled check is relaxed.

Bounded author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The earlier 23 warnings and workspace-style wrapper limitation are `SAFE_TO_DEFER` for this affected scope, with a warning-clean/full-workspace gate as the revisit condition. This is local formal/editorial checking, not independent expert, human source, scientific or publication acceptance. Singular/empty condition-number conventions, the proposed conditioning extensions, equation (2.5), numerical algorithms and runtime scientific evidence remain separate; runtime scientific-certificate count remains zero. No stage, commit, push, remote mutation, new worktree, dependency update, owner-source mutation, release or publication is performed by this continuation.

<a id="aud-val-188"></a>

## `AUD-VAL-188` — Higham equation (2.5), exact endpoint singular-value sums

The operator directed the implementation owner to continue the authored Higham 1986 note/source in order, one uncovered claim at a time, without switching to sewn/distributed closure or committing/pushing. This selects Theorem 2.2 equation (2.5), printed p. 1162 / physical PDF p. 4. Fresh bounded text extraction and visual inspection use the same [`AUD-SRC-020`](source-literature.md#aud-src-020) PDF SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`. The local Notes directory remains unavailable as a Git working-tree identity; the immutable selected-file identity is available, with no fresh branch/commit/cleanliness or accepted-reading inference.

`MATH-MATRIX-PROCRUSTES-LEM-009`, `ProjectKoios.Matrix.rightUnitary_frobeniusPower_polar_values`, proves both exact squared endpoint formulas from a supplied unitary/positive-semidefinite cross factorization. It retains the established `candidate * U - reference` convention, the negative of the source's subtractive residual, with identical squared Frobenius power. All sums use the first column-dimension positions of native singular values, preserving multiplicities and kernel zeros. There is no nonsingularity or nonempty-index hypothesis. The earlier spectral-set equality is not used to infer these sums.

Three supporting lemmas, `MATH-MATRIX-SINGULAR-LEM-001`–`003`, live in the new Mathlib-shaped `Analysis/Matrix/SingularValues.lean` staging module. They identify the native singular values with square roots of Gram eigenvalues and prove the real Gram and Gram-root trace sums. The first extracts/generalizes the old private square bridge for actual rectangular fitting inputs; the polar module reuses the public result rather than retaining a duplicate proof or compatibility facade. The Procrustes formula then reuses the canonical positive-factor identity and established polarization/unitary-invariance lemmas. No singular-value, norm, condition-number or state carrier is added.

The starting baseline is 921 files on dirty `main`, HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. All twenty earlier public polar/Procrustes declarations, exact mathematical bodies and outer variable contexts remain byte-preserved, as do all 29 earlier literal dossier statement/proof blocks and all 22 earlier Higham controls. Public/private imports are refined with native minimal-import checks; the private square helper is replaced by the shared rectangular bridge. Ten added controls give 32 total. The protected definition-and-lemma inventory, proposed-proof catalog, task priority queue and Python implementation/test sources are unchanged. The final surface has seventeen scoped edits and four additions, with the other 904 baseline files unchanged and no deletion or mode change.

Current identity is 223 owned Lean files, digest `d062252832badea5a93f3abfd3b3467de6891d962f9fae4e7f8727f58d9eb91f`, Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and unchanged `lean-toolchain`, Lake configuration and dependency-manifest hashes. Populated dependency state is reused without update, installation or dependency-source mutation.

| Check | Evidence and limitation |
| --- | --- |
| Strict changed mathematics | The Procrustes leaf and its new/changed mathematical dependencies pass `lake --no-cache --wfail build`, 5,655 jobs; the current audit driver also strictly builds both polar and Procrustes targets |
| Final affected cone | Eight source-derived modules, including the three mathematical modules, BandGauge consumers and `ProjectKoios.Audit`, passed 2026-12-07 06:53:28Z–06:53:58Z, 9,710 jobs; the same 23 known warnings in the six earlier recorded files remain |
| Final audit | `scripts/audit.sh` passed 06:53:58Z–06:54:58Z, including all 32 Higham controls, prior control suites, admissions scan, source-only vendor targets and named reports |
| New named reports | All four added lemmas report exactly `propext`, `Classical.choice`, `Quot.sound`; all 1,806 unique named reports remain standard-only or axiom-free |
| Declaration/import/style checks | All 15 declaration linters pass on each of the three mathematical modules: 34 declarations plus 22 generated declarations, zero errors; all imports minimal. Bounded native text-style checks pass on all changed mathematics and controls with all required options enabled, no exceptions or fixes; the prior whole-workspace wrapper limitation remains unrepaired |
| Pins, coverage and bounded Python controls | All 12 dependency revisions remain immutable; coverage passes for 1,786 proved lemma/theorem rows and 1,806 unique named reports. Thirteen manifest-reader and six dossier-ownership tests pass; no fresh run of the unchanged fixture-dependent reading suite is claimed |
| Exact boundary controls | Both signs, repeated singular values, genuinely tall and wide maps, empty row/column indices, singular cross overlap between nonzero one-column frames, and a nonreal/nonidentity polar unitary; no numerical SVD, tolerance or runtime experiment |
| Companions and metadata | All 403 dossiers resolve to 103 contiguous owners. The expanded Procrustes companion has nine inspected pages, with new mathematics on pages 4–6; the polar companion remains thirteen inspected pages with all mathematical blocks preserved and dependency metadata updated. All three source Mermaid schematics are rendered and inspected; final TeX logs have no box, glyph, citation or unresolved-reference findings |

This is **affected-target validation**, not a new repository-wide build or a release/publication freeze. The latest repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file Lean tree with unchanged toolchain/dependency identity. Adding a bounded semantic helper module does not turn the eight-module reverse cone into a full build. No initializer, Lake configuration or namespace root is changed.

Private receipts are `/private/tmp/projectkoios-higham-values.7E0ZH5/`: exact baseline/before-bytes, source page 4, compiling prototypes, source/statement identity, source-derived graph, strict/affected builds, audit/linters/controls, literal preservation checks and final complete dossier/schematic renders. Final affected-build log SHA-256: `27f455f18ed22d956187c44e0e741dd94b91882f63d16b26033bc07a9a45053b`; final audit log SHA-256: `3c5ea32c9e24de46f8749d8a900585ccc2907d6136a9e4ea2839b18e68f92aa1`; new named-report log SHA-256: `3f678a6d8fff0da01af174b0dbf7ee0a0adb6d105dde714abf99f75cd0528e35`. Retained development diagnostics include native matrix-star/coercion and scope adjustments, import-linter refinements, and numeric-control elaboration/default-heartbeat failures resolved by explicit finite-prefix types and trace calculations. No heartbeat limit, proof assumption, warning rule or enabled check is relaxed. A final conceptual schematic fix is followed by a fresh affected build/audit for the exact final Lean digest. The temporary MLA bibliography-driver/underfull findings are resolved with supported author-year presentation and ragged technical-table columns; final logs are clean, not inferred from an earlier render.

Bounded author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. Existing warnings and the workspace-style wrapper limitation are `SAFE_TO_DEFER` for this scope and remain the revisit conditions for any warning-clean/full-workspace gate. This is not independent expert, human source, scientific or publication acceptance. Corollary 2.3 is the next uncovered source specialization; sewn/distributed closure, the proposed conditioning extensions and numerical/scientific evidence remain parked or separately gated. Runtime scientific-certificate count remains zero. No stage, commit, push, remote mutation, new worktree, dependency update, owner-source mutation, release or publication is performed.

<a id="aud-val-189"></a>

## `AUD-VAL-189` — Higham Corollary 2.3, nearest/farthest Frobenius unitary

The operator's continuation selects the next principal square-matrix source statement, Higham 1986 Corollary 2.3, printed p. 1162 / physical PDF p. 4. The source PDF SHA-256 is freshly checked as `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`; the original bounded page rendering/text from `AUD-VAL-188` is reused and the corollary is visually inspected. This is not fresh extraction, whole-paper reading, accepted transcription or human source acceptance. The selected Notes owner Git identity remains unavailable; no branch, commit or cleanliness is inferred. The Fan–Hoffman note still explicitly records primary acquisition pending and no original-theorem verification.

`MATH-MATRIX-PROCRUSTES-THM-002`, `ProjectKoios.Matrix.frobenius_polar_unitary_extrema`, proves the complete unsquared Frobenius chain for a supplied square-complex polar factorization and an arbitrary unitary competitor. The polar unitary is nearest and its negative farthest, with exact endpoint distances equal to the square roots of the native finite sums of $(\sigma_i-1)^2$ and $(\sigma_i+1)^2$. Singular and empty indices are included, without uniqueness, a tall-isometry statement or another norm convention. A short private helper specializes the checked equation (2.5) to the identity candidate, using the native Gram trace to sum the identity's squared singular values; the principal theorem reuses both checked equation (2.4) bounds and takes nonnegative real square roots. No additional singular-value theorem, norm carrier, source module, external dependency or numerical SVD is introduced.

The baseline is 925 source files on dirty shared `main`, HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. All 24 prior public declarations in the three mathematical modules retain their exact bodies and outer variable contexts. All 37 earlier literal mathematical/proof dossier blocks and all 32 earlier controls are preserved. The complete Procrustes companion adds a theorem/proof pair and now has ten inspected pages; the new Corollary 2.3 mathematics is on pages 6–7. The source Mermaid schematic is rendered and inspected. Final TeX logs have no box, glyph, citation or unresolved-reference findings. The polar companion and singular-value/polar Lean modules are byte-unchanged. Eleven scoped files are edited, with 914 baseline files unchanged, no addition, deletion or mode change; the protected definition-and-lemma inventory, proposed-proof catalog, priority queue, package configuration, dependency manifest and Python sources are preserved.

Current identity is 223 owned Lean files, digest `9edd04d97b6ad57c106a00870d881f08c37b2c54d6d9009784c8a5630e51f67d`, Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, unchanged Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and unchanged `lean-toolchain`, Lake configuration and dependency-manifest hashes. All twelve immutable dependency revisions pass inspection; populated dependency state is reused without update or installation.

| Check | Evidence and limitation |
| --- | --- |
| Strict changed leaf | `lake --no-cache --wfail build ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.UnitaryProcrustes` passes, 5,655 jobs |
| Affected reverse cone | Six source-derived targets, including the owning module, four BandGauge consumers and Audit, pass 2026-12-07 07:40:04Z–07:40:43Z, 9,710 jobs; the same 23 known warnings in six previously recorded files remain |
| Audit and controls | `scripts/audit.sh` passes 07:40:43Z–07:42:07Z, including all forty Higham controls, prior control suites, admissions scan, source-only vendor checks and named reports |
| Axiom coverage | New theorem reports exactly `propext`, `Classical.choice`, `Quot.sound`; coverage is 1,787 proved lemma/theorem rows and 1,807 unique named reports, comprising 1,795 standard-only nonempty reports and twelve axiom-free reports |
| Lint/import/style | All fifteen declaration linters pass, zero errors in thirteen declarations plus three generated declarations; imports are minimal. Enabled scoped native text-style checks pass without exceptions or fixes. The previously recorded workspace-wrapper limitation is not repaired or reclassified |
| Boundary controls | Generic nearest and farthest inequalities, arbitrary unitary distance from zero, explicit empty indices, $A=2I$ distances 1 and 3, non-Hermitian phase $i$, nonzero singular input with a nonidentity null-direction completion, and actual attainment at $-U$ |
| Manifests and companions | Public polar/singular-value/Procrustes manifest parity is 10/10, 3/3 and 12/12; all 403 dossiers resolve to 103 contiguous owners. No whole-compendium PDF render or unchanged Python-suite rerun is claimed |

Private receipts are `/private/tmp/projectkoios-higham-nearest.Ed6eE4/`: exact baseline/before-bytes, source/statement identity, compiling prototype, six-target source graph, strict and affected builds, audit/linters/style/controls, preservation and complete dossier/schematic renders. Affected-build SHA-256 is `a7e67083757708829837b8e84237078e23e3c0e78a5ce3cba1feb61726227c16`; audit SHA-256 is `1849b477214eacc1dfe98090e2e63fb765592645a0dbdc4b16856b434d5e7a3e`; new named-report SHA-256 is `8e239b9ee4dc86673400fe7b73f1e50d33c1b3ceafe5b9b1ad4bf265729e6046`. The principal prototype compiles on its first attempt. Retained control-development diagnostics expose the native Frobenius norm's real-half-power presentation; `Real.sqrt_eq_rpow` resolves the exact sqrt/rpow display equalities, and a redundant simplification is replaced by an actual empty-type theorem application. No heartbeat limit, assumption, check or warning policy is relaxed.

This is affected-target validation, not a bare repository-wide build, independent review, human source acceptance or scientific/publication acceptance. Repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file tree, with unchanged dependency/toolchain identity; no release/publication freeze is made. Author rereview outcome is `NO_BLOCKING_FINDINGS`, operator request `NONE`. Existing warnings and the workspace-style wrapper limitation remain `SAFE_TO_DEFER` until a warning-clean/full-workspace gate. Following tall-isometry/other-norm remarks and §2.3's Hermitian approximation remain uncovered; sewn closure and conditioning proposals remain parked. Separately operator-authorized SMV work is isolated on a peer worktree and is not part of this evidence or shared-main source changes. This continuation performs no commit, push, remote mutation, worktree creation, dependency update, owner-source mutation, release or publication. Runtime scientific-certificate count remains zero.

<a id="aud-val-190"></a>

## `AUD-VAL-190` — Conflict-aware SMV 2001 / Löwdin 1950 integration

The operator authorized the recommended conflict-aware shared-main integration review, not a commit, push or expansion into inner-window mathematics. The source author froze `work/smv2001-spillage` at 2026-12-07T14:39:05Z. The coordinator verified its 38-file handoff and copied only new paths into dirty shared `main`, based on `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. Historical isolated-author receipts remain separately identified in [`AUD-HIST-006`](validation-history.md#aud-hist-006); they are not substituted for the integrated replay below. The operator subsequently selected the canonical citekey `SouzaMarzariVanderbilt2001`, applied throughout the integrated bibliography, footnotes, Markdown/docstring equation locators, manifests and source/crosswalk records without a suffix alias. Selecting this citekey does not establish source-owner identity or acceptance.

The integrated stack has nine mathematical/paper modules and sixty stable declarations: 24 definitions, 33 supporting lemmas and three principal theorems. Its actual scope is source-order definitions; exact finite spillage/projector identities, gauge invariance, nonnegativity and zero characterization; a finite-dimensional common-window spectral minimum; and exact full-rank projected-trial/Löwdin initialization. Nine root-linked source manifests, nine Audit imports, 36 named proved-declaration reports, five control files and ten complete companions are reconciled. No source-neutral module imports a local physics or paper binding. No duplicate Frobenius carrier, compatibility facade, package initializer, namespace root or dependency is added.

Source correspondence is checked against freshly hashed private PDFs and bounded original-page text/images, not inferred from theorem names or author assurances. For SMV, SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`, the coordinator inspects printed/physical pages 2–5; for Löwdin, SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`, printed pages 365/367 correspond to physical pages 2/4. [`AUD-SRC-063`](source-literature.md#aud-src-063), [`AUD-SRC-064`](source-literature.md#aud-src-064), the publication crosswalk and the two paper-leaf `source-equations.md` records retain numbered mathematical statements, assumptions and exact source locators. The selected Notes Git identity is unavailable; no branch, commit, cleanliness, accepted transcript, whole-paper reading or redistribution right is inferred. No Notes/source-owner file or private publication byte is copied or modified by this integration.

The principal correspondence correction is mathematical: `SMV2001-DISENTANGLE-THM-001` is **adapts: common-window specialization**, not a proof of the varying-current-outer-window algorithm. All candidate and neighboring frames in the theorem share the whole same finite coordinate space. [SouzaMarzariVanderbilt2001, Eqn. (12)], [SouzaMarzariVanderbilt2001, Eqn. (17)] and [SouzaMarzariVanderbilt2001, Eqn. (18)] motivate its finite objective and leading-eigenframe construction, but [SouzaMarzariVanderbilt2001, Eqn. (21)] requires the unproved bridge $B_k^\dagger(\sum_b w_bP_{k+b})B_k$ with output $B_kC$. Individually compressed neighbors need not remain orthonormal. A checked two-coordinate control exposes that failure; additional rank-zero and empty-displacement controls cover totalization boundaries. The author's source-fidelity supplement agrees with and supersedes the earlier broader classification. No public proposition is silently strengthened to fill this gap.

Löwdin equation (15) supplies only the forward inverse-square-root construction; equation (16) prints a component series and equation (17) orthonormality. The reconstruction identity remains reader-derived and is not attributed to a second printed equation (15), nor to the later inverse passage that the coordinator did not inspect. SMV's full projected Gram matrix $S=A^\dagger A$ remains distinct from Löwdin's overlap correction $S=G-I$. [SouzaMarzariVanderbilt2001, Eqn. (22)] binds projection coefficients and projected trials, while [SouzaMarzariVanderbilt2001, Eqn. (23)] binds overlap and initialization. The post-equation (23) source convention is $A=ZDV$, not an automatically inserted $V^\dagger$. The adapter proves exact orthonormality under an orthonormal outer frame and a positive-definite projected overlap; it supplies no rank threshold, pseudoinverse, numerical SVD or singular-case policy.

Integration repairs are documentary/presentation changes to the supplied Lean modules, not changes to their mathematical code. Every noncomment token sequence in all nine frozen modules—including imports, outer variable contexts, private helpers, sixty public propositions and their complete bodies—is preserved. All 42 supplied controls remain, with only the three boundary controls appended. Three deficient companions gain literal `amsthm` statement/proof environments; the Ky Fan argument now explicitly handles retained rank zero before choosing a cutoff eigenvalue. Completion dates are corrected to 2026-12-07, equation-specific bibliography-backed footnotes replace bare citations, and stale live integration instructions are reconciled while historical isolated-review rows remain historical. Two disallowed documentation glyphs are replaced with ordinary `^(-1/2)` notation. The Definitions module gains its source-defined conceptual Mermaid schematic and truthfully records both nonintegrable and incomplete-codomain Bochner-zero totalization.

The pre-integration baseline contains 925 owned source/document files. Thirteen existing integration surfaces are edited, 912 baseline files remain byte-identical, and 49 new files are added; there is no deletion, mode change or staged change. All pre-existing mathematical Lean modules, Higham controls and complete Higham proof companions are byte-preserved; only the existing Audit module receives the new imports/reports. The protected definition-and-lemma inventory, proposed-proof catalog, priority queue, Python sources/tests, package configuration, dependency pins and narrow namespace roots are preserved. The frozen author checkout remains byte-identical to its supplied 38-file hash inventory. Exact changed/new paths and before/current hashes are retained in the private preservation receipt rather than a competing declaration registry.

Final code identity is 232 owned Lean files, digest `555004e45d616ff69b3b0ebbcaea687b8c15bb7b07e495d604900de89b52fb8a`, using sorted relative path, space, file SHA-256 and newline before hashing. Toolchain identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. `lean-toolchain` SHA-256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lakefile.toml` is `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`; `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve resolved revisions remain immutable commits and all twelve inspected dependency source checkouts are clean. Populated `.lake` state is reused without deletion, update or installation.

| Integrated gate | Evidence and limitation |
| --- | --- |
| Strict new modules | All nine supplied modules pass `lake --no-cache --wfail build` on final citation-corrected bytes, 6,193 jobs, 2026-12-07 16:47:33Z–16:47:56Z |
| Affected import cone | Nine owning modules plus Audit, ten source-derived targets, pass `lake --no-cache build`, 9,730 jobs, 16:47:56Z–16:48:31Z; the same 23 known warnings in six previously identified modules remain |
| Audit replay | Updated `scripts/audit.sh` passes 16:48:31Z–16:49:26Z, including its strict leaves, all five new control suites, the preserved forty Higham controls, previous controls, admissions scan, source-only vendor checks and named reports |
| Named axioms and coverage | All 36 new proved declarations report only `propext`, `Classical.choice`, `Quot.sound`; integrated coverage is 1,823 proved lemma/theorem rows and 1,843 unique named reports, comprising 1,831 standard-only nonempty reports and twelve axiom-free reports |
| Lint/import/style and controls | Fifteen declaration linters in each of nine source snapshots report zero errors across 68 declarations plus 55 generated declarations; every import check is minimal. Enabled scoped native text-style checks and all 45 new-suite examples pass without exceptions, disabled checks or raised heartbeat limits |
| Manifest/compendium controls | All sixty new rows match actual names/kinds/source order. Thirteen manifest-reader and six ownership tests pass. Compendium metadata resolves 413 dossiers to 109 contiguous owners; the earlier 403 entries remain in order. No whole-compendium PDF render is claimed |
| Companions and schematics | All ten individual dossiers render, 52 pages total, with final logs free of box, glyph, citation and unresolved-reference findings. Literal statements and complete mathematical proofs are checked; thirteen source/documentation Mermaid diagrams render and are inspected |
| Preservation and document checks | Frozen hash parity, complete noncomment-code comparison, old-main byte/mode preservation, prior controls, scoped local links/anchors, source-mirror authority, canonical citekey removal of aliases, configuration hashes, dependency cleanliness, generated-state checks and `git diff --check` pass |

The separate first checking batch did not pass: native style rejected U+141F in two documentation strings and stopped before its control loop. The first dossier loop also stopped at Ky Fan's `Improper \prevdepth` diagnostic at an internal `\paragraph`. These are resolved by notation-only corrections and ordinary bold proof subheadings, not by weakening checks or modifying proof bodies. Scoped ragged table columns resolve the newly exposed dossier layout warnings. The failed style log, fatal-render diagnostic excerpt and superseded build/code identities remain distinguished from the final successful replay. The unchanged historical whole-workspace style wrapper still fails on the missing dependency path `.lake/packages/floatlib/tests.lean`; the scoped pass does not erase or rerun that failed entrypoint.

Private integrated receipts are `/private/tmp/projectkoios-smv-integration.06Thc4/`: the complete baseline/before-bytes, frozen-handoff/source PDF identity, final 232-file code identity, ten-target import cone, strict/affected/audit logs, named reports, lints/style/controls, dependency state, nineteen metadata tests, final dossier/schematic renders, link/preservation checks and exact changed-file inventory. Final strict-build SHA-256 is `88952dd988a63f251d195f9d217a40be939bef07c7df84046e74cc8f0d296717`; affected-build SHA-256 is `dd2de6ccc394d72893c904b155880120ad15864d1da941a10612ccfb2b8d8b60`; Audit SHA-256 is `17b75e6992781e9b44207c2e0c67ea01ead35f76f6dfcae67d9386e170b7b4aa`; the 36-report log is `76122956aa2bf077b62f1bfedda491ebc732c4801898bc3f3b5c2c86723c9c32`.

| Finding disposition | Resolution or revisit condition |
| --- | --- |
| `NO_ACTION_REQUIRED` | Overbroad source attribution, Löwdin inverse attribution, SVD convention, future dates, deficient literal proof presentation, citations, obsolete live integration instructions, disallowed glyphs and fatal/layout render defects are corrected; final affected replay succeeds |
| `SAFE_TO_DEFER` | Varying-current-window compression/containment is not proved and is not claimed by the integrated common-window theorem; revisit before claiming or implementing the full source selection block |
| `SAFE_TO_DEFER` | Equation (6), physical state/amplitude/coordinate and normalization bridges, finite-stencil/continuum correspondence, coupled iteration/mixing/convergence and inner-window constraints remain outside the proved scope; revisit through separately selected source/API work, not silent extension |
| `SAFE_TO_DEFER` | The existing 23 warnings and missing-path workspace-style wrapper remain visible; revisit at a warning-clean or whole-workspace style gate |

Coordinator bounded rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. This is an integration/source-correspondence review and affected-target replay, not independent expert review, human/source-owner acceptance, a full build of the current tree, scientific validation or publication approval. The last bare repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file source tree under the unchanged toolchain/dependency identity. No release/publication snapshot is frozen. The proposed next inner-window source/API audit is not activated by this report, and the missing varying-current-window bridge must not be silently skipped. No staging, commit, push, remote mutation, source-worktree unfreeze, upstream activity, scientific execution or new mathematical implementation is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-191"></a>

## `AUD-VAL-191` — Current-outer-window compression and constrained spillage minimum

After `AUD-VAL-190`, the operator authorized the recommended bounded source/API audit and finite current-outer-window bridge before inner-window work. This milestone uses shared `main`, HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`, with the complete 974-file integration tree preserved as its baseline. It creates no worktree, commit or external operation. The source author's old SMV checkout remains frozen; the independently authorized retained-frame-gauge work is on its own worktree and is not part of this evidence.

The source PDF is freshly hashed as `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`, arXiv `cond-mat/0108084v1`. The coordinator inspects original printed/physical pages 4–5 using the retained source images/text and verifies the equation roles, rather than asking the operator to certify them. Equation (12) prints a nested band sum of previous/current overlaps; the dossier displays that exact iteration-labeled form before deriving the local constant-minus-trace expression. Equation (21) prints **mixed input operators** from equation (20), not merely previous projectors. The source allows $0<\alpha\leq1$, so this binding is explicitly **adapts: finite-coordinate unmixed specialization**, $\alpha=1$. No mixed-input recurrence, stability or convergence is implemented. [`AUD-SRC-063`](source-literature.md#aud-src-063), the numbered source-equation record and publication crosswalk retain this delta and the operator-selected `SouzaMarzariVanderbilt2001` key with exact equation locators. Notes Git identity remains unavailable; no branch, commit, cleanliness, accepted transcript, whole-paper reading, source-owner acceptance or rights determination is inferred. No owner file or private publication bytes are modified or copied into Formal.

The reusable matrix `KyFan.lean` gains `MATH-MATRIX-SPECTRAL-LEM-003/004` and `MATH-MATRIX-SPECTRAL-THM-002`. For an exact outer isometry $B$, native range containment is equivalent to $BB^\dagger F=F$, and every contained frame has canonical coefficients $C=B^\dagger F$ with $BC=F$ and $C^\dagger C=F^\dagger F$. Applying the existing Ky Fan theorem to $Z=B^\dagger A B$ proves that the lifted leading frame maximizes the ambient quadratic trace among every contained orthonormal competitor. The rank bound is against the outer dimension. The generic theorem needs only a Hermitian ambient operator, not positivity or invariance of the outer range. These are semantic additions to the same Mathlib-shaped matrix owner; no duplicate frame/projector/norm carrier, local physics dependency, assumed optimizer endpoint or facade is introduced.

The new paper `OuterWindow.lean` owns four definitions, five supporting lemmas and `SMV2001-OUTERWINDOW-THM-001`. It proves the equation (21) native bra-ket entries, lifts the leading coefficient frame to an exactly orthonormal ambient frame inside the supplied current outer range, and minimizes frozen-neighbor spillage against **all** orthonormal contained ambient candidates. Neighboring frames may lie outside that current window. The separate value lemma uses the leading eigenvalues of $Z$, not the ambient operator. Nonnegative weights are explicit in the source-facing comparison; the value identity does not need a sign assumption. The common-window theorem, all earlier sixty supplied declarations and their bodies/outer contexts remain unchanged. Current-window physical/Bloch authentication, cross-fiber representation, an ambient eigenvector equation, coupled/global mesh minimization, mixing, inner-window constraints, continuum consistency and scientific adequacy are not inferred from the new finite result.

Pinned reuse is verified by declaration types and compiling applications: native Hermitian compression, matrix-linear-map composition/range inclusion, matrix column/multiplication identities and `inner_matrix_col_col`, followed by the existing exact leading-eigenframe Gram/trace and Ky Fan comparison APIs. The source/API receipt records their actual paths, assumptions, fit and limitations; a bounded search is not described as proof of absence of another library result. Complete new companions prove both range/Gram reductions and the principal generic maximum, then the science-first constrained-spillage argument with separate source equations (9), (12), (18), (20) and (21), using bibliography-backed point-of-use footnotes and literal `amsthm` statement/proof environments.

The baseline has 974 files. Nineteen scoped existing source/metadata files change, 955 remain byte-identical, and six new files are added, with no deletion, mode or staging change. The entire old generic Ky Fan noncomment code prefix—including all four public declarations, private helpers and outer variable contexts—is preserved before the appended outer-range section. Every other previous mathematical Lean file, all prior controls and all 413 earlier dossier sources remain byte-unchanged. Existing Audit/report and root-manifest lines retain their order; all old compendium entries retain their relative order while the new generic dossier is inserted next to its existing owner. The protected inventory, proposed-proof catalog, priority queue, Python sources/tests, dependency/configuration bytes and narrow namespace roots are unchanged.

Final identity is 233 owned Lean files, digest `2386ec58dafb17a89c434666eb12e71d76fa3543037d2360310920c5f74283d1`, using the established sorted path/file-SHA-256 recipe. Lean remains 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The unchanged `lean-toolchain`, `lakefile.toml` and `lake-manifest.json` hashes are those recorded in `AUD-VAL-190`; the exact identities are also copied into this milestone's private code-identity receipt. All twelve dependency revisions are immutable and their inspected source checkouts are clean. Populated `.lake` state is reused without update, installation, cleanup or rematerialization.

| Affected gate | Exact evidence and limit |
| --- | --- |
| Strict new leaf | `lake --no-cache --wfail build ProjectKoios.Papers.SouzaMarzariVanderbilt2001.OuterWindow` passes, 5,659 jobs, 2026-12-07 17:29:28Z–17:29:35Z |
| Source-derived reverse cone | Four targets: matrix Ky Fan, existing Disentanglement, new OuterWindow and Audit; 9,732 jobs, 17:29:35Z–17:30:02Z; the same 23 known warnings in six old modules remain |
| Audit and exact controls | Updated `scripts/audit.sh` passes 17:30:02Z–17:31:14Z, including all seventeen new controls, all prior forty-five SMV/Löwdin and forty Higham controls, existing suites, source-only vendor checks, admissions scan and named reports |
| Axioms and declaration authority | Thirteen new declarations: four definitions, seven supporting lemmas, two principal theorems; all nine new proved declarations report standard axioms only. Coverage is 1,832 proved rows / 1,852 unique named reports: 1,840 standard-only nonempty and twelve axiom-free |
| Lint/import/style | Fifteen declaration linters pass in each changed mathematical module: zero errors across 22 declarations plus eighteen generated declarations; both import checks are minimal. Enabled scoped native text-style checks pass for both modules and the new test file, without exceptions or disabled checks |
| Manifests and compendium | Exact name/kind/source-order parity is 7/7 for generic matrix Ky Fan and 10/10 for OuterWindow. Thirteen manifest-reader and six ownership controls pass. Compendium metadata resolves 415 dossiers / 110 contiguous owners; no whole-compendium render is claimed |
| Exposition and preservation | Two new dossiers render cleanly, eight pages total, without box/glyph/citation/reference findings; all four affected source/documentation Mermaid diagrams render and are inspected. Scoped path/anchor, Markdown math/paragraph/fence, prior-source/body/control, configuration, generated-state and `git diff --check` checks pass |

The seventeen controls cover a proper $D=3,W=2,N=1$ window, feasibility, zero-loss attainment, exact entry/value forms, arbitrary Hermitian generic input, ties, zero retained rank, empty inventory/ambient indices and nonisometric outer failure. A normalized neighbor $(3e_0+4e_1)/5$ outside the one-dimensional current $e_0$ window gives compressed entry $9/25$, candidate spillage $16/25$, and a valid constrained comparison despite separate neighbor compression losing norm. Its ambient operated vector has off-window component $12/25$, disproving $KB=BZ$ without invariance. These are exact boundary controls, not scientific calculations or runtime eigenvalue certificates.

Private receipts are `/private/tmp/projectkoios-smv-outer-window.Crfx1U/`: complete baseline/before-bytes, source/API audit and native printed types, compiling prototypes, thirteen-declaration and four-target inventories, final code/pin/dependency identity, builds/audit/reports/lints/style/controls, nineteen metadata tests, complete dossier/schematic renders and preservation/link checks. Strict-build SHA-256 is `e1efccf5914ea42c5690f67ae1cdb58bf324d8f59b1f67cefad82d6170e5d84c`; affected-build SHA-256 is `50865c9491166bdcfb963af89b602bba381e39f63cd715ee72a5ef298ba2187c`; Audit SHA-256 is `1d6de4a198a17c68252ef3efe599950fd35438bb77c3c45bc92a4544c632b1a0`; the nine-report log SHA-256 is `ab63b5f85ad5bf0c293e60e07bccd5c47511c172eef660a94b0a386c62dbbe2c`. Retained development diagnostics expose rewrite association, missing native scopes and finite-sum/conjugation/numeric-control elaboration; explicit native identities, scopes and real-to-complex coefficients resolve them. The source rereview also replaces an initially reformulated equation (12) display with the literal nested iteration-labeled source formula. No assumption, proof body from earlier work, check, heartbeat budget or warning policy is weakened.

Coordinator bounded rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The finite unmixed current-window gap is closed by new declarations, not by relabeling the old common-window theorem. Mixed-input evolution, physical window/state correspondence, inner-window constraints and convergence remain `SAFE_TO_DEFER` until separately selected work. The unchanged 23 warnings and missing-path whole-workspace style-wrapper failure remain `SAFE_TO_DEFER` until their corresponding gates; a scoped style pass does not erase the failed wrapper. This is affected-target evidence, not a full build of the current tree, independent expert review, human/source-owner acceptance, scientific validation or publication approval. The last bare repository-wide evidence remains `AUD-VAL-184` on its earlier 219-file tree under the unchanged toolchain/dependency identity. No staging, commit, push, owner mutation, dependency change, source-worktree unfreeze, upstream submission, release, scientific execution or inner-window implementation is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-192"></a>

## `AUD-VAL-192` — Retained-frame right gauge and common-subspace uniqueness

Scope: [`AUD-SRC-065`](source-owner-repositories.md#aud-src-065), the additive gauge declarations in `ProjectKoios/OperatorReduction/FiniteFrame.lean` and `FrameRepresentation.lean`, exact controls, Audit reports, API/architecture documentation and the complete uniqueness companion. A retained-coordinate linear isometry equivalence acts by precomposition, preserves the exact embedding range, and is uniquely determined between two frames with the same retained type and declared subspace. Finite ambient coordinates separately prove $V\mapsto VG$, unitary matrix membership and $G=V^\dagger W$. Existing `BG-ALIGNMENT-THM-004` remains the projector-invariance result and is cross-referenced rather than duplicated.

Identity: isolated dirty worktree `/Users/eugene/repos/projectkoios-formal-retained-frame-gauge`, branch `work/retained-frame-gauge`, base HEAD `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. The 219 owned Lean files have hash-list SHA-256 `65efbc62993bfb989390de8c7b4ef935cee92d98e5dae26273da1bc8369f44cb`. Lean is 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake is `5.0.0-src+611c117`, and Mathlib remains pinned at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. `lean-toolchain` SHA-256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`; `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. Populated `.lake` state was reused without dependency update or rematerialization. IDs `AUD-VAL-185`--`191` belong to independently completed main-worktree milestones and are intentionally absent from this older isolated base.

| Check | Evidence and boundary |
|---|---|
| Strict owning target | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.OperatorReduction.FrameRepresentation` passed, 5,053 jobs, no warning; this compiles both gauge-owning modules |
| Affected consumer and Audit root | `LEAN_NUM_THREADS=1 lake --no-cache build ProjectKoios.BandGauge.Alignment.FiniteFrame ProjectKoios.Audit` passed, 9,700 jobs; the 23 warnings are the previously recorded warnings in unchanged older files, not new gauge warnings. Log SHA-256: `a004f3d3045bcd8c58a03e978a2d3f1564caf94ceb349c4bdd30122188ba87ad` |
| Exact controls | `tests/lean/OperatorReduction.lean` passes 31 examples, preserving the prior 26 and adding five nontrivial negative-gauge checks for state sign, exact range preservation, matrix-free uniqueness, matrix right multiplication and the $V^\dagger W$ formula |
| New declaration trust | Three semantic definitions, six supporting semantic lemmas, one principal theorem, one representation definition and three representation lemmas. All ten proved additions report exactly `propext`, `Classical.choice`, `Quot.sound`; repository-owned Lean sources contain no `sorry`, `admit` or `axiom` marker |
| Lint and coverage | Scoped lint over both `ProjectKoios.OperatorReduction` modules found zero errors in 45 declarations plus 33 generated declarations with 15 linters. Audit coverage passed at 1,771 proved theorem/lemma rows and 1,790 unique named axiom reports |
| Audit driver | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passed 2026-12-07 18:46:52Z--18:47:33Z, including strict frame representation, all 31 controls, admissions, coverage, pin/vendor/checker/curvature controls and full named reports. Log SHA-256: `4c75c7edf081fa692d8b145ad8e9909f29fe1c9356bb1b271f769dde6c56b761` |
| Proof companion | The five-page bibliography-backed `OPRED-FRAME-THM-001-retained-frame-gauge-uniqueness` dossier contains a science-first model question and interpretation, the exact `RCLike` scalar boundary, literal definition/lemma/theorem and complete proof environments, corrected range-proof ownership, and a ten-declaration crosswalk. Final no-shell-escape rendering has no unresolved citation/reference, missing glyph or overfull/underfull box; only the expected epstopdf shell-escape warning remains. All five final pages were visually inspected. PDF SHA-256: `75e4114767f9078c43117c2acfa4b4b88de44fa7e931b3ff8f028fa6c4046f49` |
| Schematics and documentation | Both source-defined Mermaid proof schematics rendered successfully with the existing Chrome executable and were visually inspected. Architecture pages, API map, theorem manifest, source audit, proof index and ordered compendium manifest name the exact declarations and boundaries; generated images/PDFs remain private |

The matrix-free theorem assumes only a normed inner-product ambient space, the same retained coordinate type and the same declared subspace; no finite-dimensional or complete ambient-space hypothesis is introduced. The matrix lemmas additionally choose a finite ambient orthonormal basis. Empty retained rank remains total. The theorem does not compare unequal ranges or classify gauges across different retained types, and it does not prove Bloch periodicity, sewing, smoothness, Procrustes optimality, electromagnetic gauge theory, subspace selection, numerical unitarity, runtime ordering or physical adequacy.

Private evidence is `/private/tmp/projectkoios-retained-gauge-final.PV6jsV/`, including identity and pin hashes, owned-Lean hashes, strict and affected builds, exact controls, scoped lint, ten focused axiom reports, coverage/admissions checks and the full audit log. The authorized dossier-critique follow-up is `/private/tmp/projectkoios-retained-gauge-dossier-revision.rjF7tr/`, containing the final five-page PDF, clean typesetting log and all visually inspected page images. This documentation-only follow-up changes no Lean declaration or validation claim and does not replay Lean compilation. These are local development receipts, not a frozen release/publication snapshot or fresh-machine reproducibility attestation. The owner source remains dirty and read-only under `AUD-SRC-065`; no owner bytes were modified, copied into Formal, transmitted or published.

An editorial scope clarification makes explicit that the dossier takes the retained subspace as supplied, in either finite- or infinite-dimensional ambient space, and does not construct or justify the reduction. The cross-reference to `BG-ALIGNMENT-THM-004` is explicitly limited to complex matrices. In the revised five-page PDF, pages 1 and 4 were visually inspected and pages 2, 3 and 5 are pixel-identical to the preceding version. Clean final render and page comparisons are in `/private/tmp/projectkoios-retained-gauge-scope.SZYjDi/`; PDF SHA-256: `a8c1dc398cde58c3c7d6d9e2f6112dcc6ac1792fc19931f9fb9637fb8d98fb5b`. No Lean changes or build replay.

A further exposition edit introduces the ambient state space, finite labels, retained amplitudes and the synthesis identity $J_F x=\sum_i x_i\phi_i$, then explains isometry separately from exact range. The five-page revision renders with resolved citations and no missing glyphs or box warnings; the revised opening was visually checked. Local render: `/private/tmp/projectkoios-retained-gauge-amplitudes.YeNRZ2/`; PDF SHA-256: `3d6efa36fe8881f2d5b3a89fe9409bc9080c0facff8eac633a27447a267b76c7`. Lean was unchanged and not replayed.

The literature follow-up adds bibliography-backed equation footnotes after checking the actual source PDF pages: Löwdin (1950), Eqns. (15) and (19), printed p. 367 / PDF p. 4 (AIP scan SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`); Souza–Marzari–Vanderbilt (2001), Eqns. (21)–(23), arXiv v1 printed/PDF p. 5 (SHA-256 `212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`). The sources are examples, not added premises or Lean results: state synthesis and weighted-projector operators are distinguished, as are the two meanings of $S$. The six-page dossier renders with resolved footnotes and no missing glyphs or box warnings. Local render: `/private/tmp/projectkoios-gauge-literature.YSfUFT/build/`; PDF SHA-256 `aeb15d7e2a502a3cf8d4f695d927deebbf20a7971a24d6dac6c3fcb8c8a7ed27`. No source PDF bytes enter Formal; Lean is unchanged.

The coordinate-interpretation follow-up makes explicit that $G_{F,W}$ sends $W$-amplitudes to $F$-amplitudes for the same state, and that each column of $V^\dagger W$ gives the corresponding $W$ frame vector's amplitudes in $F$. Both passages are present in the clean six-page render under `/private/tmp/projectkoios-gauge-coordinates.qD88mJ/`, PDF SHA-256 `1fea6ac14507ed37b6e7f3282a092a5b520391cf58381e1df6e2d70cc10e26fa`. This is exposition only; Lean is unchanged. The expanded version explains the inverse of synthesis restricted to the retained subspace and displays the overlap entry and the corresponding frame-vector expansion. Both revised passages were visually checked in the clean six-page render at `/private/tmp/projectkoios-gauge-overlap.OxpTNv/`; PDF SHA-256 `4e7273edf02311125800bb6f940f86d12fde568bcf8de831a2a9bff6704c0c53`. A further clarification defines surjectivity geometrically and in retained coordinates, gives the explicit preimage $G^{-1}y$ in the range proof, and distinguishes preservation of range from preservation of orthonormality. The revised six-page render is clean and both passages were checked in the rendered text; local receipt `/private/tmp/projectkoios-gauge-surjectivity.kPtGgH/`, PDF SHA-256 `f22e9d3d057418bcac9a3c37f496026513ebcd2a83da4523e2fd5e68a16899a1`. The subsequent layout edit moves interpretation and Lean commentary after the range proof's end-of-proof square under Discussion. Page 3 was visually checked in the clean six-page render at `/private/tmp/projectkoios-gauge-discussion.kffhzp/`; PDF SHA-256 `99d157f82770d82c8a93974c02d6262af44ae5cb2985a8f28a5e4ff1bb41df00`. An editorial follow-up adds inline citations at the author names while preserving the equation footnotes; both citation forms were checked in the clean six-page render at `/private/tmp/projectkoios-gauge-inline-citations.2lrqkI/`, PDF SHA-256 `ce7c41fa2c093b66c8d7208582d5354c6adba46b03eb11e1f4118167b8546c2e`. No Lean changes.

The action-order follow-up states both action identities explicitly and places the interpretation of frame order, amplitude conversion, and Mathlib's `trans` notation after the proof. The six-page render at `/private/tmp/projectkoios-gauge-action-order.hbkXLZ/` has resolved citations and no missing glyph or box diagnostics; PDF SHA-256 `5fda6502118127720ef42e722bd1769e3d62ec3885e2e753f86eeff30a519f66`. Definition 1 now separates the formal definitions from a Discussion of restricted synthesis, its inverse, and why the gauge acts on amplitudes before synthesis. The clean six-page render at `/private/tmp/projectkoios-gauge-definition-discussion.CHptsX/` retains the equation footnotes and contains the new Discussion; PDF SHA-256 `86ff555a0c86ab5ae76ef7be3c335baa024fa34fa55dc41c421d9b9bf913648b`. A subsequent editorial split gives state synthesis and its literature examples their own subsection §3.1, before §3.2 on retained-frame gauges. The numbered headings and equation footnotes were checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-state-synthesis.k2JdJD/`, PDF SHA-256 `92fd0b787f755112c5ef13b608d96e000ec28036865536b0ec5b0ebdca62281c`. The notation follow-up sets retained coordinate vectors in bold and leaves their scalar entries and the ambient state labels unbolded. The seven-page render at `/private/tmp/projectkoios-gauge-vector-notation.IE3KgQ/` has resolved citations and no missing glyphs or box diagnostics; PDF SHA-256 `edc4ed289ff8359cd92028301f9be2f448e6081bbe44562a2fa3a35d42765307`. The Löwdin and Souza–Marzari–Vanderbilt examples now occupy separate paragraphs; both equation footnotes resolve in the clean seven-page render at `/private/tmp/projectkoios-gauge-source-paragraphs.gm8hCN/`, PDF SHA-256 `ac1e011de9c5acf6e2a32308100780f9e295d8ef109e653fed911dfee6187835`. The provisional local citation to `SMV2001-INITIALIZATION-LEM-003` was checked as a PDF URL annotation in the seven-page render at `/private/tmp/projectkoios-gauge-local-bridge.lctTvh/`, PDF SHA-256 `c962da7734274ed9e3980a308e847027570a7f7ea230830456a6258683651633`; it is not a public permalink. The definition split gives synthesis onto the subspace and the right gauge action their own statements and discussions, preserving all Lean IDs. All three numbered definitions were checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-split-definitions.v1fSgO/`, PDF SHA-256 `55da04d080f59fe992c10422218ede2b5fcd70745601ae3fb8e1905e4712f874`. The theorem wording was simplified without changing its hypotheses or conclusion; the Lean declaration ID and scope discussion follow the proof. The statement was checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-theorem-wording.TRdfAQ/`, PDF SHA-256 `0248142238aaeb72a79ec099944c094fbaf629b6c75987637a18221c81323465`. The next editorial pass separates existence and uniqueness within the proof, puts interpretation and scope after the proofs, and moves the Lean name to the declaration crosswalk. Checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-proof-discussion.D3dU7c/`, PDF SHA-256 `89b45de655e30a17f1b7e48f794af0617e5223c7e47d256a89b0d5180bc6de30`. The matrix-exposition pass distinguishes each frame from its matrix, identifies the ambient and retained bases, and explains right multiplication column by column before recovering the overlap matrix. Both revised lemmas and the existing equation footnotes were checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-matrix-exposition.IFurNq/`, PDF SHA-256 `1fb8990a4451a0a665e59d813115ff3b6514113764754fae9ccd15b7e4d9d1a0`. The next §3.1 revision adds the modern Gram formula for Löwdin's Eqn. (15) and the provisional local link to `LOWDIN1950-ORTHONORMALIZATION-LEM-002`; both local Lean links were checked as annotations in the clean seven-page render at `/private/tmp/projectkoios-gauge-lowdin-gram.w6nHp4/`, PDF SHA-256 `8a05067e1e68df271b502129f8b12eff6dd5fedf9cf9ddf321c990f24e508018`. The §3.1 synthesis discussion now omits the separate SMV Eqn. (21) operator example and retains Eqns. (22)–(23). Verified in the clean seven-page render at `/private/tmp/projectkoios-gauge-synthesis-trim.VyqcFV/`, PDF SHA-256 `181c99754e1dda4fb83b2adc90d5e62bbd636dc51c0577b6c710c2166399b6ae`. The matrix section now gives separate entrywise definitions of the frame matrix, gauge matrix, and conjugate transpose. All three statements were checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-matrix-definitions.EI9ENo/`, PDF SHA-256 `cf0627c0ad03584da4a50fe4a371695fb50867794e52876f0bf724030b6ce27a`. A follow-up defines conjugate transpose before its first use in §3.1 and distinguishes the full-column-rank Gram metric from a gauge between orthonormal frames. The new paragraph and §6 cross-reference were checked in the clean seven-page render at `/private/tmp/projectkoios-gauge-gram-metric.egkoyb/`, PDF SHA-256 `53937e561eaddec0794d84dae508e25247768a5c761871bd8aecae96b8755a31`. Lean is unchanged.

Before the authorized branch push, the dossier replaced its two worktree-local URLs with stable declaration IDs. The Löwdin and SMV citations are contextual cross-references to the separate paper-adapter work, not dependencies of this branch. Both affected dossiers rendered with resolved references and no missing glyphs or box warnings, and the owned Lean bytes match the original validation receipt. Pre-push render evidence: `/private/tmp/projectkoios-retained-gauge-prepush.BjTGAa/`; gauge dossier SHA-256 `94fcfff353594cd907c467966220f5ba727da4316398cd6eb63e8ee45c97a707`.

Bounded AI-assisted author review outcome: `NO_BLOCKING_FINDINGS`. This is not independent mathematical review, human acceptance, scientific validation or publication acceptance. The operator subsequently authorized a commit and push of the retained-frame branch and a manuscript handoff to the owner session, not a merge into main, release, or publication.

<a id="aud-val-193"></a>

## `AUD-VAL-193` — Integrated retained-frame right gauge on updated main

Scope: conflict-aware working-tree integration of frozen commit `a3c3dd8e0dcc09646f826cd43e211b29b6d599b2` onto shared `main` at `e64189e15e2c2387b11350015b404b06cf20a669` (committed tree `6c9ff32c9bfa75aedec8b504770601d52202171a`), with common base `4bb808e9c7de5cc973d7ed0ebdf84c52c46de06a`. This record is the integrated replay, not a relabeling of the isolated 219-file author evidence in `AUD-VAL-192`. The retained-frame source checkout remains clean and frozen at the incoming commit. No merge commit, staging, commit or push is performed here.

The two mathematical owners add four definitions, nine supporting lemmas and one principal theorem. A native retained-coordinate linear isometry equivalence acts by precomposition; factoring both embeddings through the same declared subspace constructs the unique gauge. The ambient inner-product space need not be finite dimensional or complete, and empty retained rank is allowed. The separate finite-basis representation gives $V\mapsto VG$, unitary matrix membership and $G=V^\dagger W$. The same retained type and declared subspace remain explicit; no unequal-range, subspace-selection, smoothness, sewing, localization or physical-adequacy claim is added. Existing complex matrix projector invariance remains `BG-ALIGNMENT-THM-004`.

Identity: Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, and unchanged Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The integrated 233-file owned Lean hash-list digest is `358ee5a63e10253b1ccb9a5b914c7807fca81c059d5a07da5d8bdde2538d9882`, using the established `pathlib.Path` component-order recipe. Configuration SHA-256 values remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`), and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve dependency source checkouts are clean at their pinned revisions. Populated `.lake` state was reused without dependency or toolchain changes.

| Check | Integrated evidence and limit |
|---|---|
| Strict changed owners | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.OperatorReduction.FiniteFrame ProjectKoios.OperatorReduction.FrameRepresentation` passed, 5,053 jobs, no warnings; 2026-12-07 21:45:55Z–21:46:03Z |
| Source-derived affected cone | The explicit reverse-import graph gives 24 targets, including both owners, their affected BandGauge/paper consumers and Audit. Their targeted build passed, 9,732 jobs; 21:46:03Z–21:46:49Z. The 23 old warnings in six unchanged modules remain visible |
| Audit and trust | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passed, 21:46:49Z–21:47:50Z. Coverage is 1,842 proved theorem/lemma rows and 1,862 named reports: 1,850 standard-only nonempty reports and twelve axiom-free reports. All ten new proved declarations report exactly `propext`, `Classical.choice`, `Quot.sound`; no repository-owned admission or scientific axiom is added |
| Prior public API and proof retention | Native `#print` output for all 26 earlier public declarations in the two owners was captured before rebuilding and is byte-identical after integration, including types, outer contexts and printed proof/construction terms. Both mathematical source files also match the incoming commit exactly; prior controls and complete proof blocks are retained |
| Controls and lint | All 31 incoming controls are retained; two additional instantiations cover empty real retained rank and the full arbitrary-gauge composition order, for 33 controls. Fifteen linters per owner report zero errors in 45 declarations plus 33 generated declarations, and imports are minimal. The scoped native text-style executable was actually run with `lean --run` and reports zero errors with no exceptions or fixes; the preceding compile-only invocation is not counted as style execution |
| Metadata and source placement | Thirteen manifest-reader and six ownership tests pass. All sixteen authoritative root-linked manifest documents remain authoritative; fourteen new rows use their actual definition/lemma/theorem kinds. Compendium discovery and contiguous ownership pass at 416 dossiers and 111 owners; this is metadata validation, not a whole-compendium PDF render |
| Complete companions | The new seven-page gauge companion and changed eight-page compression companion render without unresolved citations/references, missing glyphs or box warnings, with shell escape disabled. All fifteen pages and both source-defined Mermaid schematics were visually inspected, alongside the complete statements/proofs. The prior compression proof blocks are unchanged |
| Source and bibliography reconciliation | `AUD-SRC-065` preserves the original dirty working-byte observation and separately identifies the later changed owner chapter. Existing Löwdin and SMV bibliography resources are reused instead of importing duplicate records from the older branch. The four equation roles have separate point-of-use footnotes: Löwdin (15)/(19), printed p. 367 / PDF p. 4, and SMV v1 (22)/(23), p. 5. The two contextual paper-adapter IDs are retained; no machine-local dossier URL or removed SMV suffix alias is introduced |
| Preservation and hygiene | The 980-file main baseline has seventeen scoped existing edits, 963 byte-preserved existing files and two additions, totaling 982 files, with no deletion, mode or staging change. Higham/SMV/Löwdin/current-window source, controls, dossiers and source mirrors are preserved outside the reconciled shared surfaces. Configuration, namespace roots, declaration inventory, proposed-proof catalog and global priority queue are unchanged. Introduced links, control characters, whitespace and generated/private-state checks pass |

The proposal `docs/proposed_proofs/wannier-dirac-reduction.md` is retained only as an unscheduled idea linked from the operator-reduction subject index; it implements no new mathematics and does not alter the global queue. One incoming architecture equation contained a backspace control character in place of `\bar`; the integration corrects the notation. A stale representation-page exclusion of all gauge work is narrowed to the still-unimplemented momentum-dependent regularity/sewing scope. These documentary corrections change no Lean proposition or proof.

Private receipts are `/private/tmp/projectkoios-retained-gauge-integration.ees9S5/`: complete baseline/before-bytes, pinned incoming files and reviewed patch, declaration/affected-target inventories, source and dependency observations, before/after native public declarations, exact commands/logs, document renders/page images, links and preservation review. Strict-build SHA-256 is `2dc9618ec68dfaca73478f37a9576eb5581a72a4c6f60c74b15456e465663a46`; affected-build SHA-256 is `90c29a0f86aa4b0ff352f6feb7eab2351dd20dff4364dce0ef6c70aae3c0c86a`; Audit SHA-256 is `8160c1738716b505362cf0f443226322e49464f01c04d8db90dc41b1f4e79510`; focused ten-report SHA-256 is `c978fae18b82bb8a1a3aae8224ad82c4c77d1c9ac232e33e4679b687caaa6d0f`. The integrated PDFs have SHA-256 `52cf911561fc51dc57411824567d28c7710fa445106c6decf92c8bdd7ff53287` (gauge) and `00c357b463c184c98370e21fdfa7406a71ac9221821c90b4639213f56b08f240` (compression).

Bounded AI-assisted coordinator rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE` for this completed working-tree integration. The 23 existing build warnings and three unchanged SMV control warnings remain `SAFE_TO_DEFER`; the latter are byte-identical to the preceding `AUD-VAL-191` audit diagnostics. The historical whole-workspace style-wrapper missing-path failure remains unresolved; a scoped pass does not erase it. This is targeted integrated-tree evidence, not a bare repository-wide build, independent expert review, accepted external-source reading, manuscript/source-owner acceptance, scientific validation, release or publication approval. The last bare repository-wide evidence remains `AUD-VAL-184` for its earlier 219-file tree under the unchanged toolchain/dependency identity. Further Git promotion requires separate authorization. No owner checkout is mutated; runtime scientific-certificate count remains zero.

<a id="aud-val-194"></a>

## `AUD-VAL-194` — Unit-aware finite Dirichlet-box boundary on v2

Scope: additive working-tree development on operator-requested branch `v2/physlib-units`, based at `21b2599fb65dc175fd586e8275839ca49935e144`. The seven pending box-contract documents were present before this slice; their source/proof planning is not relabeled as completed mathematics. This slice adds `QuantumMechanics/Piab1d/Units.lean`, four constructions and five supporting lemmas. No earlier mathematical source, definition, proposition, ID, proof body, namespace root, dependency pin or global queue is changed. The mechanical Audit driver gains the new import and nine named reports.

The new model binding constructs $E_0=a^2/(mL^2)$ with Physlib dimension tags, proves positivity under positive inputs and consistent energy-unit conversion, and constructs coherent energy and finite-Hamiltonian quantities with their actual `HasDimension` fields. The exact scalar-API correspondence has spacing $L/(N+1)$ and native kinetic coefficient $-a^2/(2m)$ under positive length and mass; zero action and empty matrices remain allowed. Covariance fixes dimensionless coefficient coordinates. The action input is not identified with a legacy SI constant or runtime word. Continuum state/measure/domain transport, normalized sine bases, spectral completeness, temperature/observable/tolerance conversion and numerical authentication remain separate.

Identity: Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. All twelve dependency source checkouts are clean at their immutable revisions; ignored/generated state is not part of that source observation. The 234-file owned Lean digest, including `ProjectKoios.lean` and using `pathlib.Path` component order, is `19b2eae9a6ef701b59ec7f5bafb25073d6a398f4e105c13dfe3eb2c6a44469c1`. Configuration SHA-256 values remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`), and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). Populated `.lake` state was reused without update, installation or cleanup.

| Check | Evidence and exact limit |
|---|---|
| Development and strict source gates | The new owner compiles without warnings. The initial `lake --no-cache --wfail build ProjectKoios.QuantumMechanics.Piab1d.Units` failed solely because it replayed the known `all_goals` warning in unchanged `FiniteDifference/CenteredDirichlet1D.lean:66`; the new owner itself built. That failed diagnostic is retained. The final audit separately runs the new source and controls with native `-DwarningAsError=true`; both pass, without suppressing the inherited warning or altering old source |
| Bounded affected build | A source-derived reverse-import graph gives exactly the new owner and `ProjectKoios.Audit`. `LEAN_NUM_THREADS=1 lake --no-cache build ProjectKoios.QuantumMechanics.Piab1d.Units ProjectKoios.Audit` passed on 2026-12-13, 05:54:02Z–05:55:45Z, 9,734 jobs, with the 23 pre-existing warnings in six unchanged modules. This is targeted evidence, not a bare repository-wide build |
| Audit and trust | The final `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passes, including the new warning-as-error gates. Coverage is 1,847 proved theorem/lemma rows and 1,871 named reports: 1,859 standard-only nonempty reports plus twelve axiom-free reports. All nine introduced reports contain exactly `propext`, `Classical.choice`, `Quot.sound`. No admission or scientific assumption is added |
| Controls and library fit | Eighteen controls cover exact scale values and positivity, algebraic zero/negative inputs, two dimension-mismatch rejections, coherent quantity evaluation/conversion, the source $D=8$ sign/spacing case, small diagonal/off-diagonal signs, zero action and empty matrices. Fifteen native linters report zero errors in nine declarations plus thirteen generated declarations. Source-derived native minimal-import reports support the two-import header. The public native `lintModules` API is actually executed with current linter options, no exceptions and no fixes; it reports zero style errors |
| Manifest and ownership | Thirteen manifest-reader and six ownership tests pass. The sixteen root-linked authoritative manifest documents remain the only declaration-status source. Full dossier discovery and contiguous source ownership pass at 417 dossiers and 112 owners; no entire-compendium PDF build is implied |
| Complete proof companion | The five-page companion contains five literal lemma/proof pairs and complete consistency proofs for both quantity constructions. All five final pages and both source/architecture Mermaid diagrams were visually inspected. Citations resolve, glyphs and boxes are clean; the only TeX warning is the expected disabled shell-escape capability warning, with no EPS conversion requested |
| Unit-consistent case exposition | The pending box contract now explicitly distinguishes numerical $E_0$ and $L^2$ coordinates from physical tolerances/observables, separates the normalized position bound from its physical $L^2$ bound, and distinguishes dimensionless nodal amplitudes from the physical $\sqrt{Lh}$ sampling factor. These are contract clarifications and open sampling/tolerance obligations, not additional Lean results. All 88 current case/mirror math fragments compile in a three-page sheet and were visually inspected; the thirteen local proof rows and numerical case inputs remain |
| Preservation and hygiene | Against the 984-file pre-slice inventory, thirteen scoped existing files are edited, 971 existing files are byte/mode-preserved and five files are added, giving 989 visible files. The five earlier pending documents outside this slice remain untouched. No deletion, mode, staged, generated/private-state, package-root or global-queue change is introduced; introduced links and changed Markdown paragraph formatting are checked |

Native source/API identity and the finite-source adaptation are recorded in [`AUD-SRC-067`](source-library-provenance.md#aud-src-067), preserving the earlier owner-TeX observation `AUD-SRC-066`. The complete companion is [`PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex`](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex). Its local bibliography is public-code citation display metadata, not a canonical References identity decision or completed external-book reading.

Private receipts are `/private/tmp/projectkoios-piab1d-units.8ttd_34d/integration/`: scoped before-bytes and baseline, source/dependency identities, prototype/development and retained failure diagnostics, exact execution records, affected build, final audit, focused reports, metadata tests, lint/import/style evidence, final PDF and page images, both diagrams, math-fragment sheet, preservation/link checks and author review. Affected-build SHA-256 is `bc9a2cd2a43fc1e4ec3a70a357dfb8fb9f389c6ab7d774dab47f9d59eb571459`; focused nine-report SHA-256 is `3e524be80432b0d5523d941e8fe5401c3666d35e65ce09515cd074e848b17b25`; final PDF SHA-256 is `c7295544cbf3470f0dee5a52c541111a8a91f22024a4b489d53232d919cf13ff`. Exact final-audit and inventory hashes are retained with the private completion receipt.

Bounded AI-assisted author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The inherited warnings are `SAFE_TO_DEFER`: the affected build retains the same 23 old warnings, and the final audit retains the three old SMV control warnings plus the one replayed centered-difference warning. The historical whole-workspace style-wrapper missing-path failure remains unresolved; this public-API scoped execution does not erase it. Initial private style-driver lookup/options errors and a math-sheet escaping diagnostic are preserved, not counted as passing checks. This is not independent expert acceptance, a fresh-machine or exact-release snapshot, a bare full build, scientific validation, numerical execution, release or publication approval. The last bare repository-wide build remains `AUD-VAL-184` for its earlier 219-file tree under the unchanged toolchain/dependency identity. No staging, commit or push is performed; runtime scientific-certificate count remains zero.

<a id="aud-val-195"></a>

## `AUD-VAL-195` — Explicit finite sine basis and unit-aware energy family

Scope: the next bounded finite box slice on `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`, atop the unstaged `AUD-VAL-194` work. Two generic counting-sum lemmas and the explicit finite model binding add four constructions, twenty supporting lemmas and one principal theorem in total. Every pre-existing mathematical source, proposition, proof body, ID, package/namespace root, pin and global queue is preserved. The mechanical Audit driver gains one import and 25 named reports. Source/adaptation identity is [`AUD-SRC-068`](source-library-provenance.md#aud-src-068).

The actual prescribed sine columns, including their extra $\sqrt{2/(N+1)}$ factor, are proved orthonormal and spanning in complex finite coefficient space. Nonzero modes and explicit increasing eigenvalues are established before constructing the native basis. No final-basis, normalization, isometry or completeness package is assumed. The old natural-index phase API remains unchanged and still permits aliases. New admissible `Fin N` labels represent source modes $1,\ldots,N$; the empty basis is included. Energy-tagged levels have actual consistent unit conversion and finite-Hamiltonian eigen-equations, with strict energy order under positive length/mass/action. The real-to-complex source adaptation and algebraic zero-scale cases are explicit.

Identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. The 236-file owned Lean digest, including `ProjectKoios.lean` and using `pathlib.Path` component order, is `4a7d115258b0249f38e5ad6b60faf1f49b487d8d27ea06d9144f339255c3d42e`. Configuration SHA-256 values remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). Populated `.lake` state is reused; no dependency update, installation or cleanup is performed.

| Check | Evidence and exact limit |
|---|---|
| New-source strict gates | The generic Mathlib-only owner passes Lake `--wfail` (4,149 jobs). The model owner and 25 controls pass native `-DwarningAsError=true` in the final audit. Its ordinary targeted build passes (5,540 jobs) with only the inherited centered-difference warning. No inherited warning is suppressed or old proof edited |
| Bounded affected build | Source-derived transitive reverse imports give exactly the generic owner, model owner and `ProjectKoios.Audit`. Their explicit targeted build passes on 2026-12-13, 11:14:28Z–11:15:00Z, 9,738 jobs, retaining the same 23 old warnings in six unchanged modules; this is not a bare repository-wide build |
| Audit and axioms | `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passes on 2026-12-13, 11:15:00Z–11:16:04Z, including the new gates, old controls, pin/admission coverage and source-only vendor boundary. There are 1,868 proved rows and 1,896 unique reports: 1,884 nonempty standard-only plus twelve axiom-free. All 25 introduced reports contain exactly `propext`, `Classical.choice`, `Quot.sound`; no admission or scientific axiom is added |
| Controls and library fit | Twenty-five controls cover actual finite normalization sums, old zero/endpoint aliases, rejection of a zero-dimensional mode label, prescribed real coefficients, unit norm/nonzero modes, orthogonality/span/native reconstruction, empty basis, exact small and increasing eigenvalues, true nonzero eigenvectors, typed physical energies, zero-action collapse, consistent conversion and the $D=8$ unit-aware eigen-equation. Fifteen native linters report zero errors in two generic declarations and 23 model declarations plus 22 generated declarations. Native declaration-level minimal-import reports support the one- and five-import headers. The public native `lintModules` is actually executed with current linter options, no exceptions and no fixes, reporting zero style errors |
| Manifest and ownership | Thirteen manifest-reader and six ownership tests pass. All 25 additions have exact kinds and stable IDs; the sixteen root-linked manifest documents remain the only declaration-status authority. Full compendium discovery and contiguous ownership pass at 418 dossiers and 113 owners; no entire-compendium PDF build is implied |
| Complete proof companion | The seven-page companion supplies complete scalar-sum, phase, index/order, actual eigen-equation, normalization, complex orthogonality, finite spanning/native-column and typed energy arguments. All seven final pages, 21 citation/URL links and four module/architecture Mermaid diagrams are inspected. Final TeX has resolved citations and no glyph, box or warning diagnostics; the initial sub-point bibliography overflow was corrected without changing mathematics |
| Preservation and hygiene | Against the 989-file pre-slice inventory, fourteen scoped existing files change, 975 old files are byte/mode-preserved and six additions give 995 visible files. Earlier box-contract/Units changes outside this scope remain untouched. No deletion, mode, staged, private/generated-state or owner-source change is introduced. Twenty-nine introduced links and changed single-line Markdown prose are checked; 32 introduced/changed math fragments compile and their one-page sheet is visually inspected |

The complete companion is [`PIAB1D-SINE-THM-001-finite-sine-basis.tex`](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex). Its point-of-use bibliography records native code and the bounded unpublished source chapter, not canonical References identities or accepted whole-work/external-book reading. The exact finite source family does not identify a native decreasing eigenvalue list, proper retained frame/range, runtime columns, physical constant, quadrature/physical-amplitude normalization, continuum Hilbert space, partial domain or convergence. The first-three-state retained construction remains the next local obligation; the global queue and remaining scientific tests are unchanged.

Private receipts are `/private/tmp/projectkoios-piab1d-sine.f2d2vcie/`: baseline/before-bytes and scope, retained prototype/control/driver diagnostics, actual source identities, declaration inventory, minimal-import/lint/style evidence, affected graph, exact executions/logs, named report summary, metadata/ownership checks, final PDF/pages/diagrams, link/preservation checks and bounded author review. Affected-build SHA-256 is `1bbd93bc7b64da447b70ffb35906dcc848b3cf9ddad4a45dfa1d9589f94d6370`; final Audit SHA-256 is `380238de8bb52dc3fd1130c7931ccbe30924cb345f6e3c2abc97a3985b50c1f3`; focused report SHA-256 is `ebaca1b9042b673484eb0b78d56b12317262d436bb48e6213b9b4f49c2a8e9c1`; final PDF SHA-256 is `2fd38304b9e1bdb1d40545116959799988bc543151e4e9b3b8139617013cd6cf`.

Bounded AI-assisted author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The inherited warnings remain `SAFE_TO_DEFER`: the affected build retains the same 23, while the audit repeats three old SMV control warnings and two centered-difference warning replays. The historical whole-workspace style-wrapper missing-path failure remains unresolved; this scoped native execution does not erase it. Initial private metadata invocations missing `PYTHONPATH` or the compendium workspace argument are corrected, retained diagnostics rather than passing evidence. This is not independent expert acceptance, numerical/scientific validation, a fresh-machine or exact-release snapshot, publication approval or a bare repository-wide build. The last bare full build remains `AUD-VAL-184` for its earlier 219-file tree. No staging, commit or push is performed; runtime scientific-certificate count remains zero.

<a id="aud-val-196"></a>

## `AUD-VAL-196` — Concrete three-state retention in eight box coordinates

Scope: bounded additive working-tree development on `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`, atop the 995-file `AUD-VAL-195` tree. `RetainedControl.lean` adds eight constructions, eighteen supporting lemmas and one principal theorem. The actual selected sine states determine their span, native basis, exact-range semantic frame and compatible ambient representation. Hermitian idempotence, exact projector range, parent commutation, diagonal retained/embedded compression and intrinsic state/operator pairings are derived, not supplied as endpoint fields. At zero scale the result is invariant-mode retention, not a native spectral-measure identification; projector rank three does not imply Hamiltonian rank three. Source identity and complexification/physical-scale boundaries are [`AUD-SRC-069`](source-library-provenance.md#aud-src-069).

Identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, and the unchanged `lean-toolchain`/`lake-manifest.json` identities of `AUD-VAL-195`. The 237-file owned Lean digest, including `ProjectKoios.lean` in `pathlib.Path` component order, is `15ef37675bf573c8d509136d463ac0d99f01287caf8947dd014f728c9217c1a0`. No update, installation, package-root, old mathematical source, ID, proposition, proof-body or global-queue change occurs; populated `.lake` is reused.

| Check | Evidence and exact limit |
|---|---|
| Affected compilation | Transitive reverse imports give exactly the new owner and `ProjectKoios.Audit`. The explicit two-target build passes on 2026-12-13, 12:57:16Z–12:57:49Z, 9,740 jobs, retaining the same 23 inherited warnings. This is not a bare repository-wide build |
| Audit and new-code gates | Audit passes 12:57:49Z–12:59:01Z, including native `-DwarningAsError=true` on the new source and all 28 controls. Coverage is 1,887 proved rows and 1,923 unique reports: 1,911 standard-only nonempty and twelve axiom-free. All 27 introduced reports contain exactly `propext`, `Classical.choice`, `Quot.sound`; no admission or scientific axiom is added |
| Native fit and controls | Fifteen native linters report zero errors in 27 declarations plus eight generated declarations. Native minimal-import evidence supports the two-import header. Public native scoped style actually executes with current options, no exceptions/fixes, and zero errors. Controls include actual state/column identity, exact rank and properness, native synthesis, Gram/projector/range facts, a nonidentity projector and discarded-state orthogonality, compatible parent/retained/intrinsic identities, zero-action collapse and rejection of the wrong matrix shape |
| Metadata and complete proof | Thirteen manifest-reader and six ownership tests pass. Full dossier discovery/contiguous ownership gives 419 dossiers and 114 owners; the sixteen authoritative manifest documents retain sole status authority. The six-page complete companion, fifteen PDF links and both module/architecture Mermaid diagrams are checked and visually inspected. Final TeX has no box/glyph/warning diagnostics; initial bibliography URL overflows are corrected without mathematical change. No whole-compendium PDF build is implied |
| Preservation | Against 995 pre-slice visible files, fourteen existing scoped edits and four additions give 999 files; 981 existing files remain byte/mode-identical. Introduced links, changed single-line Markdown prose, pins/clean dependency sources and ignored generated state are checked. Earlier source/proof/status authorities outside scope remain untouched; no staging, commit or push occurs |

The [complete companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex) proves all grouped construction and supporting statements and the principal exact-range commuting orthogonal-projector conclusion. Local source bibliography labels are display metadata, not canonical References or accepted whole-work reading. Native decreasing-list identity, real/complex residual adapters, continuum state/domain transport, runtime authentication and scientific acceptance remain open. Runtime scientific-certificate count is zero.

Private evidence is `/private/tmp/projectkoios-piab1d-retained.70yd47xn/`, including before-bytes, source identities, prototypes/retained diagnostics, exact executions, lint/import/style and report evidence, metadata tests, final PDF/pages/diagrams, preservation checks and author rereview. Affected-build SHA-256 is `4a4c29b678d5a3d73beb8c449629d8ef76f7fa123deb0977c081402bf3c5db34`; Audit SHA-256 is `ec39ffccf41645895b3cfa5eccb65d7b2d087d4337af394c96bdbefa38f3a95e`.

Bounded AI-assisted author rereview: `NO_BLOCKING_FINDINGS`; operator request: `NONE`. Inherited warnings and the documented whole-workspace style-wrapper missing-path defect remain `SAFE_TO_DEFER`; scoped success does not erase them. Initial native prototype errors and identifier-generation diagnostics, including elaborator recovery warnings, are retained failed attempts, not admissions in the validated source or passing evidence. The last bare repository-wide build remains `AUD-VAL-184` for its earlier 219-file tree; no fresh-machine, exact-release, independent expert, publication or scientific acceptance is claimed.

<a id="aud-val-197"></a>

## `AUD-VAL-197` — Actual finite rectangular PiabNd product-grid eigenbasis

Scope: user-authorized rectangular extension after the completed `AUD-VAL-196` 1D closeout, on `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`. The generic Mathlib-only product-vector leaf adds one construction and three supporting lemmas. The actual finite model adds seven constructions (including one abbreviation), thirteen supporting lemmas and one principal theorem. The parent is independently defined as the sum of coordinate-update applications of actual 1D Dirichlet matrices; product normalization, full span, eigen-equations and additive tagged energy conversion are proved. No desired eigenbasis endpoint defines the Hamiltonian. Source/design and finite-versus-continuum adaptation are [`AUD-SRC-070`](source-library-provenance.md#aud-src-070).

Identity remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, and the unchanged three configuration identities recorded in `AUD-VAL-195/196`. The 239-file owned Lean digest, including `ProjectKoios.lean` in `pathlib.Path` component order, is `bd35954da49aad021ccfb09356d2c47bfff1081cda6edb70db3b8f59e15b0aae`. Populated `.lake` is reused with no dependency update, installation, package/namespace-root change, external source mutation or global queue change.

| Check | Evidence and exact limit |
|---|---|
| Affected compilation | Source-derived transitive reverse imports give exactly the generic owner, rectangular model owner and `ProjectKoios.Audit`. Their explicit three-target build passes on 2026-12-13, 13:25:26Z–13:25:57Z, 9,744 jobs, with the same 23 inherited warnings. This is targeted evidence, not a bare repository-wide build |
| Audit and axioms | Audit passes 13:25:57Z–13:27:27Z, including generic Lake `--wfail`, native new-model/control `-DwarningAsError=true` and old relevant controls. There are 1,904 proved rows and 1,948 unique named reports: 1,935 standard-only nonempty plus thirteen axiom-free. The 25 introduced reports are 24 with exactly `propext`, `Classical.choice`, `Quot.sound` and the axiom-free `RectangularGrid` abbreviation. No admission, scientific axiom, opacity bypass, linter suppression or heartbeat change occurs |
| Controls and native fit | Twenty-five controls cover 2D/3D inventory/normalization/span/reconstruction, actual interior positions, exact energy degeneracy with orthogonal states, lexicographic energy reversal, small finite energies and actual parent action, axis/full eigen-equations, consistent conversion, empty axes/grids, zero action and dimension-mismatch rejection. Fifteen native linters report zero errors in four generic plus five generated and 21 model plus seven generated declarations. Native minimal-import evidence supports one generic and two model imports; public scoped style actually executes with current options and no exceptions/fixes, reporting zero errors |
| Manifest and complete proof | Thirteen manifest-reader and six ownership tests pass. Full compendium discovery/contiguous ownership gives 420 dossiers and 115 owners, with sixteen root-linked authoritative manifest documents unchanged as sole status authority. The complete six-page companion, fifteen checked PDF-link destinations and four module/architecture Mermaid diagrams are visually inspected. Final TeX has resolved citations and no box/glyph/warning diagnostics; no whole-compendium PDF build is implied |
| Preservation and hygiene | Against the 999-file pre-slice inventory, twelve scoped existing edits and seven additions give 1,006 visible files; 987 old files are byte/mode-preserved. The earlier 1D model, retained-state sources, proof statements/IDs and namespace roots stay unchanged. Introduced links, changed single-line Markdown prose, source-owner snapshots, all twelve clean immutable dependency sources and ignored generated state are checked; no staging, commit or push occurs |

The [complete companion](../../proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex) proves actual finite product inner-product factorization and orthonormality, division-free coordinate replacement, interior geometry, full span/native columns, actual axis-sum linear action, additive tagged energy conversion and every eigen-equation. Degeneracy is allowed; tuple labels are not an energy order or retained-sector selection rule. Algebraic empty/zero cases do not assert physical admissibility. Oblique mixed derivatives, continuum energies as finite values, native sorted spectra, retained cutoff/degeneracy rules, physical constant identity, continuum state/measure/partial-domain transport, runtime flattening/solver data and scientific acceptance remain separate. Runtime scientific-certificate count remains zero.

Private receipts are `/private/tmp/projectkoios-piabnd-rectangular.q5v6tzm6/`, including baseline/before-bytes and scope, source identities, prototype diagnostics and final production checks, exact affected/Audit logs, native axiom/lint/import/style evidence, metadata/ownership checks, final PDF/pages/diagrams, link/preservation review and author rereview. Affected-build SHA-256 is `19e7d30890a69e1b652b652f70a0668bab477923a489c20501f048ef675f4649`; Audit SHA-256 is `ea3234dfbeb40d8a995c75158de09aa21203f54bb15e41a59b81f6525263b7d5`.

Bounded AI-assisted author rereview outcome is `NO_BLOCKING_FINDINGS`; operator request is `NONE`. The inherited warnings and documented whole-workspace style-wrapper missing-path defect remain `SAFE_TO_DEFER`; scoped new-code success is not whole-dag warning-as-error or whole-workspace wrapper success. Retained prototype name/type/unused-context diagnostics are failed development attempts, not admissions in validated production. No bare whole build, fresh-machine/exact-release snapshot, independent expert, accepted whole-source reading, runtime/scientific validation or publication approval is claimed. `AUD-VAL-184` remains the earlier 219-file bare repository-wide build.

<a id="aud-val-198"></a>
## AUD-VAL-198 — Integrated same-model finite-well construction, full decomposition and retention

The receiving branch is `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`, with the authorized candidate unstaged/uncommitted and its preexisting dirty work preserved. The [source/path crosswalk](finite-well-consolidation.md) and [AUD-SRC-071](source-library-provenance.md#aud-src-071) identify exactly two adopted dirty candidate files, preserved source identities and excluded unrelated work. This fresh integrated evidence does not relabel prior isolated `AUD-VAL-194`–`197` or imply a Git merge, clean release tree, independent/human acceptance or scientific validation.

### Exact source and dependency identity

The compiled owned Lean tree has **244 files**, SHA-256 `445b1c55f46e3dcae3172ea7dcd09fda4b60a349bf248dc2bd867d9c8c7e40b5` under the documented sorted relative-path/file-hash convention, including `ProjectKoios.lean`. Lean is 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, arm64 macOS; Lake is `5.0.0-src+611c117`. The source identity is bound to unchanged `lean-toolchain` SHA-256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` SHA-256 `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` and `lake-manifest.json` SHA-256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve external source checkouts remain clean at their immutable manifest revisions; ignored generated state is excluded. No dependency update, installation, cache deletion or rematerialization is performed.

### Repository-wide and affected validation, separately

A bare repository-wide build is required here because namespace roots/import ownership and a shared stencil path change. `LEAN_NUM_THREADS=1 lake --no-cache build` passed **9,795 jobs**, 2026-12-13T15:07:39.149430+00:00–2026-12-13T15:08:09.355688+00:00, log SHA-256 `ae5b3185e35f940cdd858625f7ff11d4cb739efc83a6d4f4a55136709ec165f1`. This is new whole-build evidence for that exact 244-file owned Lean tree, not the earlier 219-file `AUD-VAL-184` build or a frozen publication snapshot. The populated `.lake` state is reused. The same 23 inherited warnings remain, including the unchanged centered-stencil proof now at its consolidated path; no warning suppression or inherited-warning cleanup is hidden in this migration.

The source-derived **21-target affected cone** separately passed **9,784 jobs**, 2026-12-13T15:08:09.356701+00:00–2026-12-13T15:08:16.613227+00:00, log SHA-256 `e43b6b530d64dd58d31d7096e4802d49bde627128c39b9986f4b0f19f157be30`. It includes the actual relocated modules, changed roots, shared centered-stencil consumers and central Audit. Fresh `scripts/audit.sh` passed 2026-12-13T15:08:16.613905+00:00–2026-12-13T15:09:55.833205+00:00, log SHA-256 `d00ea67593ae8f0edb4e442920240764d3ac5fcf86cfe5d1cf78eb21af646a2c`. Native warning-as-error compilation covers the introduced/changed finite model sources and the five controls suites; the new construction/spectral suite has **31 controls**, alongside the preserved 96 Units/sine/retained/product controls. Known unrelated SMV control warnings remain separately visible; dependency-wide warning-as-error is not claimed clean.

### Trust, declaration and documentation coverage

Coverage is **1,938 proved theorem/lemma manifest rows** and **2,008 unique named axiom reports**: **1,992 nonempty standard-only reports** and **16 axiom-free reports**. The 60 newly reported declarations comprise 28 preserved adopted declarations plus 32 new constructions/correspondences, including 34 proved results. Their reports are 57 standard-only and three axiom-free constructions; the standard set is exactly the permitted `propext`, `Classical.choice`, `Quot.sound` set or a subset; no new admission or scientific axiom is introduced. Private supporting proofs are included transitively through their reported public consumers. Every prior 2,727 manifest ID/name/kind/status entry is preserved, and 152 relocated/adopted declaration signature/body source blocks are checked for unchanged tokens with their namespace/context declarations retained; no unsupported binary-identity claim across relocated module metadata is made.

The fifteen native declaration linters report zero errors across the twelve finite mathematical owners and two generic helpers (198 declarations plus 153 automatically generated declarations). The generic helper proof bodies are unchanged; only their documentary consumer locators are corrected, and the legacy extension file is byte-preserved. Executed public scoped style checks cover the actual finite sources, changed roots/shared consumer and five suites with no exceptions/fixes; seven source-context copies run native per-declaration minimal-import diagnostics. The single redundant inherited ENNReal import is removed without changing a proof. Nineteen manifest/ownership Python tests pass; pin/vendor checks, admission scan, introduced-link review, single-line Markdown formatting, math-fragment rendering and generated-state/index checks pass. Full compendium ownership discovery finds **422 dossiers and 116 owners**, using sixteen authoritative manifest documents. This is ownership/metadata coverage, not compilation of the whole compendium PDF.

Seven affected companions are compiled with no final warning/box/glyph/citation diagnostic; all 38 pages and 94 PDF links are visually/structurally inspected, including the new complete same-operator 1D and product reconstruction proofs and the retained same-full-U binding. Twenty-two actual source/affected-architecture Mermaid diagrams are rendered and visually inspected. Previous failed root parsing, a literal-path transport overmatch in one manifest/report name, TeX line/box diagnostics and private metadata-parser/serialization diagnostics are retained; deterministic corrections are applied and rereviewed before this result. No prior proposition or proof is weakened to repair them.

### Limits and receipt

The exact adopted SI scalar action is explicitly identified, not authenticated as a runtime word or upgraded to a new coherent constant. Full square decomposition and proper selected-column reduction are distinct; tuple labels are not energy order and no higher-dimensional degeneracy-cut rule is supplied. Continuum realization/domain/state/measure/sampling transport, native sorted-spectrum correspondence, residual adapters, numerical tolerances, actual runtime data and scientific acceptance remain separate. Runtime scientific-certificate count remains zero.

The private packet is `/private/tmp/projectkoios-isw-consolidation.9p6p__03/`, including source snapshots, scope/moves, fresh build/audit identity and execution logs, declaration preservation, controls, lints/import/style checks, complete companion renders, link/math checks, review and final preservation receipts. AI author rereview is `NO_BLOCKING_FINDINGS`, operator request `NONE`; it is not independent or human acceptance. The other worktree remains unmodified by this operation. No stage, commit, push, release or publication is performed.

<a id="aud-val-199"></a>
## AUD-VAL-199 — Bounded construction/eigenbasis proof-structure refactor

The authorized first pass removes the construction layer's transitive local spectral dependency and shares the substantive intrinsic-eigenbasis-to-matrix argument between the actual 1D and rectangular reconstruction proofs. [AUD-SRC-072](source-library-provenance.md#aud-src-072) records local/pinned-source identity and the eight preserved declaration movements. This does not implement the deferred dynamics split or a generic retained-selector framework. Existing declaration names, IDs and propositions remain attached unchanged; no source claim, physical parent or prescribed mode family is replaced.

### Exact descendant source and unchanged dependencies

The receiving checkout remains `/Users/eugene/repos/projectkoios-formal`, branch `v2/physlib-units`, HEAD/main `21b2599fb65dc175fd586e8275839ca49935e144`, with empty index and preexisting dirty work preserved. The 1,021-file baseline matches the prior completed inventory byte-for-byte and mode-for-mode before this pass. The descendant owned Lean source has **245 files**, SHA-256 `feaf70c54c7e8430896996564429a39dfbf53f7ec8725d22e580c8c04bd7d891` under the same sorted relative-path/file-hash convention, including `ProjectKoios.lean`. This is working-tree evidence, not a committed/frozen release identity.

Lean remains **4.36.0**, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, arm64 macOS; Lake remains `5.0.0-src+611c117`. Unchanged `lean-toolchain` SHA-256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` is `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`, and `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve external source checkouts remain clean at immutable manifest revisions, ignored generated state excluded; no dependency update, installation, new worktree or cache rematerialization occurs.

### Targeted evidence and explicit whole-build reuse

The complete current owned-source import graph derives **eight changed source seeds and fifteen affected targets**, including central Audit, the actual finite subject/quantum consumer roots, scalar stencil/spectrum, Units/sine/retained layers, parameter/rectangular construction consumers and the new generic helper. `LEAN_NUM_THREADS=1 lake --no-cache build <fifteen derived targets>` passes **9,786 jobs**, 2026-12-13T19:43:12.512226+00:00–2026-12-13T19:44:27.770949+00:00, log SHA-256 `2275a32ea7d5a6964fa515d69a87d36d89df5648b22de4e4b4d805cf021c7fc1`. The same **23 inherited warnings** remain; no suppression, heartbeat change or unrelated warning cleanup occurs. Fresh `scripts/audit.sh` passes 2026-12-13T19:48:56.920974+00:00–2026-12-13T19:53:33.154245+00:00, log SHA-256 `7b99bb0352673e09a1f9a3122d46127653cc257951cb76fcad08b203919439b6`. Changed mathematical sources and seven bounded control suites pass their warning-as-error gates; known unrelated SMV control warnings remain visible in Audit.

No repository-wide build is rerun: dependency/toolchain/package and namespace-root files are unchanged, the new generic helper has two explicit bounded model consumers, and import coverage is fully derived. The earlier **AUD-VAL-198** whole build remains evidence only for its exact **244-file** tree `445b1c55f46e3dcae3172ea7dcd09fda4b60a349bf248dc2bd867d9c8c7e40b5`, bound to the same `lean-toolchain` and manifest hashes above. The new 245-file descendant is validated by its affected modules/Audit; the earlier receipt is neither replayed nor described as a full build of this descendant. This is not a release/publication snapshot.

### Trust, semantic preservation and presentation

Coverage is **1,943 proved theorem/lemma rows and 2,013 unique named axiom reports**, comprising **1,997 nonempty standard-only reports and 16 axiom-free reports**. Each of the five new supporting lemmas reports exactly `propext`, `Classical.choice`, `Quot.sound`; no new admission, scientific axiom, native-decision or opacity bypass is introduced. All **2,787 prior manifest ID/name/kind/status rows** remain unchanged. A whole-source comparison checks **2,724 parsed prior declaration signature/body blocks**: 2,720 are unchanged, while the four intentionally refactored matrix intertwining/reconstruction proofs retain their exact statement tokens. The eight moved declaration blocks are byte-preserved with the same semantic namespace/binders and required scope; no binary-identity claim across module metadata is made.

The actual intrinsic normalized-state equations precede coordinate representation. Three generic native-basis lemmas derive diagonal coordinates, intertwining and reconstruction, rather than merely wrapping the final multiplication. They import only Mathlib and are consumed by both physical spectral owners. Source-graph closures and a compiled construction-only import control exclude local modes/eigenbasis/spectral endpoints and the entire legacy twisted-cycle/Dirichlet-mode/exponential-mode chain from construction, parameter binding and rectangular construction, while keeping Hermiticity available. Final dependency rereview caught that residual transitive import; three unchanged scalar comparison declarations move downstream to remove it rather than merely excluding a file named Spectrum. **142 bounded model/generic/construction controls** pass: the preserved 96 model controls, 33 same-parent spectral controls, nine generic basis controls and four construction controls. They cover repeated nonreal generic levels, empty/zero cases, wrong shape and actual finite parents without inferring physical complex energies, energy sorting or a retained cutoff.

Fifteen native declaration linters report zero errors across the seven changed mathematical owners (**103 declarations plus 70 generated declarations**). Executed public scoped style checks have no exception/fix; nine real-context copies run native per-declaration minimal-import diagnostics. All nineteen manifest/ownership Python tests and pin/vendor checks pass. Complete compendium ownership discovery remains **422 dossiers, 116 owners and sixteen authoritative manifest documents**; this is not a whole-compendium PDF build.

Both changed full reconstruction companions compile without final TeX warnings/boxes/glyph/citation diagnostics. Their **ten pages and 28 PDF links** are actually inspected, including the intrinsic action, complete shared coordinate argument, unchanged reconstruction propositions and full-versus-proper-retained distinction. Sixteen actual source/architecture/README Mermaid diagrams are rendered and visually inspected. Introduced local links, single-line Markdown prose, changed mathematics and generated-state/preservation checks are recorded with the final packet. Earlier prototype coercion/open-scope, unused-simp, concrete complex-control and private metadata-parser diagnostics are retained rather than hidden. An Audit invocation exceeded its 300-second tool window and was interrupted; its partial log is retained separately from the completed retry recorded above. The final mathematics does not weaken a prior statement to repair a diagnostic.

### Limits and receipt

The private packet is `/private/tmp/projectkoios-isw-proof-structure.hvooxipl/`, with the exact baseline/source inventory, library hashes, import boundaries/affected graph, strict/Audit/linter/import/style/test logs, declaration preservation, complete rendered companions/diagrams, source-preserving document checks and author rereview. Technical author outcome is `NO_BLOCKING_FINDINGS`, operator request `NONE`, not independent or human acceptance. The optional dynamics split and retained-selection generalization are `SAFE_TO_DEFER`; numerical/continuum/runtime/scientific-validation obligations remain outside this structure pass. Runtime scientific-certificate count remains zero. No staging, commit, push, publication, release or external-source mutation is performed.

<a id="aud-val-200"></a>
## AUD-VAL-200 — Bounded algebraic factoring, proof reuse and declaration presentation

The authorized three improvements are: reuse established normalized sine nonvanishing/scaling for the old `mode_ne_zero` statement; factor diagonal/intertwining coordinates over ordinary algebraic bases without changing established orthonormal propositions; and clean up the seven stencil plus 29 scalar-spectrum declaration docstrings, aligning `cyclicCornerCoupling_isSymm` with its existing `lemma` ID/manifest kind. The new algebraic names are deliberately short: `Basis.matrix_diagonal` and `Basis.matrix_intertwining`. [AUD-SRC-073](source-library-provenance.md#aud-src-073) records the exact scope and pinned native APIs. No other established name, ID or proposition is changed, and the dynamics/retained-selector follow-ups remain outside scope.

### Exact tree, pins and validation scope

The checkout remains `/Users/eugene/repos/projectkoios-formal`, branch `v2/physlib-units`, HEAD/main `21b2599fb65dc175fd586e8275839ca49935e144`, with empty index and its 1,027-file dirty/untracked baseline protected. The compiled owned Lean tree has **246 files**, SHA-256 `a3724ad6ca89dba881e8008b67f3bb4ad4d758a80980d0d12fdc1f9acff375ee` using the same sorted relative-path/file-hash convention, including `ProjectKoios.lean`. Lean is 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake is `5.0.0-src+611c117`. The unchanged configuration hashes are `lean-toolchain` `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` and `lake-manifest.json` `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve external source checkouts remain clean at immutable manifest revisions, ignored generated state excluded. No update, installation, new worktree, cache deletion or owner-source mutation occurs.

The source graph derives **seven changed seeds and sixteen affected targets**, including both direct physical algebraic-basis consumers and the retained/evolution/parameter/constructor/root/Audit consumers. `LEAN_NUM_THREADS=1 lake --no-cache build <sixteen derived targets>` passes **9,788 jobs**, 2026-12-18T04:46:08.049866+00:00–2026-12-18T04:46:36.751574+00:00, log SHA-256 `bfa3a0b2cc8b25f6b7a4b127a20c4c45b405b8ae4b42bf05424fd7830e885b53`. The same 23 inherited warnings remain visible. Fresh Audit passes 2026-12-18T04:46:36.752145+00:00–2026-12-18T04:48:15.082051+00:00, log SHA-256 `cbd8d8adb878281a99ea1ea2f9f09686c6167cd960f09c7aaab0c9f04a2637de`; the changed-source and bounded-control warning-as-error gates pass, with the unrelated inherited SMV control warnings still separately visible.

No repository-wide build is rerun or claimed. Package/toolchain/root files are unchanged and the new helper has explicit bounded consumers. Prior whole-build `AUD-VAL-198` remains evidence only for its exact 244-file tree `445b1c55f46e3dcae3172ea7dcd09fda4b60a349bf248dc2bd867d9c8c7e40b5`, under the same toolchain/manifest hashes above; `AUD-VAL-199` separately identifies the 245-file parent. This 246-file descendant has fresh affected/Audit evidence, not a new whole-build or release/publication snapshot receipt.

### Mathematics, presentation and trust

The two new supporting lemmas require only commutative-semiring module structure and finite algebraic bases. The existing orthonormal statements retain their exact hypotheses/conclusions and specialize those facts; conjugate-transpose reconstruction still requires orthonormality. Both actual finite-well matrix-intertwining proofs consume the ordinary-basis lemma directly. The shorter nonzero-mode proof transfers a hypothetical zero canonical vector through the proved scaling relation to contradict established normalized sine nonvanishing, without a new trigonometric proof or scalar cancellation. Construction-only import closures remain free of all local/legacy mode-analysis modules and the algebraic helper.

All **2,792 prior manifest ID/name/kind/status rows** remain unchanged, and two new lemma rows are added. Comparison checks **2,729 parsed prior declaration source blocks**: five intentionally changed proof bodies retain their exact statement tokens, one declaration changes only the `theorem`/`lemma` presentation keyword to match its unchanged `LEM` ID and existing manifest classification, and the other 2,723 signature/body blocks are unchanged. The 36 legacy docstrings now separate mathematical meaning, stable-ID metadata and significant conventions. They explicitly distinguish sine convention from unit norm and unrestricted-index matrix equations from nonzero-eigenvector assertions. No mathematical conclusion, source assumption or established classification is relabeled.

Coverage is **1,945 proved theorem/lemma rows and 2,015 unique named axiom reports**: **1,999 nonempty standard-only and 16 axiom-free**. Each new algebraic lemma reports exactly `propext`, `Classical.choice`, `Quot.sound`. No admission, scientific axiom, heartbeat/linter suppression, native-decision or opacity bypass is introduced. **150 bounded controls** pass: 142 prior controls, seven new algebraic controls, and one direct nonzero-mode regression. The new controls include natural-number semiring scalars, empty labels and a rational basis scaled by two whose transpose is not its inverse, demonstrating why the algebraic statements do not imply unitary reconstruction.

Fifteen native linters report zero errors across six changed mathematical owners (**74 declarations plus 38 generated declarations**). Executed public scoped style is clean; six actual-context copies run per-declaration minimal-import diagnostics. Nineteen manifest/ownership Python tests, pin/vendor checks and admission coverage pass. Complete compendium ownership remains **422 dossiers, 116 owners and sixteen authoritative manifest documents**, not a whole-compendium PDF build. Both existing reconstruction dossiers retain their explanatory proof maps/reading aliases, add the two short algebraic crosswalk names and explain the algebraic/geometric dependency distinction. Their 15 pages and 31 PDF links are inspected after warning-clean compilation; both alias diagrams match their fenced Mermaid node/edge sources. Four changed/new source/architecture Mermaid schematics are also rendered and inspected. Introduced links, Markdown math/prose formatting, exact source preservation and generated-state checks are recorded in the private packet.

### Limits and receipt

The private packet is `/private/tmp/projectkoios-lean-practices.g2ldvau3/`, containing source snapshots, actual pin identity, graph/strict/Audit/linter/import/style/control evidence, legacy statement/presentation comparison, human dossier renders/crosswalks and author rereview. A cold initial prototype invocation timed out; its empty/partial log and successful retry are kept. A private concrete control needed the native basis-matrix simplification rather than premature entry expansion, and an unavailable older temporary parser was replaced by a self-contained checked source-token parser; no mathematical statement was weakened to repair tooling. Technical author review is `NO_BLOCKING_FINDINGS`, operator request `NONE`, not independent or human acceptance. No staging, commit, push, external contribution, publication or scientific validation is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-228"></a>
## AUD-VAL-228 — Conflict-aware Higham mathematics and clipping integration

This is the next operator-authorized local consolidation on `main`, base `618a9f5866be00569ed20f544817bdfb5ee00df3`. The source is the preserved dirty Higham checkout at committed base `e64189e15e2c2387b11350015b404b06cf20a669`, not a claim that its untracked additions were committed. The selected existing work is six mathematical/checker owners, three Lean control suites, the paper dossier, opt-in native-pilot sources and standalone packet-comparison tools. Four unrelated QE/Wannier90 and donor-extraction planning paths remain untouched in that checkout. No new mathematical result or runtime feature is developed during integration. [AUD-SRC-074](source-literature.md#aud-src-074) retains the bounded source observation; [AUD-HIST-007](validation-history.md#aud-hist-007) qualifies the candidate's old `AUD-VAL-194`–`199` without replacing the canonical box records. ID 228 follows the observed preserved candidate maximum 227; the gap does not confer canonical status on unmerged candidates.

### Source identity and preservation

The exact compiled tree has **252 owned Lean files**, sorted relative-path/file-hash SHA-256 `9ebed62bc1337177e57d4774116da2d6fb2d8c3748689929f2e3c6f425588a3e`. Lean remains 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake is `5.0.0-src+611c117`. The unchanged configuration hashes are `lean-toolchain` `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` and `lake-manifest.json` `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve immutable dependency source checkouts remain clean, ignored generated state excluded. No install, update, new worktree or dependency-source mutation occurs.

Three new-to-main generic owners align prospectively from the candidate's uncommitted `Mathematics/ForMathlib/Analysis/` paths into `Mathematics/Analysis/`, without moving any established legacy module or changing a semantic namespace, declaration ID, proposition or proof body. Six-owner noncomment-code comparison preserves the complete supplied mathematics/checker implementation except those explicit import paths; declaration metadata and module summaries are clarified. The final paper-source schematic also explicitly shows that the factor-two comparison uses the approximation lower bound. The existing complete dossier's literal definition/theorem/lemma/proof environments are preserved, with six short reading aliases, a standalone canonical-Mermaid/TikZ proof map and an exact ten-row appendix crosswalk added for navigation.

### Completed checking and evidence reuse

The import graph derives **seven changed seeds and seven affected targets**, covering all six new owners and `ProjectKoios.Audit`. Final `LEAN_NUM_THREADS=1 lake --no-cache build <seven targets>` passes **9,784 jobs**, 2026-12-18T13:58:43.548723+00:00–2026-12-18T13:59:08.561106+00:00; log SHA-256 `cd6292508a863ec3387d6ea09c9ee27e3e0d0b92c992d3e132a661f56ce53fb0`. The recorded inherited warnings remain unsuppressed. Final exact-source named Audit replay, `lake env lean -j 1 ProjectKoios/Audit.lean`, passes 2026-12-18T15:20:15.030993+00:00–2026-12-18T15:20:34.582584+00:00, log SHA-256 `96bd525901ecbbe35c158833ee51743ff2a7917be152643c2d5ee4ca40c4aa95`; final admission/coverage checks pass.

The full `bash scripts/audit.sh` had already completed successfully on the math-identical pre-schematic tree, owned digest `778a0e817ad7813802f224da266f9483c846a553714d73021b5465e7102c73bd`, 2026-12-18T13:51:11.083771+00:00–2026-12-18T13:53:24.147098+00:00, log SHA-256 `7ebcee0ff1ea806eed205e7870c7c1060dd05a7cd323057f8b910f2a1485ed31`. Reverting only the subsequently added Mermaid edge reproduces that exact owned-tree digest; no noncomment Lean code changed. A redundant full-script retry exceeded its 900-second tool window while rechecking unchanged box suites; its partial log is retained and is not reported as passing. The final descendant instead has the complete affected build, named Audit, coverage and source/style checks above, reusing the completed full-script controls on identical mathematical code. No repository-wide build is claimed: `AUD-VAL-198` remains the earlier exact-tree whole-build receipt under the unchanged toolchain/manifest, and this is not a release/publication freeze.

Coverage is **1,959 proved theorem/lemma rows and 2,029 unique named reports**, comprising **2,012 nonempty standard-only and 17 axiom-free**. All 31 added manifest rows preserve the supplied declaration IDs/kinds/statements; the fourteen added public proofs report only the standard three axioms, except `Snapshot.parse_preserves_bytes`, which is axiom-free. Existing manifest rows and mathematical owners remain attached unchanged. The **26 selected new Lean controls** and 150 prior bounded controls pass in the completed full script. Fifteen native linters report zero errors across six owners (**62 declarations plus 55 generated declarations**); public scoped style and six actual-context minimal-import diagnostics pass. Native pilot files also typecheck without running `main` or loading a foreign library. The text-style module-path wrapper quotes the pilot's hyphenated directory incorrectly; the retained diagnostic is resolved by executing the same public linter on byte-identical private copies, without exceptions, opacity bypasses or altered checks. Nineteen manifest/ownership tests and pin/vendor checks pass.

The authored `tests/native/positive-part/clip_probe.c` had been hidden by the blanket generated-C ignore rule. Its original bytes were separately preserved, and a single-file ignore exception now includes it; no generated Lean C is adopted. Clang checks its syntax and LP64/binary64 header assumptions with warnings as errors, without linking or executing the solver. Python's four comparator unit cases, Mojo's five assertions and nine independent literal-packet Python/Mojo CLI controls pass using existing tools; maximum extent, oversized data, shape/layout errors, signed zero and nonfinite words are distinguished. Mojo is 1.2.0 (`2016d0cd`). The old scratch Rust compiler is unavailable: Rust source/history is retained, but no fresh Rust compilation or three-language comparison of old captures is claimed. Historical foreign/owner runs remain only in the qualified history; no owner calculator, foreign solve, benchmark or scientific-validation run is performed here.

The individual dossier compiles without final TeX warnings; all **four pages and fourteen PDF links** are inspected. Its six-node/six-edge rendered proof map matches canonical Mermaid, and all fifteen adopted source/architecture/task/pilot/dossier schematics are rendered and inspected. Compendium ownership is **423 dossiers, 117 owners and 22 authoritative manifest documents**, not a whole-compendium PDF build. Local links, Markdown source formatting, exact prior-source/manifest preservation, source-qualified history links and generated-state checks are recorded in the integration packet.

### Limits and receipt

The durable packet is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/higham-integration/`, with original transfer hashes, the ignored authored-C discovery, explicit module-path and audit-ID maps, exact source identity, complete/partial/final validation logs, unchanged-code transport check, controls, renders and author rereview. Technical author outcome is `NO_BLOCKING_FINDINGS` for this bounded integration, operator request `NONE`, not independent or human/source-owner acceptance. Fresh Rust replay remains `SAFE_TO_DEFER` until an existing permitted toolchain is available or a corresponding integration/release gate requires it. No original feature checkout, branch, cache or historical candidate byte is removed; no remote/push, publication or scientific claim is authorized by this record. Runtime scientific-certificate count remains zero.

<a id="aud-val-229"></a>

## `AUD-VAL-229` — Preserved Wannier-initialization and mixed-input integration

This is the operator-authorized selective consolidation on `main`, base `e2a866dcf15219a5b034752361c5062cd95362a7`, from `/Users/eugene/repos/projectkoios-formal-smv-witness`, branch `work/smv-initialization-witness`, HEAD `a52078ca45737fc9b71c47bee2d7d69889a0b88c` plus its exact preserved dirty inventory. Six existing Lean owners, four Lean control suites, six module mirrors/manifests and four complete dossiers are adopted. The two previously uncommitted generic paths align prospectively to `Mathematics/Analysis/Matrix/{Normed,PosDef}.lean`; legacy Ky Fan paths remain intact. Candidate mathematical/checker code is preserved except these explicit import paths; all prior public declaration/proof code and 2,825 manifest rows are unchanged, with 35 supplied rows added, 18 proved. The clipping checker now specializes four private complex-interpretation helpers to the shared rectangular logical-word module; its public definitions, statements and proof bodies remain unchanged.

[Source records 075–077](source-literature.md#aud-src-075) preserve the bounded source observations without claiming fresh accepted reading. [AUD-HIST-008](validation-history.md#aud-hist-008) and its qualified projection route candidate `AUD-VAL-200`–`205` and `AUD-SRC-067/068/069`; canonical box IDs are untouched. The old untracked KSD protocol hash remains unrecovered historical evidence, not rebound to current bytes. The two committed Python infrastructure/policy changes, later Python/source-reader edits, capture wrapper and unrelated weighted-spillage layout edit remain preserved outside this batch. No owner numerical call or historical returned-payload replay is performed.

### Exact source and affected checks

The exact 258-owned-Lean-file sorted path/file-hash digest is **`1f718fea58e616606cc75f59889ebb5e90176dfd0b0bc3798ccae45393a7f532`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. `lean-toolchain` SHA-256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` is `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`, and `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve immutable dependencies retain their recorded identities and clean source checkouts; populated `.lake` state is reused.

The reverse local import closure gives **nine changed seeds and twelve affected mathematical/checker targets**, excluding the separately checked mechanical Audit. `LEAN_NUM_THREADS=1 lake --no-cache build <the twelve recorded targets>` passes **6,471 jobs**, 2026-12-18T15:52:12.808795Z–15:52:35.294624Z, log SHA-256 `440a1bec32a801860bb9916127e95723625dcb8658b05560b8d21b2b2a9f0282`. The complete `LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 bash scripts/audit.sh` passes on this exact owned source, 15:56:08.747447Z–15:58:46.361615Z, log SHA-256 `788c0cfa5b3a2a30d3dc23ca28537583b69e4c2c0d1cd691fef8bc8941d80e64`. This includes the four preserved control suites, existing clipping and bounded regression controls, admission/coverage gates and named Audit. There are **1,977 proved rows / 2,047 unique reports: 2,030 standard-only and 17 axiom-free**. Each of the eighteen added proofs uses only `propext`, `Classical.choice` and `Quot.sound`. Existing SMV-control and centered-stencil warnings remain unsuppressed.

Fifteen native declaration linters report zero errors over nine changed owners, 110 declarations plus 88 generated declarations. Scoped native style passes; nine actual-context import diagnostics complete, with public-import exposure retained and visibility/transitive-normalization suggestions disclosed rather than called a zero-warning minimal-import result. Nineteen manifest/ownership unit tests and pin/vendor checks pass. The four opt-in clipping pilot files typecheck with warnings as errors under the explicit pilot module root and private output search path, without `--run`, foreign-library loading or solver execution. A preceding wrong-context `ClipCapture` invocation failed to resolve `ClipForeign`; that failed attempt remains recorded, not passing evidence.

This is affected/Audit evidence, not a new bare repository-wide build, release freeze or publication snapshot. [AUD-VAL-198](#aud-val-198) remains the separately identified earlier whole-build receipt; toolchain and dependency identities are unchanged. Only documentary edits followed the exact-source full audit, with no later owned Lean delta.

### Scope, dossiers and limits

The mixed history preserves positive contractions, not projectors; the window result is a maximum for one frozen mixed score, not coupled descent/convergence. The exact-root error estimate derives overlap positivity from the strict floor and exact square. The approximate-root bound and checker require overlap positivity independently and charge both residuals against one declared budget. Supplied-word acceptance neither authenticates physical windows/trials nor proves a floating-point algorithm or caller binding. The test-local call-replay parser checks extent, component order and fixed-budget binding only; it does not replay the earlier captured numerical return.

All literal mathematical statement/proof environments in the four new and two citation-updated dossiers are preserved. Six individual PDFs compile warning-clean; **18 pages / 64 links** and **18 source/architecture/dossier schematics** are inspected. Four human-readable alias maps match canonical fenced Mermaid and rendered TikZ, with twenty exact manifest crosswalk entries. An appendix page-break issue was corrected and its final pages reinspected. Compendium discovery is **427 dossiers / 119 owners / 28 authoritative manifest documents**, not a whole-compendium build.

The durable packet is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/wannier-initialization-integration/`, containing original hashes, path/ID maps, exact source identity, complete and failed diagnostic logs, affected closure, public-code/manifest/donor preservation checks, rendered artifacts and author rereview. Technical author outcome is `NO_BLOCKING_FINDINGS`, operator request `NONE`, for this bounded adoption only; independent/human/source-owner and scientific acceptance are not inferred. Python namespace/policy/core-pin reconciliation remains `SAFE_TO_DEFER` for a separate integration, not silently merged or waived. All original checkouts, dirty bytes, branches and caches remain; no push or destructive cleanup occurs. Runtime scientific-certificate count remains zero.

<a id="aud-val-230"></a>

## `AUD-VAL-230` — First bounded Fourier locality consolidation

The operator-authorized slice is the existing variable real character mixer and onsite relative-gauge criterion from `/Users/eugene/worktrees/projectkoios-formal-parameterized-character-mixer`, branch `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its unchanged preserved dirty inventory. Receiver is `main` over `cab1641f4295c5dfad03cbe69fbc662005311946`. Only `CharacterLocalitySeparation.lean`, the new `OnsiteLocality.lean` and their two five-case exact control suites are adopted. Candidate Lean code, prior declarations and all 2,860 prior manifest rows are unchanged; nine supplied rows are added, six proved. Source docstrings and two complete human-readable companions explain those existing propositions without adding new mathematical implementation. [AUD-SRC-078](source-library-provenance.md#aud-src-078) records internal provenance, and [AUD-HIST-009](validation-history.md#aud-hist-009) qualifies candidate validation 206/207 rather than silently making them canonical.

### Exact source and validation

The **259-owned-Lean-file** sorted path/file-hash digest is **`09e2c2b86ee5bcfe43c91170ba4f2439f86d72ded77adf3490cb21c40346698c`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 are unchanged. `lean-toolchain` SHA-256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lakefile.toml` is `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847`, and `lake-manifest.json` is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. All twelve immutable dependency identities and clean source checkouts are retained; populated `.lake` state is reused.

The reverse local import closure contains **two changed seeds and four affected targets**: the two owners, `LatticeCharacterLocalitySeparation` and `FixedSubspaceRepresentationBridge`. `LEAN_NUM_THREADS=1 lake --no-cache build <these four targets>` passes **6,221 jobs**, 2026-12-19T02:46:36.618691Z–02:46:54.252718Z, log SHA-256 `135300b4c91e13a036e3548f252ba301bbff8047c1c642c7f697888a72c586be`. The complete audit script passes on this same owned source at 02:48:25.188927Z–02:51:08.841406Z, log SHA-256 `2f9c0f875adab4fe29ddb26ed07bd86c3516b0c733ed768d2ddc4254b396bddb`, including ten preserved new controls, the existing bounded regression suites, admission/coverage checks and named Audit. Coverage is **1,983 proved rows / 2,053 unique reports: 2,036 standard-only and 17 axiom-free**. All six new proofs use only `propext`, `Classical.choice` and `Quot.sound`.

Scoped native style, nineteen manifest/ownership unit tests, pin/vendor checks and both actual-context import diagnostics complete. The latter suggest import-visibility/transitive normalization; retained candidate exposure is not called a zero-warning minimal-import result. Existing SMV-control and centered-stencil warnings remain unsuppressed. These are affected/Audit checks, not a new bare repository-wide build, release freeze or publication snapshot; [AUD-VAL-198](#aud-val-198) remains the earlier, separately identified whole-build receipt under the unchanged dependencies/toolchain.

### Inherited lint limitation

The fifteen-linter whole-owner check examines 25 declarations plus 19 generated in `CharacterLocalitySeparation` and five plus three generated in `OnsiteLocality`. The latter passes; the former reports the unchanged `finiteRankCharacterParentOperator` definition's unused `[Fintype Extra]` and `[DecidableEq Extra]` parameters. A source-identical pre-integration copy from `cab1641` reproduces exactly this finding under the same fifteen native linters (18 declarations plus 14 generated). There is no new lint finding, but the whole-owner check is **not passing** and is not described as such. Both failed logs are preserved.

This inherited API issue is `SAFE_TO_DEFER` for the bounded adoption: removing those parameters would change an established public signature, contrary to this slice's preservation boundary. Revisit with a separately reviewed API cleanup. No `nolint`, check disabling, heartbeat change or opacity bypass is introduced.

### Exposition, scope and receipt

The variable mixer preserves complex spectra as sets while producing a selected nonzero omitted coefficient under its nonvanishing and support premises. The onsite criterion is for the complete finite trivial-character mask: gauge variation within a degenerate block may leave the parent unchanged. Neither supplies physical states, metric locality, ordered bands, continuum decay, an external gauge choice or runtime authentication. The mesh/lift, compression, thermal, model-design, search/resource and later candidate records 208–227 remain outside this adoption. No owner calculation, numerical diagnostic or old captured-output replay is performed.

Two complete explanatory companions, including the variance and unitary-cancellation arguments, compile warning-clean and are inspected: **eight PDF pages / ten links**, six rendered source/architecture/dossier schematics, two canonical Mermaid/TikZ maps and eighteen exact crosswalk entries. The initial fragile URL macro in a bibliography postnote was corrected; its failed development log remains separate from final passing evidence. Compendium discovery is **429 dossiers / 121 owners / 28 authoritative manifest documents**, not a whole-compendium build. Only documentary edits followed the exact-source audit; owned Lean bytes did not change.

The durable packet is `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/fourier-locality-integration/`, with donor/baseline hashes, preservation and affected-closure checks, complete and failed diagnostic logs, qualified history, PDF/diagram inspection, exact manifest/source parity and author rereview. Technical author outcome is `NO_BLOCKING_FINDINGS` for this bounded integration, operator request `NONE`; the inherited lint issue remains disclosed. This is not independent expert, human/source-owner, scientific or publication acceptance. Original checkouts, branches, dirty bytes, caches, Python migration and unrelated candidate work remain preserved. No push or destructive cleanup is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-231"></a>

## `AUD-VAL-231` — Preserved compression/invariance integration

The authorized slice adopts three existing owners and two exact control suites from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified preserved dirty inventory, into receiver `main` over `72b98419360957af6dd175160b386e9d0c35989d`. `CompressionEigenpairs.lean` supplies lifted residual/equation and square-defect results; `CompressionFunctionalCalculus.lean` consumes the generic rectangular Hermitian intertwining lemma. Only the new generic path/import aligns prospectively from `Mathematics/ForMathlib/Analysis/Matrix/` to `Mathematics/Analysis/Matrix/`. Every supplied proposition, public name, kind, stable ID and proof body is retained. All 2,869 prior manifest rows remain unchanged; eight supplied proved rows are added in three root-linked module pages. [AUD-SRC-079](source-library-provenance.md#aud-src-079) records internal provenance; [AUD-HIST-010](validation-history.md#aud-hist-010) qualifies original records 208/209 without overwriting canonical evidence.

### Exact-source affected and named-Audit evidence

The **262-owned-Lean-file** sorted path/file-hash digest is **`e7c3a726c9413f13ad86f42fd1b3d2b6347776b09c4d74fa918944f8550c94d1`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 are unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). The twelve immutable dependency source checkouts remain clean; populated `.lake` state is reused. All 258 prior owned files outside the mechanical Audit remain byte-identical.

The three changed seeds are exactly the bounded reverse-import target set: the two compression owners and `ProjectKoios.Mathematics.Analysis.Matrix.HermitianFunctionalCalculus`; there are no additional existing local consumers outside Audit. `LEAN_NUM_THREADS=1 lake --no-cache --wfail build <these three targets>` passes **5,609 jobs**, log SHA-256 `9877d93d33185f7678709b8035b1a18e96baac56961552039161cbe55ac6c911`. Both byte-identical control suites pass individually with warnings as errors: **five exact examples** covering invariant action, a compressed equation with nonzero ambient action, square failure, a strict energy step, and failure of all-filter preservation under coupling.

The complete direct `lake env lean -j 1 ProjectKoios/Audit.lean` replay passes on the same owned source, log SHA-256 `d713869b3ba6097b30f500a241f89b440b8dc945918f8fb8e410e0fc5801acf3`. Static coverage and parsed reports agree: **1,991 proved rows / 2,061 unique reports, comprising 2,044 standard-only and 17 axiom-free**. All eight new proofs use only `propext`, `Classical.choice` and `Quot.sound`. Fifteen native linters pass over the three owners' **eight declarations plus one generated declaration**, with zero errors. Native scoped style over the three owners and two controls, thirteen manifest tests, six ownership tests, pins, vendor and source/admission/generated-state checks pass. Three actual-context import diagnostics complete with visibility/transitive-normalization suggestions; supplied public exposure is retained, not advertised as a zero-warning minimal-import result.

### Interrupted broader wrapper and reuse limits

A current `scripts/audit.sh` attempt is **interrupted by the 900-second tool limit and is not a pass**. It returned no final exit status; no process remained at inspection. Its 870,048-byte, 70-line partial log ends after the unchanged Fourier-locality build, before the new selected controls. The partial log and timeout receipt are retained as `audit-full.log` and `audit-full-timeout.json`. The selected controls and full named-axiom replay above then complete separately; no blind broad-wrapper retry or disabled check is used. Original isolated 209's historical wrapper timeout is a different event and also remains nonpassing.

Affected modules and the smallest relevant complete audit target satisfy the bounded validation gate. This is neither a complete current full-script pass nor a new bare repository-wide build, release freeze or publication snapshot. [AUD-VAL-230](#aud-val-230) remains separately identified prior full-script evidence for unchanged existing sources; [AUD-VAL-198](#aud-val-198) remains the earlier whole-build receipt under the same dependency/toolchain identity. The unrelated inherited Fourier unused-typeclass lint finding disclosed in 230 is not a new finding here; the current three-owner lint checks pass without suppression.

### Mathematical scope, companions and preservation

For $A=F^\dagger HF$ and $R=HF-FA$, the lifted equation criterion requires exact frame Gram orthonormality, not global invariance or Hermiticity, and permits the zero vector. The Hermitian square defect is $R^\dagger R$, so exact square preservation detects zero leakage. The rectangular generic helper assumes two finite Hermitian matrices and exact intertwining over one `RCLike` field, with no isometry or inverse for the intertwiner. Compression preserves every real spectral function exactly when leakage is zero; the converse tests the square, not a single occupation law. Finite spectra allow a discontinuous scalar step without a global continuity premise. No physical state/window selection, chemical potential, density, numerical error budget, runtime producer identity or unbounded-domain transport follows.

Two complete new explanatory companions retain the presentation kinds and give all eight proof derivations. Both compile warning-clean; **eight PDF pages / 24 links** and **eight source/architecture/dossier schematics** are inspected. Both canonical Mermaid/TikZ maps have exact node/edge parity and **twelve manifest crosswalk entries**. Discovery is **431 dossiers / 123 owners / 31 authoritative manifest documents**, not a whole-compendium build. No owned Lean bytes change after exact-source validation; subsequent changes are documentary only.

The durable packet `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/compression-invariance-integration/` preserves incoming/baseline hashes, path/history maps, exact source identity, full and interrupted logs, affected closure, source/manifest/link/pin checks, actual PDF/diagram inspection and bounded author rereview. Technical outcome is `NO_BLOCKING_FINDINGS` for this selected adoption, operator request `NONE`; the interrupted broader wrapper and remaining candidate stacks are `SAFE_TO_DEFER`, not silently accepted. This is AI author rereview and kernel/software evidence, not independent expert, human/source-owner, scientific or publication acceptance. Original checkouts, all branches, dirty bytes and caches remain preserved. Mesh/lift, thermal, model-design, search/resource, Python/source-reader, layout/continuum and review/replay work remain separate. No owner calculation, push, destructive cleanup, dependency update or new worktree is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-232"></a>

## `AUD-VAL-232` — Preserved uniform-mesh aliasing integration

The authorized slice adopts only the existing `IntegerMeshAliasing.lean` owner and its byte-identical two-example control suite from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified dirty inventory. Receiver is `main` over `646524b2e99239a5020ef8fade0a0421a8708609`. All four names, kinds, IDs, signatures and construction/proof bodies are preserved; source documentation and one complete companion explain the existing mathematics. All 2,877 prior manifest rows remain literal-preserved, with four supplied rows added (one construction, three proved results). [AUD-SRC-080](source-library-provenance.md#aud-src-080) records internal provenance; [AUD-HIST-011](validation-history.md#aud-hist-011) qualifies original 214 without reauthenticating its separate numerical reconstruction.

### Exact source and bounded validation

The **263-owned-Lean-file** sorted path/file-hash digest is **`401e6a9f80beb4981f81b501f290e6219ba5820bd6706e2ffadf0d344f2f05bd`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts remain clean; populated `.lake` state is reused. All 261 prior owned files outside the mechanical Audit remain byte-identical.

There is one changed seed and one affected target, `ProjectKoios.BandGauge.Fourier.Support.IntegerMeshAliasing`, with no additional existing local reverse-import consumer outside Audit. The warnings-as-errors target build passes **3,991 jobs**, log SHA-256 `593f9ba7e8b70755dd0e7415a05bb3fc601a22f55d71ee349270a95c94667ee7`. Both exact controls pass with warnings as errors: the count-six $+3/-3$ displacement pair agrees at every sample, while the zero/period-six pair differs at $1/12$.

The complete direct `lake env lean -j 1 ProjectKoios/Audit.lean` replay passes, log SHA-256 `e4e2e990fbedac72213edc5b95dd5dd54c5d5b7659c90448a3c30902359ace4c`. Coverage and parsed reports give **1,994 proved rows / 2,064 unique reports, comprising 2,047 standard-only and 17 axiom-free**. Each of the three new proofs uses exactly `propext`, `Classical.choice` and `Quot.sound`. Fifteen native linters pass over **four declarations plus nine generated declarations**, with zero errors; native scoped style over the owner/control, thirteen manifest tests, six ownership tests, pin/vendor checks and bounded source/admission/generated-state checks pass. The actual-context import diagnostic completes with a normalization suggestion; supplied public exposure is retained, not called a zero-warning import result.

This uses affected-target validation and the smallest relevant complete audit target. The broader script is not rerun here, and no complete current full-script or new bare repository-wide build is claimed. [AUD-VAL-231](#aud-val-231) retains its interrupted broader wrapper as nonpassing; [AUD-VAL-230](#aud-val-230) and [AUD-VAL-198](#aud-val-198) remain separately identified historical full-script and whole-build evidence under unchanged toolchain/dependency identity. This is not a release or publication freeze.

### Exposition and tool-startup diagnostics

The complete companion defines the positive phase and proves integer-period invariance, finite-synthesis preservation and the exact half-step witness, without changing presentation kinds. Its canonical Mermaid/TikZ map has exact node/edge parity and four exact declaration crosswalk entries. The final warning-clean PDF has **four pages / ten links**, and all **three source/architecture/dossier schematics** are inspected. Discovery is **432 dossiers / 124 owners / 32 authoritative manifest documents**, not a whole-compendium build.

The per-dossier custom-cache render attempts hit the 300- and 900-second tool limits before a final bibliography result; a custom-cache startup comparison also timed out. They are retained as interrupted/nonpassing, with the first-pass artifacts preserved. Standard Biber 2.20 starts successfully with its established default cache. Native `latexmk` with that default cache then completes on the unchanged TeX source, log SHA-256 `1c813ed1eb5714b901c175f9678ffaf54b927f879bfc968bd840a4bf1fd56a0d`, resolving the bibliography and passing the native final warning scan. No cache deletion, installation, harness change, citation suppression or TeX/Lean source workaround is used. Subsequent processing checks the completed PDF and maps without repeating compilation. No owned Lean bytes change after exact-source validation.

### Scope, preservation and review

The model uses positive phase with $2\pi$, one common positive count per axis and an unshifted uniform mesh. Period shifts supply sufficient identities, not a classification of every alias. Finite sums keep every supplied term even when representatives coincide. The off-mesh result is a scalar phase witness, not a Hermitian matrix, ordered-band or material-error counterexample. No offset/anisotropic mesh, weighted lift, shortest-distance selection, crystal/runtime ordering or interpolation bound is proved. Original 214's numerical observations remain historical only; no owner calculation, input/output replay or source-provenance repair is performed.

The durable packet `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/uniform-mesh-aliasing-integration/` preserves baseline/incoming hashes, exact identity, affected closure, complete and interrupted logs, source/manifest/link checks, actual PDF/diagram inspection, preservation checks and author rereview. Technical outcome is `NO_BLOCKING_FINDINGS` for this bounded adoption, operator request `NONE`; later stacks remain `SAFE_TO_DEFER`. This is AI author rereview and kernel/software evidence, not independent, human/source-owner, scientific, upstream or publication acceptance. Original branches, checkouts, dirty bytes/modes and caches remain preserved. No push, dependency update, new worktree or destructive cleanup is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-233"></a>

## `AUD-VAL-233` — Weighted-lift readiness and bounded integration

The operator-authorized readiness review concerns only existing `WeightedMeshLift.lean` from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified preserved dirty inventory, into receiver `main` over `b16158ac688c0f9656d37b8a429e5147819c84c2`. The unchanged source typechecks first, log SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`. Bounded inspection finds no prior manifest, controls, dossier or validation record for this candidate, so current metadata does not invent historical acceptance or a history-router ID. [AUD-SRC-081](source-library-provenance.md#aud-src-081) records the exact preserved source identity and limits.

Both public theorem names, IDs, presentation kinds, signatures and proof bodies, and the private conjugation lemma are preserved. The missing declaration/audit/test coverage is supplied as two current manifest rows, five exact validation controls and complete exposition; no new public mathematics, algorithm selecting weights/representatives, physical lift or numerical reconstruction is added. All 2,881 prior manifest rows remain literal-preserved. The first theorem needs unit real weight sums per active original term; the second independently needs an explicit bijective displacement/weight/adjoint reindexing. Normalization alone does not yield Hermiticity.

### Exact source and validation

The **264-owned-Lean-file** sorted path/file-hash digest is **`0c829c5d8c7ab6a66f3fe53cf9350befa28e6e418e6e690997a7cb083e0f3f30`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts remain clean; populated `.lake` state is reused. All 262 prior owned files outside the mechanical Audit remain byte-identical.

The changed seed and bounded affected target are solely `ProjectKoios.BandGauge.Fourier.Support.WeightedMeshLift`, with no existing local reverse-import consumer outside Audit. Its warnings-as-errors build passes **4,415 jobs**, log SHA-256 `42485382f2b32b6f17f9666048002a8ee28335c4f21018151fefe2e0e848fb1d`. Five new exact controls pass warnings-as-errors, log SHA-256 `889f19d696df35efa498a917fde54331c06578a7aa6abbe8e1af12d28ad4adf4`: balanced and signed normalized mesh lifts; a half-step failure of off-mesh equality; an arbitrary block/adjoint pair with nonnormalized negative weights and arbitrary matrix-entry indices; and rejection of a self-paired imaginary one-by-one block. These exercise supplied premises, not a lift-selection feature or a material example.

The same accepted control invocation enumerates every constant owned by the module, including private/generated ones, and checks axiom dependencies. It covers **four proved constants: two public theorems, the private phase-conjugation lemma and one generated proof constant**. The first three use the standard three axioms; the generated helper uses only `Quot.sound`. No private constant is imported as a public proof API or hidden from this trust check.

The complete direct `lake env lean -j 1 ProjectKoios/Audit.lean` replay passes, log SHA-256 `866b32d044b245b535f2ad24c5fee31cc62bd98b916c7d49de54b0508b7c7b30`. Coverage and parsed reports give **1,996 proved rows / 2,066 unique reports, comprising 2,049 standard-only and 17 axiom-free**. Both new public proofs use exactly `propext`, `Classical.choice` and `Quot.sound`. Fifteen native linters pass over **three declarations plus one generated declaration**, with zero errors; native scoped style over the owner/new control, thirteen manifest tests, six ownership tests, pins/vendor and bounded source/admission/generated-state checks pass. Actual-context import diagnostics complete with normalization suggestions, not a claimed zero-warning minimal-import result.

Initial new-control attempts failed on test-local real noncomputability, cast/definition unfolding and unused simp arguments. They remain failed logs, not passing evidence. Test-only corrections use the actual compiler goals and native simplification; no source theorem, premise, proof body, opacity setting, heartbeat budget or linter check is altered or suppressed. The final accepted controls and source lint/style evidence above are distinct from those attempts.

### Exposition, scope and reuse

The complete companion retains both theorem derivations and the private conjugation proof, with explicit signed-weight, per-original-term normalization, reindexing and entrywise-matrix conventions. Its two proof branches are drawn independently. The canonical Mermaid/TikZ map has exact node/edge parity, three manifest crosswalk entries and one honestly labeled source-local private-helper alias without a fabricated public ID. The warning-clean final PDF has **four pages / 17 links**; all **three source/architecture/dossier schematics** are inspected. Native `latexmk` uses the established default Biber cache; final layout log SHA-256 is `15e1b45bb793c07cf0c1268e78ff76e799a6b70a519e155da2880773ffeba614`. A layout-only adjustment keeps the entire declaration appendix together, and final pages are reinspected. Discovery is **433 dossiers / 125 owners / 33 authoritative manifest documents**, not a whole-compendium build. No owned Lean bytes change after exact-source validation.

The Hermiticity theorem assumes neither normalized weights, an involutive reindexing nor finite matrix-entry indices; it asserts entrywise adjoint equality and supplies no bounded/unbounded self-adjoint operator realization. No normalization-to-pairing implication, shortest-distance rule, nonnegative-weight rule, flattening, metric/crystal authentication, runtime identity or equality to a separately chosen off-mesh extension follows. No historical numerical reconstruction, source-owner input/output replay or provenance repair is performed.

This is affected-target validation plus the smallest complete relevant audit target. No broader-wrapper rerun, bare repository-wide build, release freeze or publication snapshot is claimed. [AUD-VAL-231](#aud-val-231) retains its interrupted broader wrapper as nonpassing; [AUD-VAL-230](#aud-val-230) and [AUD-VAL-198](#aud-val-198) remain separately qualified historical full-script and whole-build evidence under the unchanged toolchain/dependency identity.

The durable packet `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/weighted-mesh-lift-integration/` preserves baseline/incoming hashes, unchanged-source readiness, exact identity, complete and failed logs, closure, axiom/module enumeration, new-control review, source/manifest/link checks, actual PDF/diagram inspection, preservation and bounded author rereview. Technical outcome is `NO_BLOCKING_FINDINGS` for this adoption, operator request `NONE`; later stacks remain `SAFE_TO_DEFER`. This is AI author rereview and kernel/software evidence, not independent expert, human/source-owner, scientific, upstream or publication acceptance. All original checkouts, branches, dirty bytes/modes and caches remain preserved. No push, dependency update, new worktree or destructive cleanup is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-234"></a>

## `AUD-VAL-234` — Formal ordered-band gauge-invariance integration

The operator-authorized slice adopts only `BandSpectrum.lean` and its byte/mode-identical three-example suite from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified preserved dirty inventory, into receiver `main` over `2eb5b3641e47a0d7ed3db3cd1a612c11408bbb06`. All three names, IDs, kinds, signatures and construction/proof bodies are preserved. All 2,883 prior manifest rows remain literal-preserved; three supplied rows are added, including two proved results. Source documentation and one complete companion explain existing mathematics without new algorithms or a gauge/reference selection rule. [AUD-SRC-082](source-library-provenance.md#aud-src-082) records internal provenance; [AUD-HIST-012](validation-history.md#aud-hist-012) qualifies original 213 and its separate saved-data observations.

### Exact source and validation

The **265-owned-Lean-file** sorted path/file-hash digest is **`ebe16f60c7e4f45deaea066de5e132bc725d76911b4083b3d40fd087cd96a207`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts remain clean; populated `.lake` state is reused. All 263 prior owned files outside the mechanical Audit remain byte-identical.

The changed seed and bounded affected target are solely `ProjectKoios.CondensedMatter.Bloch.BandSpectrum`, with no existing local reverse-import consumer outside Audit. Its warnings-as-errors target build passes **5,499 jobs**, log SHA-256 `8e4288685813d7fd14eaad1ddeb0a6036d74551e737571902ac9ef59e2a108e2`. Three preserved exact controls pass warnings-as-errors: a nontrivial matrix-entry change, complete ordered-array preservation on a two-point field including a repeated level, and cancellation of plotting references 15 and -3 in a labeled difference.

The complete direct `lake env lean -j 1 ProjectKoios/Audit.lean` replay passes, log SHA-256 `4f16b3b83304cc2f2ffac6227e6d81ad13aabb4f65fe7eb7997757c4ba7048ca`. Coverage and parsed reports give **1,998 proved rows / 2,068 unique reports, comprising 2,051 standard-only and 17 axiom-free**. Both new proofs use exactly `propext`, `Classical.choice` and `Quot.sound`. Fifteen native linters pass over **three declarations plus two generated declarations**, with zero errors; native scoped style over the owner/control, thirteen manifest tests, six ownership tests, pins/vendor and bounded source/admission/generated-state checks pass. Actual-context import diagnostics complete with a normalization suggestion; supplied public exposure is retained, not called a zero-warning import result.

The complete companion defines the descending field and gives both claim-specific proofs, including characteristic-polynomial invariance, multiplicity/order and common cardinality reindexing. Its canonical Mermaid/TikZ map has exact node/edge parity, three manifest crosswalks and one explicitly native Mathlib-API entry without an invented local ID. The warning-clean PDF has **four pages / 14 links**, and all **three source/architecture/dossier schematics** are inspected. Native default-cache compilation log SHA-256 is `fc6ccc259ca659ca226235aabe9860c88116208a79d35c8fee5bdd678675c995`. Discovery is **434 dossiers / 126 owners / 34 authoritative manifest documents**, not a whole-compendium build. No owned Lean bytes change after exact-source validation.

### Formal scope and authority limits

Matrix indices are finite; the sample type needs no finiteness, topology or smoothness. Native order is descending with multiplicities, not the ascending prescribed-mode convention of the finite-well API. The full square unitary is supplied exactly, and the same represented field/samples are compared. No spectral gap, isolated level or eigenvector tracking premise is needed. Equality of complete spectra does not prove aligned operator closeness, parent fidelity, smooth crossing labels or equality of independently built interpolants. No retained projector or gauge is selected or changed by the result.

The supporting lemma subtracts one constant reference at both compared samples within each plotted field. The two fields may use different constants; this cancels in labeled differences, not in their absolute energy arrays. It neither calibrates a common physical zero nor authorizes a post-fit reference/gauge adjustment of operator or observable error budgets. Intended semantic ownership is a proposed PhyslibAlpha Bloch BandSpectrum file, not an existing upstream API, port, submission or acceptance claim.

Original 213's paired saved-data check remains qualified historical evidence only. No external owner path, saved array, input/output identity or old access permission is reread, reauthenticated, replayed, extended or repaired. No material calculation, optimization or scientific certificate follows from these symbolic controls. This uses affected-target validation plus the smallest relevant complete audit target; no broader-wrapper rerun, bare whole-repository build, release freeze or publication snapshot is claimed. Earlier full-script/whole-build evidence and the interrupted wrapper in 231 remain separately qualified, not silently inherited as current passes.

The durable packet `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/ordered-band-integration/` preserves baseline/incoming identities, exact owned source, closure, logs, qualified history, source/manifest/link checks, actual PDF/diagram inspection, original-checkout preservation and author rereview. Technical outcome is `NO_BLOCKING_FINDINGS` for this formal-only adoption, operator request `NONE`; historical saved-data authentication and later stacks are `SAFE_TO_DEFER`. This is AI author rereview and kernel/software evidence, not independent expert, human/source-owner, scientific, upstream or publication acceptance. All original checkouts, branches, dirty bytes/modes and caches remain preserved. No push, dependency update, new worktree or destructive cleanup is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-235"></a>

## `AUD-VAL-235` — Independent binary-mode grand-canonical integration

The operator-authorized slice adopts only `CondensedMatter/QuasiLocal/FermiDirac.lean`, its byte/mode-identical five-example suite and ten literal supplied manifest rows from `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus its verified preserved dirty inventory, into receiver base `059942f7db6ef8699dcd2946bbde5b8b04931549`. All eighteen source declarations retain their names, kinds, signatures and construction/proof bodies, including eight private supports. Ten public IDs remain unchanged: four constructions, two supporting lemmas and four principal theorems. All 2,886 prior manifest rows remain literal-preserved; ten supplied rows are added, six proved. [AUD-SRC-083](source-library-provenance.md#aud-src-083) records internal/native provenance; [AUD-HIST-013](validation-history.md#aud-hist-013) qualifies original 210 without adopting neighboring candidates.

### Exact-source evidence

The final **266-owned-Lean-file** sorted path/file-hash digest is **`66df23af095922485df57aad5ab21fcb78bda14d30e639ecfeb5514c997767d9`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts remain clean, with populated `.lake` reused. All 264 prior owned files outside mechanical Audit remain byte-identical.

The sole seed and bounded affected target is `ProjectKoios.CondensedMatter.QuasiLocal.FermiDirac`; no existing reverse-import consumer outside Audit is found. Its warnings-as-errors build passes **5,218 jobs**, log SHA-256 `99ff575490c644edc35a366d27687c830f20d3210e6d9d8adfdf73265648cd5a`. Five preserved controls pass warnings-as-errors: selected energy equal to chemical potential independently of the other energy; positive-temperature specialization; empty-mode partition; two-mode expected count; and the scalar sign above chemical potential at positive inverse temperature. The last is a scalar occupation control, not a new public native-state theorem. The owner bytes remain unchanged when the mechanical Audit wiring is added and the final owned digest is recorded.

Complete direct `lake env lean -j 1 ProjectKoios/Audit.lean` replay passes on final owned source, log SHA-256 `ad15223bfd972192fc7e7c44284da3a4a2a23ce0f075b6f0d744fec77ab320d4`. Coverage and parsed reports give **2,004 proved rows / 2,074 unique reports = 2,057 standard-only + 17 axiom-free**. All six new public proofs use exactly `propext`, `Classical.choice` and `Quot.sound`. A separate complete owning-module enumeration checks **33 constants / 26 propositions**, including five private source proofs and fifteen generated proof constants, against the standard-three allowlist; no private API is exposed or given an invented public ID. Fifteen native linters pass over **eighteen declarations plus fifteen generated declarations**, with zero errors; scoped native style, thirteen manifest tests, six ownership tests, pins/vendor and bounded admission/source checks pass. Actual-context imports produce a normalization suggestion, not a zero-warning import claim.

The complete companion gives the four principal proofs and both supporting proofs, including the full private configuration, binary-weight and one-altered-factor derivations. Its canonical map has **nine nodes / nine edges** with exact Mermaid/TikZ parity; all three source/architecture/dossier diagrams and the **seven-page / 19-link** PDF are inspected. Ten public crosswalks, eight explicitly private entries without public IDs and six native API entries remain distinct. Native default-cache TeX compilation is warning-clean, log SHA-256 `b81a0d27628e9179d6c60f23db663dac6d279cb8af28847cd8ea59c57ba422a9`. Discovery is **435 dossiers / 127 owners / 35 authoritative manifest documents**, not a whole-compendium build. A private setup attempt failed by serializing a Path directly; a first private graph-checker regex failed to recognize inline Mermaid labels. Both nonpassing attempts and their deterministic private-tool corrections are disclosed; neither changed mathematics, source/TeX, checks or compilation settings. No Lean validation was repeated for those corrections.

### Mathematical and authority limits

The full configuration type is `ι → Bool`, with an additive diagonal supplied Hamiltonian and number. Empty mode inventory still has one configuration, partition one and total number zero. The factorization and occupation identities hold for every real inverse temperature and chemical potential; positivity of exponential factors, not a positive-inverse-temperature premise, justifies exact cancellation. The native Gibbs state and finite product-of-sums identity are reused at their pinned revisions.

The physical-temperature bridge retains $T>0$ and Physlib's supplied positive Boltzmann constant and $1/(k_BT)$ convention. Its algebraic rewrite does not use the retained positivity guard. Total division in the underlying zero-temperature value is not a limiting thermal argument, and scalar inverse temperature zero is not interpreted as zero absolute temperature. Common energy/inverse-energy conventions are stated, not authenticated conversions. No interacting or fermionic-operator derivation, fixed-number conditioning, spin factor, momentum measure, mesh normalization or chemical-potential choice is supplied. Chemical-potential existence/uniqueness and thermal-density covariance remain separate unadopted scopes.

The durable packet `/Users/eugene/archives/projectkoios-formal/consolidation-20261218T130535Z/fermi-dirac-integration/` contains preserved incoming identities, exact source, closure, logs, private/generated axiom enumeration, qualified history, source/manifest/link checks, actual renders and author rereview. Technical outcome is `NO_BLOCKING_FINDINGS` for this bounded adoption; operator request `NONE`. Later scientific/model bindings are `SAFE_TO_DEFER`, not silently discharged. This is AI author rereview and kernel/software evidence, not independent expert, human/source-owner, scientific, upstream or publication acceptance. No external material owner/data calculation, push, dependency update, new worktree or destructive cleanup is performed. All original checkouts, branches, dirty bytes/modes and caches remain preserved. No broader-wrapper rerun or new whole-repository build is claimed; earlier completed/interrupted evidence remains qualified separately. Runtime scientific-certificate count remains zero.

<a id="aud-val-236"></a>

## `AUD-VAL-236` — Finite weighted chemical-potential integration

The authorized slice adopts only `CondensedMatter/QuasiLocal/ChemicalPotential.lean`, five byte/mode-identical controls and five literal supplied manifest rows from preserved `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus verified dirty inventory, into receiver base `190af7c5735c1409bb9ea566e15353d32c0d2f4b`. All ten source declarations retain names, kinds, signatures and proof/construction bodies. Five public IDs and five private helpers are preserved. All 2,896 earlier manifest rows remain unchanged; five rows are added, four proved. Documentation adds an explicit weight-premise edge into the range schematic, not mathematics. [AUD-SRC-084](source-library-provenance.md#aud-src-084) owns provenance; [AUD-HIST-014](validation-history.md#aud-hist-014) qualifies original 211.

### Exact-source checks

Final **267-owned-Lean-file** sorted path/file-hash digest: **`139001876ec5c862b849b76c238a9ee5bc511d4e788df3d0ea5d83f1273aa1de`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts are clean; populated `.lake` is reused. All 265 previous owned files outside mechanical Audit remain byte-identical.

The sole seed/affected target is `ProjectKoios.CondensedMatter.QuasiLocal.ChemicalPotential`, with no existing reverse consumer outside Audit. Warnings-as-errors build passes **5,220 jobs**, log SHA-256 `ee899ec78c1aa16f537b83133207ad4621c26184bcd2faa798fcf96c9b57433a`. Five unchanged controls pass warnings-as-errors: zero-weight spectator, unique positive-temperature interior target, rejection of both finite endpoints, and constant midpoint count at inverse temperature zero. Owner bytes are unchanged when mechanical Audit is wired. Complete direct named Audit passes on final owned source, log SHA-256 `5c25668776b304d4f4476e0f5220662cf703e6f9fe587ed7c1199d5cba09ad84`; coverage/parsed reports are **2,008 proved rows / 2,078 reports = 2,061 standard-only + 17 axiom-free**. All four new public proofs use exactly `propext`, `Classical.choice`, `Quot.sound`.

Complete owner enumeration checks **eleven constants / ten propositions**, including five private source proofs and one generated proof constant, against the standard-three allowlist. Fifteen native linters pass over **ten declarations plus one generated declaration**, with zero errors. Scoped native style, compiled native API types, thirteen manifest tests, six ownership tests, pins/vendor and scoped source/admission checks pass. Actual-context import normalization suggestions are disclosed; supplied imports/exposure are retained, not called a zero-warning import result.

The full companion supplies both principal and both supporting proofs and the complete private order/witness/continuity/limit arguments. Canonical Mermaid/TikZ parity is **nine nodes / ten edges**. All three diagrams and the **seven-page / 21-link** PDF are inspected, with five current public crosswalks, two reused public crosswalks, five honestly private entries and five native API entries. Final default-cache TeX compilation is warning-clean, log SHA-256 `190876dfa10bd420ea43ab400ff08842846a224595389abc56a5d4bb9fd79690`. An initial 7.89143pt diagram box warning is retained separately; reducing only horizontal node spacing from 15mm to 12mm resolves it without suppression or mathematical change. Selected render-inspection and startup-diagnostic attempts were interrupted at 180/40 seconds and are nonpassing; a bounded all-pattern ownership probe completes in 13.59 seconds before accepted inspection on unchanged source. The transient cause is not established. No harness/cache/dependency change or Lean rerun is used for these document-tool diagnostics. Discovery is **436 dossiers / 128 owners / 36 authoritative manifest documents**, not a whole-compendium build.

### Scope and remaining authority

The weighted count is a supplied finite sum, not divided by capacity. Strict increase and the open range require positive inverse temperature, nonnegative weights and positive total capacity; zero weights are allowed. An interior target supplies capacity positivity in the physical-temperature theorem. Continuity alone holds for arbitrary real inverse temperature/weights. The finite endpoints are limits in chemical potential, not attained finite values or zero-temperature limits. Native positive absolute temperature is genuinely used to obtain positive inverse temperature. The unit-weight bridge alone identifies this count with the native total-number expectation, and that bridge needs no positivity premise.

This proves real existence/uniqueness for one common chemical potential across fixed supplied energies, not an implemented root, numerical bracket-selection procedure, convergence rate, fixed-number ensemble, unit/material/mesh normalization, thermal-density covariance or runtime/scientific certificate. The prospective PhyslibAlpha QuasiLocal application is not an upstream contribution or accepted port. The durable `chemical-potential-integration/` packet under the consolidation archive records exact identities, checks, failures/diagnostics, final renders, preservation and author rereview. Outcome is `NO_BLOCKING_FINDINGS`; operator request `NONE`; later numerical/material/thermal-density work is `SAFE_TO_DEFER`. This is AI author rereview and kernel/software evidence, not independent expert, human/source-owner, scientific, upstream or publication acceptance. All original checkouts, branch names, dirty bytes/modes and caches remain preserved. No external material calculation, push, dependency update, new worktree, destructive cleanup, broader-wrapper rerun or new whole build is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-237"></a>

## `AUD-VAL-237` — Joint finite thermal-trace covariance integration

The authorized slice adopts only `CondensedMatter/Bloch/ThermalDensity.lean`, three byte/mode-identical controls and seven literal supplied manifest rows from preserved `work/parameterized-character-mixer`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144` plus verified dirty inventory, into receiver base `d26c9442c5d3d9ed9395d3c5f6f1c3b6d4fa13fb`. All seven declarations retain names, IDs, kinds, signatures and bodies; the sole code-token change maps the already-adopted HermitianFunctionalCalculus import from donor ForMathlib placement to its current semantic path. All 2,901 prior manifest rows remain literal-preserved; seven supplied rows are added, five proved. [AUD-SRC-085](source-library-provenance.md#aud-src-085) owns provenance; [AUD-HIST-015](validation-history.md#aud-hist-015) qualifies original 212, whose interrupted aggregate Audit is not a historical full replay.

### Exact-source checks

Final **268-owned-Lean-file** sorted path/file-hash digest: **`2deccadc5d87fc88d47fa44e4e020c22a5fa9da39aa9691c9b2688ad0be665a9`**. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Lake 5.0.0 remain unchanged. Configuration SHA-256s remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`). All twelve immutable dependency source checkouts are clean; populated `.lake` is reused. All 266 previous owned files outside mechanical Audit remain byte-identical.

The sole seed/affected target is `ProjectKoios.CondensedMatter.Bloch.ThermalDensity`, with no existing reverse consumer outside Audit. Its fresh warnings-as-errors build passes **5,646 jobs**, log SHA-256 `abcd381b3d8b6bff8a42b7476e4e9f16233953f27dabe1f5e1a761985683cd02`; current execution times/source identity are recorded separately from the identical historical stdout-hash string. Three unchanged controls pass warnings-as-errors: point-dependent paired swap, an unpaired rank-one-projector trace changing from one to zero, and a common finite-mesh count root. The middle control is not a finite-temperature Fermi-occupation calculation. Owner bytes remain unchanged when mechanical Audit is wired.

Complete direct named Audit passes on final owned source, log SHA-256 `531c9e6bc3d5c9388648f69859b81d42bb625d1a6e3e6fd5b7894046d88d065d`; coverage and parsed reports are **2,013 proved rows / 2,083 reports = 2,066 standard-only + 17 axiom-free**. All five new public proofs use exactly `propext`, `Classical.choice`, `Quot.sound`. Complete owner enumeration checks **ten constants / eight propositions**, including three generated proof constants, against that allowlist; there are no private source helpers. Fifteen native linters pass over **seven declarations plus three generated declarations**, with zero errors. Scoped native style, compiled native API types, thirteen manifest tests, six ownership tests, pins/vendor and scoped admission/source checks pass. Actual-context import diagnostics suggest reduction; supplied public imports are retained except the mapped path, not called minimal or zero-warning.

The full companion supplies all five proofs: functional-calculus intertwining, joint product/trace cancellation, finite real weighted summation, spectral identity count with multiplicities and the unique shared-root conjunction. Its canonical **ten-node / nine-edge** map explicitly includes nonnegative weights in the final premise and has exact Mermaid/TikZ parity. All three diagrams and the warning-clean **six-page / 15-link** PDF are inspected; seven current public crosswalks, four reused public APIs and three native entries have no invented private IDs. Default-cache TeX log SHA-256 is `a2ae2117da7fb2cb8d01c39f4e4ead0c98429121ddef56e776333ada487df5dc`. Discovery is **437 dossiers / 129 owners / 37 authoritative manifest documents**, not a whole-compendium build. No owned Lean bytes change after exact-source validation.

### Scope and authority

The one-particle spectral occupation is neither trace-one density nor the normalized Gibbs state on binary configurations. Hamiltonians are Hermitian; the complex trace lemma allows arbitrary complex observables, while the mesh definition explicitly takes a real part. Covariance/count identities allow arbitrary real inverse temperature, chemical potential and signed weights; only the shared-root theorem needs positive absolute temperature, nonnegative weights and an interior target. Capacity sums over `K × n`, repeating each fiber weight per eigenmode with multiplicity, not merely over mesh indices. No spin factor or averaging normalization is introduced. Empty algebraic carriers remain in covariance but cannot meet a positive interior-capacity premise.

Both factors undergo the same exact right conjugation on the same supplied represented fiber. Identity covariance holds for every candidate chemical potential, so the existing scalar unique root solves both count equations without a second fit. No changed projector, constructed observable/real-space embedding, independent interpolant fidelity, truncation, material normalization, numerical root, runtime authentication or scientific certificate is proved. The durable `thermal-density-integration/` packet under the consolidation archive records identities, closure, exact checks, original history, inspected renders, source/manifest/link/preservation checks and AI author rereview. Outcome is `NO_BLOCKING_FINDINGS`; operator request `NONE`; later physical/runtime bindings are `SAFE_TO_DEFER`. This is kernel/software evidence and AI author rereview, not independent expert, human/source-owner, scientific, upstream or publication acceptance. Prospective PhyslibAlpha placement is not an existing API or accepted port. All original checkout heads/statuses/dirty bytes/modes, branch names and caches remain preserved. No external material calculation, push, dependency update, new worktree, destructive cleanup, broader-wrapper rerun or new whole build is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-238"></a>

## `AUD-VAL-238` — Signature-preserving frame-coordinate source clarity

The authorized source-clarity pass changes only `ProjectKoios/BandGauge/Alignment/FiniteFrame.lean` among the 268 owned Lean files. Blanket section instances and repeated `omit` directives become declaration-local instances. The module and declaration documentation distinguish a bare matrix from a semantic state frame, Hermiticity from idempotence, and their exact finite-contraction requirements. The proof schematic separates BG003's supplied orthonormality from BG004/BG005/BG008 and explicitly supplies ambient Hermiticity to BG006. Existing names, namespaces, imports, IDs, presentation kinds and propositions are preserved; no new mathematical declaration or carrier is added.

### Exact source identity and public contract

Validation uses dirty `main` at HEAD `67450dc36f6e1f6635a177624056456e4bb89a09`, committed tree `61051f3e6da704f0ffbd7dad498c1fb682f684fe`. HEAD alone does not reconstruct the changed source. The checked 268-file owned Lean digest is `0657c2d849095385fd9fd955e835aa63f1227057db09818659268fb109fd72a7`: SHA256 of sorted UTF-8 records consisting of repository-relative path, NUL, whole-file SHA256 and newline, including `ProjectKoios.lean`. The changed module SHA256 is `711a83de97e4c9642e35f65625ffda211c07f68992c61463f58eaaae254b8934`. All other owned Lean files remain byte-identical. Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and all dependency/configuration pins are unchanged; populated `.lake` state is reused without update or rematerialization.

Before and after compilation, all **17 public constants** have equal elaborated types, universe parameters, definition/proof expressions and axiom lists after erasing only bound-variable spellings and expression metadata. Binder modalities/order, dependent expressions and constant names remain compared. A separate source-header check preserves ordinary public parameter spellings and every other header token after removing only the localized finite/equality instance binders and formatting whitespace. These checks cover six constructions, ten established theorems and the state-binding lemma, not merely the two Hermiticity examples. Four manifest rows receive description/scope clarification only (`BG-ALIGNMENT-DEF-001/003`, `BG-ALIGNMENT-THM-001/006`); every ID/name/kind/status cell, all other rows and all attached propositions remain unchanged. In particular, orthonormality is sufficient for idempotence, not asserted necessary.

### Affected validation

| Check | Result and scope |
|---|---|
| Strict changed leaf | `LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.BandGauge.Alignment.FiniteFrame` passes, 5,057 jobs; changed source has no warning |
| Computed reverse-import cone | All 27 owned targets, including Audit, pass their explicit-target build, 9,828 jobs; the 23 existing warnings in six unchanged files remain unsuppressed; this is not a strict Audit-root pass or a new repository-wide `lake build` |
| Persistent Lean clients | `tests/lean/OperatorReduction.lean` passes warnings-as-errors with five added raw-matrix controls: unrestricted abbreviation, retained-only Hermiticity, ambient-only compressed Hermiticity, equality-free sandwich identity and no-orthonormality right-unitary frame-product invariance; existing semantic-frame, empty-rank and wrong-subspace controls remain |
| Named source constants | All 17 selected construction/result reports pass; before/after axiom lists are unchanged |
| Full existing audit driver | `scripts/audit.sh` passes on the checked Lean source, 2026-12-23 17:49:04Z–17:53:49Z; source admission scan and existing controls run, with all 2,083 root named targets observed |
| Root report classification | 2,066 nonempty standard-only reports (2,044 use all three standard axioms, 22 proper subsets) and 17 axiom-free; no nonstandard axioms; manifest coverage remains 2,013 proved rows |
| Frozen-evidence regression | 500 affected Python cases pass, including 16 new immutable-source-reader cases; strict typing/lint/format pass across 37 files; five authoring schemas are byte-identical |
| Source-defined schematic | One native schematic and the exact portrait module-divider layout probe are inspected; one PDF page, legible 8.39-point diagram text, no clipping or TeX diagnostics; no whole-compendium/dossier rebuild is claimed |

Changed-leaf log SHA256: `07d647a7f0421b81cf67f0ccb8006ba702c403e41e9f28513843b828cfe2b40a`; affected-build log SHA256: `129fa1462e4f37a0e3404902144555a881e9a08723629a833206663c83faadba`; direct named-report log SHA256: `b069714c18a4d40a3cae93bf9c760b737152f2f1d77d4b3cbd691bde5c5c932c`; full audit-driver log SHA256: `89a9126b19c020e0342a2408c3aaf277fd25d081693beb7b654792f7c4a265f7`. The private packet `/private/tmp/koios-frame-source-clarity.JCFew1/` records exact before/after source, import cone, signature/proof comparisons, source and control hashes, report classification, warning limits, tests, inspection and author rereview. After the recorded Lean executions, only documentation/manifest metadata is appended or clarified; no checked Lean/control bytes change.

### Frozen authoring and authority boundary

The twelve prior authoring JSON/guide pairs and their existing TeX/Markdown output pairs remain byte-identical. Their source identities continue to cite their original immutable commits and line spans, not the current edited file. The test-only `tests/_authoring_sources.py` reads those local commit blobs without fetching or rebinding to HEAD, checking supported owner, full commit object, normalized relative path, whole-file SHA256 and inclusive bounds. Missing objects, incorrect digests and conflicting cited content fail closed. Frozen evidence validates the cited version; current Lean correctness is established separately by the compilation and audit above. Authoring models, renderers, validators, styles, dependencies, original dossiers and semantic OperatorReduction modules are unchanged.

This is kernel/software evidence for unchanged mathematical contracts plus an AI author source review, not a new theorem, independent expert review, reader/source acceptance, numerical binding, physical adequacy, upstream contribution or publication. Existing warning cleanup and broader import/module migration are deferred. No staging, commit, push, fetch, installation, external-owner mutation, new worktree, destructive cleanup, scientific run or publication is performed.

<a id="aud-val-239"></a>

## `AUD-VAL-239` — Checked frozen-window selector returns

The authorized milestone adds the `Numerics/Certificates/FrozenSelection.lean` logical-word checker and three supporting projector-trace lemmas in the existing generic matrix Ky Fan module. It captures the actual external selector's two fixed synthetic returns, rather than substituting an exact reference or implementing an eigensolver in Formal. [AUD-SRC-086](source-library-provenance.md#aud-src-086) records immutable owner identity, exact fixture/candidate hashes, the frozen pre-call plan, actual executed adapter and runtime limits. Runtime-owner repositories stay read-only. The private packet is `/private/tmp/koios-frozen-selection.6Mk3G3/`; it is engineering capture/replay evidence, not a retained publication or scientific calculation package.

### Exact source and contract

The base is dirty `main` at HEAD `67450dc36f6e1f6635a177624056456e4bb89a09`, preserving the prior 77-file working baseline except the explicitly scoped metadata updates and three frozen-test locator corrections. The exact final **269-owned-Lean-file** digest is `5e8687d131cf75e9390baf54103a6131a4890e699b068ba543b78f2067d2aecb`, using sorted UTF-8 path/NUL/file-SHA256/newline records including `ProjectKoios.lean`. The new checker SHA256 is `48db0d2863bb62f403fd1a3f7ce9f69fd533e3e0a1a9156f7c35fc1f4a53f39d`; changed Ky Fan SHA256 is `635578d2bbbab3ad071cfcdc22fa2832877f7fc115a8a0557b5e87b3e9ea2d8f`; mechanical Audit SHA256 is `9669bd1b52339903f688658fbf3b778e086756df74f92adadcbdecc7bae43711`. All other 266 owned files are byte-identical. Lean 4.36.0 / Lake `5.0.0-src+611c117`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, all twelve immutable resolved dependencies and configuration pins are unchanged. Populated `.lake` state is reused without update or rematerialization.

All seven earlier Ky Fan public types, universe parameters and axiom lists match the compiled baseline; their declaration/proof bodies are source-literal preserved. Temporary baseline compilation changes private-helper module prefixes, so canonical proof-value identity across those differing prefixes is not claimed. Three supporting `MATH-MATRIX-TRACE-LEM-*` results prove nonnegative positive-matrix trace pairing, positivity of projector/complement, and a difference-of-Grams dual upper bound. The principal new `NUMERICS-FROZEN-SELECTION-THM-001` checks an exact range projector for the actual decoded columns, their requested rank/trace, the raw Gram-defect budget, the recomputed score, and the combined selected/raw-score budget. It does not assert exact orthonormality of the raw floating-point columns. A generic final client proves that the trace-constrained projector contract covers every orthonormal coefficient frame through $Q=FF^\dagger$ and cyclic trace.

### Actual local calls and kernel replay

Python 3.14.6 / NumPy 2.5.1 perform exactly one `numpy.linalg.eigh` call through the existing selector's supplied-backend interface per authored case. No retries, altered tolerances, eigenvector replacement or output repair occur. The frozen squared raw-Gram budget is $2^{-72}$; the combined score budget is $2^{-36}$. The actual gapped selected projector attains the dual upper bound $21/8$ and equals the authored compressed reference; its raw Gram has a nonzero defect and rejects at zero Gram budget. The actual tied projector attains $9/4$; a distinct synthetic tied projector also accepts. A synthetic feasible but suboptimal gapped range rejects. The numerical eigenvalue estimates and gaps are not used as certificate witnesses.

The final shipped replay generator reads the original snapshots, verifies their identities and emits the same input/candidate words. Independent readback matches both 192-byte candidate payloads, both outer inputs and all neighbor words to the capture. Exact weights are matched to the captured weight snapshot. Twelve generated named Lean declarations pass warnings-as-errors under default heartbeat settings, including both actual acceptance/soundness claims, authored-projector equality, nonexact raw Gram, zero-budget/forged-inverse/nonfinite rejection and tied/suboptimal-range controls. All twelve report only `propext`, `Classical.choice`, `Quot.sound`. The proposal tool's diagonal-positive-Gram restriction is not a restriction of the checker theorem. None of these checks authenticates a runtime producer or proves all numerical backend behavior.

### Validation and presentation

| Check | Actual evidence |
|---|---|
| Changed mathematics/checker | Warnings-as-errors leaf builds pass (5,647 and 6,425 jobs); final audit driver recompiles the final documented source |
| Computed affected set | Six explicit owned targets, including Audit, pass on final source, 9,830 jobs; 23 existing warnings in unchanged files remain unsuppressed; this is targeted, not a new repository-wide `lake build` |
| Pure checker controls | Seventeen final examples pass warnings-as-errors, including the generic orthonormal-frame client, zero-budget acceptance, bad range/witness/weight/word rejection, distinct ties and empty carriers; the final generic client is separately replayed after the driver |
| Full existing audit driver | `scripts/audit.sh` passes, 2026-12-23 19:12:28Z–19:17:08Z, on the identical final owned Lean source; the new pure controls are integrated, while native capture remains opt-in |
| Complete reports | 2,017 proved manifest rows / 2,087 root named reports = 2,070 nonempty standard-only (2,048 all-three, 22 proper subsets) + 17 axiom-free; no nonstandard axioms or admitted markers |
| Owner enumeration | All 79 constants / 47 proposition-typed constants across the two affected mathematical owners, including private/generated declarations, satisfy the standard allowlist; this is read-only environment metadata, not a private API dependency |
| Python regression | 500 affected cases pass; strict Mypy/Ruff lint/format pass across the existing 37-file authoring surface, including the three corrected frozen-test locators; both new opt-in scripts pass Ruff lint/format, functional rendering and CLI/fail-closed controls; strict typing of those two test scripts is not claimed |
| Frozen authoring | All twelve prior JSON/guide and TeX/Markdown output pairs are exact; all five schemas, models, renderers, validators, styles, original dossiers and semantic OperatorReduction modules remain unchanged |
| Human-readable proof | One complete four-page dossier with literal statements/unboxed mathematical proofs, bibliography-backed native locators and a six-node/seven-edge alias map; all pages inspected; no TeX warnings, missing glyphs or boxes; long statement/proof page turns remain a presentation limitation |
| Schematics | Both source-defined module diagrams and exact portrait-divider probes are one page; inspected diagram text is at least 9.27 and 9.33 points; no whole-compendium render is claimed |

Final affected-build log SHA256: `299082414924af7b194739b2401656ed9fed57f17e431cb1d4a6f2e38975bc80`; completed audit-driver log SHA256: `2083621a63041cb66eccebbf38c452e2064aed6b463f1557efee3f1deaeb2d43`; twelve-claim actual-return replay SHA256: `3ecdca63b6f310eca198616e73f5be45f8252ad16cecb4fc750911ded8dc1274`. No checked owned Lean source changes after these executions; subsequent edits are documentation/metadata and Python locator controls only.

Three historical-note tests still indexed live Audit/manifest lines and failed when the legitimate import/link additions shifted those lines. They now validate their original cited Git blobs at the original spans, and separately require the named report to exist exactly once in the current Audit. No authored note, source excerpt, expected mathematical claim or test case is removed. Early oversized module diagrams and one genuine underfull footnote were corrected through scoped layout and reinspection, not suppression. An initially chosen synthetic tied counterexample coincided with the actual tied range; the kernel rejected that false inequality. The final synthetic alternate is genuinely distinct, and the original actual capture and budgets are unchanged.

Outcome is `NO_BLOCKING_FINDINGS` for this bounded checked-return milestone; operator input `NONE`. This is kernel/software evidence plus AI author rereview, not independent expert, reader/source-owner, physical or publication acceptance. General spectral-gap uniqueness, arbitrary eigensolver refinement, physical basis/window identity, coupled convergence and production delivery remain deferred. No staging, commit, push, fetch, installation, owner mutation, new worktree, destructive cleanup or publication occurs. The two local synthetic engineering calls are not production/material calculations, and the runtime scientific-certificate count remains zero.

<a id="aud-val-240"></a>

## `AUD-VAL-240` — Isolated source checkpoint and KSD-owned selector replay

The operator authorizes one source-focused checkpoint on local branch `work/frozen-window-checkpoint`, reconstructed from base `67450dc36f6e1f6635a177624056456e4bb89a09` (tree `61051f3e6da704f0ffbd7dad498c1fb682f684fe`) in `/Users/eugene/worktrees/projectkoios-formal-frozen-window-checkpoint`. The 25-path scope has fifteen existing-file changes and ten additions, combining the completed exact-frame source clarity with the selector checker, controls, proof and bounded metadata. Main's 97 dirty paths, including 72 excluded semantic-authoring/navigation paths, remain untouched. All ten earlier worktree heads/statuses remain preserved. The one additional persistent worktree provides required concurrent isolation; no preserved checkout is reset or repurposed. The actual final local commit identity is recorded by the checkpoint receipt after creation, rather than invented or encoded circularly in its own source.

### Source reconstruction and dependency identity

Every one of the **269 owned Lean files** is byte-identical to the historical KSD consumer replay inventory, aggregate SHA256 `5e8687d131cf75e9390baf54103a6131a4890e699b068ba543b78f2067d2aecb` under sorted UTF-8 path/NUL/file-SHA256/newline records including `ProjectKoios.lean`. The five-module owned forward import closure of `FrozenSelection` is present, including the modified matrix Ky Fan and unchanged complex-word/dot-product/inner-product Ky Fan foundations. No source-only omission is filled by an untracked authoring module. The checker SHA256 remains `48db0d2863bb62f403fd1a3f7ce9f69fd533e3e0a1a9156f7c35fc1f4a53f39d`; the frame and matrix Ky Fan source bytes remain those audited in `AUD-VAL-238/239`. All seven prior Ky Fan declaration bodies are literal-preserved, and the prior source-bound comparison for all seventeen frame types/proof expressions remains applicable to these identical bytes. Names, kinds, IDs and propositions are unchanged.

Lean is 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`. Committed pin-file SHA256 values remain `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` (`lean-toolchain`), `af37f36271abeccaa2d753e2b7ce5f4faf3e8855213eccd9e192ca2038833847` (`lakefile.toml`) and `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194` (`lake-manifest.json`); all twelve resolved revisions are immutable commits. Existing package source/build caches are reused without fetch, installation, update, deletion or rematerialization. Owner build output uses an independent APFS copy-on-write clone of populated main output, with different file inodes, not a mutable hardlinked root-output tree. This is clean source reconstruction with reused caches, not a cold-cache or fresh-machine build.

### Observed isolated-candidate validation

| Check | Actual result and limit |
|---|---|
| Strict three-owner build | Frame, matrix Ky Fan and selector checker pass `lake --no-cache --wfail build`, 6,431 jobs, no warnings |
| Computed affected union | All 29 explicit owned targets pass, 9,830 jobs, 2026-12-24 02:24:43Z–02:24:54Z; the same 23 warnings in six unchanged files remain visible; not a strict whole-Audit-root pass or a bare repository-wide build |
| Persistent Lean clients | Seventeen selector examples and all 38 operator-reduction examples pass native warnings-as-errors, including the five raw-matrix contract controls |
| Full existing audit driver | Passes 2026-12-24 02:26:09Z–02:30:06Z on the exact reconstructed source, with no repository-owned admitted markers; old control warning histories remain unsuppressed |
| Coverage and root reports | 2,017 proved rows and 2,087 unique named reports: 2,070 nonempty standard-only (2,048 all-three, 22 proper subsets), seventeen axiom-free; no nonstandard axiom |
| Selected public reports | All 33 construction/result targets from the frame, matrix Ky Fan and checker owners report only the standard allowlist; this is not a new private-API dependency |
| Metadata and proof ownership | The two committed manifest/compendium test modules pass nineteen cases; actual discovery resolves 438 dossiers, 130 contiguous owners, 38 authoritative manifest documents and 2,917 declaration-kind rows |
| Opt-in source tools | Both unchanged standalone scripts parse and pass their established 88-column Ruff lint/format gate; no numerical capture or generator is executed; strict typing is not claimed |
| Presentation reuse | Source-defined diagrams, complete dossier, bibliography and styles match the previously inspected `AUD-VAL-238/239` inputs byte-for-byte; no new rendering or whole-compendium build is claimed |

The 500-case semantic-authoring runs in the preceding entries remain **historical dirty-tree evidence**. Their untracked implementation, notes, source-reader helper, requirements and test modules are not promoted in this source-focused checkpoint. Nineteen committed metadata cases are freshly checked here; they are not a renamed 500-case run, successful whole Python discovery or adoption of that excluded API.

### Fresh replay of KSD's own saved output

The independent consumer input is KSD's existing local Stage 2 capture `/Users/eugene/.local/share/ksdft2effmass/outer-window-numerical-result.qWzh81/`, not Formal's separate engineering run. Its manifest SHA256 is `2a715fb790a3097c7d6efade5ad9b7e93ad4ffb83e574adf4dedc327b7f0ecad`; summary SHA256 is `a953a09cb9d744a86cbda881ec302f45d90636d21b976c57e8bfc267ed5dc1e8`. Original pre-call plan SHA256 is `8ac15af19045f98ef9100e18f7d02fa8da865497ab08accce2ce336b8e55494b`. Case receipts and unchanged original 192-byte payloads bind independently. Matching payload hashes across the two executions do not transfer producer provenance. The old private consumer receipt and all original packet/run bytes remain unchanged.

The exact `ReplayKSD.lean` SHA256 `b5911d745dfe9f5ef64512349bb0acb35fe336339d5652dfdec465816bbf7349` is freshly checked against the isolated source, 2026-12-24 02:25:24Z–02:25:46Z, with warnings-as-errors/default budgets. All 22 named claims pass with only `propext`, `Classical.choice`, `Quot.sound`. This newly executed deterministic log has SHA256 `2152b22731949024642cd4e08f624c2f4bbe85edd02e32e51ec7ee3b1b1a1b2a`, equal in bytes to the historical output; separate command/time records distinguish the new replay from copying the old log.

The client proves KSD's separate real Gram-norm and absolute raw-score bounds at $2^{-36}$ and gapped raw-frame-product error against $Q_*=B^\dagger N_uB$. It proves $L=U=s_*$ before deriving the separate score criterion from the generic combined budget, and checks the exact rational metrics against KSD's original reports. The gapped product bound is on the actual rounded $\widehat C\widehat C^\dagger$, not only auxiliary exact range $P$; tied reference comparison remains inapplicable. The historical KSD owner-session literal/hash binding review is a bounded second AI-session check, not a new kernel run or expert/scientific acceptance. No numerical producer or NumPy call occurs in this checkpoint.

Strict-leaf log SHA256: `2327a2b64d3d80f023ceb16b6c3208914cf53d7938b3565f6c59d0c4ed225802`; affected-build log SHA256: `ec151d100c8a98b96a7e55768f5c3eb042ff40bd45b1823e4338b09927c7cb93`; full audit log SHA256: `48c6c5d27c47a0b21d1dac241b7702265659a076d6389a5e89458fdb2f70762f`; selected-report log SHA256: `a2d20de28beb105f400374382b5617760bfb81b179067fbfc3c94423c75b0759`. The private checkpoint packet `/private/tmp/koios-selector-checkpoint.kvks2P/` records source/mode/ref/worktree baselines, isolated materialization, exact commands/logs, inventories, preservation checks, rereview and the final local commit identity. The readiness plan remains `/private/tmp/koios-selector-integration-plan.yNDVpx/`; neither temporary path is claimed as a retained KSD package or public archival citation.

Initial command diagnostics are retained separately: a malformed dotted module locator failed before the corrected strict build; an unrelated 80-column authoring profile flagged eighteen long lines in the two frozen standalone tools, whose existing 88-column profile was confirmed from retained diagnostics and then passed without source edits or rule suppression; the private inventory summarizer initially omitted existing noncomputable/inductive presentation kinds, then counted all 2,917 rows without changing manifest data. None is hidden or counted as passing evidence. No checked Lean/control byte changes after validation; only this append-only checkpoint record is added.

Outcome is `NO_BLOCKING_FINDINGS` for the authorized source checkpoint; operator input `NONE`. One local checkpoint commit is authorized, not a push, main merge, remote change, tag, release, KSD edit/pin change, retained evidence package, source/publication acceptance or scientific-validation claim. General solver/producer refinement, physical window identity, coupled convergence and publication eligibility remain separate. Original histories and all excluded dirty work/caches are preserved; runtime scientific-certificate count remains zero.

## `AUD-VAL-241` — Replay proposal controls and capture-record completeness

A subsequent read-only review of local checkpoint `6af285c4203f5da5debe14a69c7996626ee7f32b` found two reproducible tooling defects: historical-output-specific assertions rejected legitimate optimizer choices, and absent required capture records were not enforced. The operator authorizes their correction and deterministic regressions, not another commit or amendment. This descendant changes only the replay proposer, its README, a new native regression suite, the audit invocation and this append-only record in the existing isolated worktree. The original commit, review reproductions and `AUD-VAL-239/240` evidence remain historical and unchanged; no Lean checker, mathematical contract, theorem status, stable ID, numerical payload or pin is altered.

### Corrected producer/consumer boundary

The generated suboptimal gapped control now uses a fixed opposite-cutoff-line synthetic frame, independent of both actual candidates. Two generated examples kernel-check its exact inverse/projector/Gram equations and its $1/2$ objective deficit before its rejection claim. A distinct synthetic tied optimum still accepts; the actual tie may legitimately share the gapped optimal range. Gapped projector equality/difference, exact/nonexact raw Gram, and zero-Gram-budget acceptance/rejection are now checked observations of the supplied words, not additional conditions on otherwise valid returns. The historical nonexact gapped snapshot retains its original twelve named claims. The untrusted proposal tool's diagonal-positive-column-Gram restriction remains explicit and is not imposed on the generic Lean soundness theorem.

The input boundary requires exactly two unique named cases and the complete six-matrix inventory with fixed extents, exact integer byte counts and SHA256 identities, plus the fixed owner/fixture/basis/rank/budgets. Duplicate JSON object fields, malformed or absent records, unknown/path-like matrix labels, inconsistent extents, and changed bytes reject before emission. Decoding and word literals consume the same bounded immutable verified buffers rather than rereading files. Signed-zero words and column order are preserved. Unchecked producer diagnostics remain untrusted metadata: these checks establish byte association, not producer authentication, a general accepted package schema or physical-window identity.

### Observed validation

| Check | Actual result and limit |
|---|---|
| New deterministic native suite | Fifteen `unittest` methods pass, including malformed-record/extent/identity controls, optimized-Python validation, signed-zero literal readback and output guards; no NumPy/selector import or call |
| Complete synthetic kernel replays | Five admissible phase/tied/rounding variants each pass twelve named reports and two explicit synthetic geometry/deficit examples with warnings-as-errors and default settings; reports use only `propext`, `Classical.choice`, `Quot.sound` |
| Original review reproductions | Both previously failing full tied/phase replays now compile with twelve standard-only reports each; the original missing-candidate-record input rejects before creating output |
| Original engineering capture | Fresh generation from the untouched `AUD-VAL-239` capture and kernel replay preserve its twelve named claims; independent input/candidate word readback matches original bytes, including both 192-byte payload hashes `cfed9554e7270770aa7a2bef15105895fd9920ab5e127cc3329bfd8e61faf599` and `0ebe8961d8bb27823166f9c59189600b60728172784c064786d292d0f804ea9d` |
| Updated existing audit driver | Passes 2026-12-24 03:16:33Z–03:22:55Z, including the new ordinary-audit suite; 2,017 proved rows and 2,087 unique root reports, of which 2,070 are nonempty standard-only and seventeen axiom-free; existing warnings remain unsuppressed |
| Source, pins and static gates | All 269 owned Lean files retain aggregate SHA256 `5e8687d131cf75e9390baf54103a6131a4890e699b068ba543b78f2067d2aecb`; twelve immutable pins pass inspection; the two changed/new standalone Python files pass the established 88-column Ruff lint/format gates and `bash -n scripts/audit.sh` passes |

The source environment remains Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`, with the same `lean-toolchain` and `lake-manifest.json` hashes recorded in `AUD-VAL-240`. Populated isolated build output and pinned dependency caches are reused. This is a fresh updated audit-driver invocation for the changed tool/dispatcher surface, not a new bare repository-wide build, cold-cache build, strict whole-Python discovery or strict-typing claim. The unchanged 29-target and original 22-claim KSD replay evidence remains source-bound prior evidence; neither is relabeled as newly executed here. Original KSD inputs and all 97 dirty main-checkout files remain unchanged.

Full audit log SHA256 is `3cd02e2af6ce446d0420bacc7e6e3b23c61186c61cc32c244c4e23603a07f65b`; the newly executed original-capture replay log SHA256 is `3ecdca63b6f310eca198616e73f5be45f8252ad16cecb4fc750911ded8dc1274`. The packet `/private/tmp/koios-replay-tool-fixes.jw9mTY/` records the exact patch, source identity, original reproductions, logs, word readback, preservation guards and bounded author rereview. Initial lint diagnosed two new overlong source lines, corrected with scoped line breaks without changing the 88-column profile or suppressing a rule. No new numerical execution, original-capture mutation, scientific-validation conclusion, public delivery or retained KSD evidence package occurs.

Bounded author rereview outcome is `NO_BLOCKING_FINDINGS`; both original findings are resolved in this descendant working tree. The next protected operation is one proposed follow-up local commit of these five validated paths, requiring separate authorization; the original checkpoint is not to be amended. No staging, commit, merge, push, remote change, dependency adoption, release, publication or KSD edit is authorized by the correction request. Runtime scientific-certificate count remains zero.

## AUD-VAL-242

**2026-12-24 — inspectable, dimension-generic initialization conditions and controls.** The operator clarified that KSD needs supporting `.lean` files, not a bibliography-only correction or a paper assertion. The existing persistent Formal worktree at parent `caac171e3ce2876e43cd9c2f15b2c3e51182ff1c` now has an uncommitted ten-path proof-support change: one genuine certificate-consequence module, its parametric client, manifest and mirrored documentation, and six bounded audit/index/crosswalk updates. The new source is `ProjectKoios/Numerics/Certificates/SMVInitializationControls.lean`, SHA256 `ff758d8fac5d2337888da26fbbb49676cd5c41f3454726f0cf47940a764b2441`. This file is not part of the frozen parent commit; its exact working-source identity must not be cited as if it were committed there.

Two new constructions and eleven supporting lemmas make the full finite-word matrix predicate, rational-to-Frobenius residual meaning, positive-definite projected Gram, full projected rank, ordered input-derived Löwdin orthonormality/reconstruction, and the four conditional controls inspectable. They reuse the existing construction, positive-root identification, residual estimate and checker soundness. The controls are conditional implications, including logical empty dimensions, not matrix/witness existence claims or execution at arbitrary ranks. Supporting declarations retain `LEM` presentation; no principal theorem is promoted. The original checker, its propositions and proof bodies, the Löwdin/SMV source bindings and all concrete replay files remain unchanged.

The strict new owner build completed 6,439 jobs with reused populated caches, and eight dimension-generic clients compiled with warnings as errors. The updated ordinary `scripts/audit.sh` passed 06:31:09Z–06:36:23Z; its log SHA256 is `1319101ac4f0f251b6f4fe14304a2a117cd6605b9debd1024f16f7d151a97d57`. That invocation used new-module source SHA256 `d30701ceb63e34f133a24792869b0bf9c37d0c3407eb6618d3701107fd9b0b51`, before three comment-only line wraps. After those wraps, the exact final source above was strictly rebuilt, all eight clients recompiled, and the entire named `ProjectKoios/Audit.lean` report replayed 06:55:55Z–06:56:32Z; log SHA256 `bd007292fa3be66ee51bb3df14bf2e0ab92306a4b00359befa13fc494ce64b2c`. Final coverage is 2,028 proved lemma/theorem rows and 2,098 unique named reports: 2,081 nonempty standard-only reports and 17 axiom-free reports. All eleven new lemmas depend only on the standard `propext`, `Classical.choice`, `Quot.sound` set; no admissions or new axioms occur. The ordinary audit retains eight existing warning occurrences in this cache-dependent invocation; neither they nor the historical warning inventory are suppressed or relabeled as fixed.

Pin inspection passed for twelve immutable revisions; vendor inspection passed for twelve source files; audit coverage, shell syntax and nineteen declaration-manifest/compendium-ownership tests passed. The source-owned Mermaid proof schematic was rendered and visually inspected. An initial private proof probe diagnosed one unnecessary `simpa` and an invalid subscript-minus identifier; both were corrected before production validation. A metadata wrapper initially tried to execute the non-executable vendor checker directly; invoking its existing Python entry point resolved that wrapper error without changing its mode or bytes. This is targeted development plus the updated audit dispatcher, not a new bare repository-wide build, cold-cache build, whole Python discovery or scientific-validation run.

Lean remains 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), Lake `5.0.0-src+611c117`; `lean-toolchain` SHA256 remains `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, and `lake-manifest.json` SHA256 remains `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. The source identity, exact ten-path scope, logs, new axiom reports, proof-support map, preservation guards and bounded author rereview are retained in `/private/tmp/koios-smv-condition-support.winJoM/`. No new numerical solve, KSD write, manuscript/preview replacement, frozen evidence modification, staging, commit, merge, push, new worktree or dependency change is performed. Runtime scientific-certificate count remains zero.

<a id="aud-val-243"></a>

## `AUD-VAL-243` — Fixed-frame model comparison on the receiving tree

The receiver is `work/frozen-window-checkpoint` on `1ccaaacdc8338b15ea8a9bada7e1703960a63a37` plus the [model-comparison slice](worktree-consolidation-2026-12.md#twelfth-batch--fixed-frame-model-comparison). Lean 4.36.0 and Lake `5.0.0-src+611c117` use unchanged `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; all twelve revision pins passed inspection. The SHA256s of `NestedResidual.lean`, `OperatorModelComparison.lean` and its test client are `2e0f918ec5503110667be16e5482710cab8ef4c98c24135e48e6cee927371fbe`, `faf44b072d86ad748a93ae1c2c183d4e4ae392cf813bb78207220552fc960c5c` and `9798dff7eee407ffafa1e60702db7a0a83b6035d67f0f81886095ce67ed1a10e` respectively. Both owners built with warnings as errors (5,077 jobs with cache reuse), and the five unchanged synthetic examples passed separately with warnings as errors before any cache redirection.

The first `scripts/audit.sh` run failed before this slice: the receiver shares package storage with the dirty root, where `LeanCert/.lake` and `floatlib/.lake` are dangling symlinks. The direct named Audit replay used additional Lean search paths to the matching pinned build products. A second run of the entire dispatcher used a temporary receiver-local Lake override pointing to private copies of those two clean package checkouts with populated caches, verified at their manifest revisions. It passed with eight existing warnings and no admission markers. The temporary override was removed; the original symlinks and pin files were not repaired or replaced. This is neither an unmodified-cache dispatcher pass nor a bare repository-wide build.

Coverage is 2,037 proved manifest rows and 2,107 unique named reports, including 17 axiom-free reports. Each of the nine new proofs reports only `propext`, `Classical.choice` and `Quot.sound`. Nineteen manifest/compendium tests passed, and the standalone dossier built with bibliography resolution and no overfull boxes. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/model-comparison-integration.LtgV0p/`; direct named report SHA256 `116e2114509bba81d7115926791b811362be40502ae8509a6bd59dc85a891b4e`, passing dispatcher log SHA256 `eea1fe294d645560af8efa1d8394c0e83525db0804f5ef8c95ac29b50aa5cf8d`. No numerical rank, fit, held-out accuracy or material result was tested.

<a id="aud-val-244"></a>

## `AUD-VAL-244` — Trial whitening versus trial-space enlargement

The receiving tree is `00b438b3851ee5aa15241850d2558d7ab04cd54c` plus the [bounded whitening slice](worktree-consolidation-2026-12.md#thirteenth-batch--trial-overlap-whitening-and-enlargement). Lean `4.36.0` and Lake `5.0.0-src+611c117` use the same twelve pinned revisions as the preceding receipt: `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`. The owner SHA256 is `e83a1eb765d4cec21bccbc26327f3f74f082c86d66e0d707f72c37c2ad78c325`; its five declarations are unchanged from the donor source with SHA256 `7b42faee370c0b71e48c489ba2db68e190cc3fc0a47232addafbe0e2f48df741`. The unchanged three-example client SHA256 is `a48ea440fe83d850d4fd0e2baf31c894a9c9b3750a06a1a37d0516c09594c9ae`.

`lake --no-cache --wfail build ProjectKoios.BandGauge.Alignment.TrialOverlapWhitening` passed (5,651 jobs with cache reuse); `lake env lean -j 1 -DwarningAsError=true tests/lean/TrialOverlapWhitening.lean` passed without cache overrides. Direct `#print axioms` reports for all five declarations contain exactly `propext`, `Classical.choice` and `Quot.sound`. Static coverage passes for 2,042 proved manifest rows and 2,112 unique named reports. The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. Only that invocation redirected Lake to the two private pinned package copies described in `AUD-VAL-243` using `--packages`; both revisions and clean source states were rechecked. This is not an unmodified-cache pass or a bare repository-wide build.

Pin inspection, the nineteen manifest/compendium tests, source/manifest parity and link checks passed. The three-page standalone dossier rendered with its bibliography, no overfull boxes and no unresolved citations. Both Mermaid schematics rendered to SVG. Logs are outside the repository in `/Users/eugene/.local/share/projectkoios-formal/trial-whitening-integration.kbHprI/`; dispatcher SHA256 `c4e8b34daa1874a0f2b7ca716b17d552d72aa2e16013ca973823010913bacfab`, five-name axiom log SHA256 `492fa72b7342550cd71730480635c4e6b86bbd99b9238b605a911907ed5d82c1`. No numerical whitening or material calculation was run.

<a id="aud-val-245"></a>

## `AUD-VAL-245` — Ordered spectral budget on the model prediction range

The receiving base is `1dfe2eaf0d3fa03d542fdd9c64d90a0f169b84ea` plus the [ordered spectral budget slice](worktree-consolidation-2026-12.md#fourteenth-batch--ordered-spectral-loss-under-a-fixed-action-cap). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; the twelve revision pins passed inspection. Receiving SHA256s are `dc47156f6d8400d98dd765ea1be3849b43fd511cfe53b067479355a4e6b62bcf` for `Budget.lean`, `118c959c2209db156ddce554c77e1ec7d7a055e8917fb65768cae279d5bd983f` for `OrderedSpectralBudget.lean`, and `5f03a8e6469b6ad46d79febbdbc23c6054c9a368608547484bad0272b3d767f9` for its preserved client.

Both owners passed `lake --no-cache --wfail build` (5,533 jobs with cache reuse), and `lake env lean -j 1 -DwarningAsError=true tests/lean/OrderedSpectralBudget.lean` passed without cache overrides. Four controls cover the normalized finite-shape specialization, infeasibility below the floor, uniqueness of the prediction at the floor, and the explicit optimum in a separately reduced rank-two example. None computes the general optimum or uses material data. Seven named proofs each report exactly `propext`, `Classical.choice`, `Quot.sound`. All eleven public IDs/kinds, public section bodies, exact client bytes and scoped architecture links were checked.

Coverage passes for 2,049 proved manifest rows and 2,119 unique named reports. The full `scripts/audit.sh` dispatcher, including aggregate Audit and admission scan, passed with eight existing warnings using `--packages` for the same two private pinned cache copies as `AUD-VAL-244`, rechecked at clean matching revisions. This is not a bare full build or an unmodified-cache dispatcher pass. Nineteen manifest/compendium tests passed, the three-page dossier rendered with its bibliography and no overfull boxes or unresolved citations, and all four module/architecture diagrams rendered to SVG. Evidence directory: `/Users/eugene/.local/share/projectkoios-formal/spectral-budget-integration.nM2skw/`; dispatcher log SHA256 `0819f030e87e16ba487f5cde2560dbc84567a6b6eace8ba45ce9fac48fd22fc4`, seven-proof report SHA256 `d3bebc24418eb676c33dda7d3e508fe68ef9503c402ef280782e493a726e6e89`.

<a id="aud-val-246"></a>

## `AUD-VAL-246` — Exact Pareto interval for the tied-block example

The receiving tree is `1f09b87071fc455705c02b13f59482f72db1504d` plus the [bounded example](worktree-consolidation-2026-12.md#fifteenth-batch--exact-tradeoff-between-full-action-and-compressed-spectrum). Under Lean `4.36.0` and Lake `5.0.0-src+611c117`, `lean-toolchain` SHA256 is `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 is `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; the twelve revision pins passed inspection. The receiver's `ParetoLeakageExample.lean` owner and client match donor `AUD-VAL-220` exactly: SHA256 `9d45877f706b79099e04dec6ec719c9942db0daf7f76705d2d4edd0afddf8547` and `a19ae2436836e37350d7b8c7dfa7a78571eb7d2952b4d9d5e0db0191e8671d50`, respectively.

`lake --no-cache --wfail build ProjectKoios.BandGauge.Projection.ParetoLeakageExample` passed (5,539 jobs with cache reuse); `lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoLeakageExample.lean` passed without cache overrides. The six exact examples distinguish endpoint fits, interior efficiency, a singleton cap at the floor, the explicit intermediate minimizer, feasibility at the joint boundary versus a stricter spectral cap, and infeasibility below the action floor. The eight named public proofs report exactly `propext`, `Classical.choice`, `Quot.sound`; the direct report SHA256 is `284af5c3d0b84942dd0b7a7dde7fed5aa931be3ade826e95db460efc08f215d2`. Static coverage passes for 2,057 proved manifest rows and 2,127 unique named reports.

All nineteen public IDs were checked against their declaration kinds and dossier crosswalk. Nineteen manifest/compendium tests passed. Both Mermaid schematics rendered; the three-page standalone dossier rendered without overfull boxes or unresolved references. The ten non-receiving checkouts match their resumption inventory by HEAD, Git-visible status, and changed file bytes/modes. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/pareto-leakage-integration.PiyzZg/`. No model data, numerical solver or material calculation was used.

The full `scripts/audit.sh` dispatcher, including the named axiom replay and admission scan, exited zero with eight pre-existing warnings. For this run only, `--packages` used the two private cache copies described in `AUD-VAL-243`; the `LeanCert` and `floatlib` source trees were checked clean at their pinned revisions. Dispatcher log SHA256: `d00ca4dae4e358c44b943dd377c7cfa0c8e7c91e06768e64bab57cb3ef5e03f1`. This is not an unmodified-cache dispatcher pass or a bare repository-wide build.

<a id="aud-val-247"></a>

## `AUD-VAL-247` — Peak charge over supplied resource traces

The receiving base is `d2e941c38a8f5495a16e7252c879be69a0f044d3` plus the [bounded memory-accounting slice](worktree-consolidation-2026-12.md#sixteenth-batch--modeled-peak-memory-over-supplied-observations). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; all twelve revision pins passed inspection. The exact SHA256s are `46058e78ee10688790e147bcf13a2e9ff32703ba11d26a7270fcdb6b8ae30b40` for `PeakMemory.lean`, `b0b68954078c48418de9c804a8ab1020ebfaaaba44e2ee351d2254585af43b2c` for `MemoryUse.lean` and `47264cd275f7d0285fccae482ad1811ac156ef41ab1ad57c88d02dd74df7e50c` for `tests/lean/ParetoMemoryUse.lean`.

Both owners passed `lake --no-cache --wfail build` (1,659 jobs with cache reuse). Their five controls passed `lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoMemoryUse.lean` without cache overrides. They cover empty versus idle observations, noncoincident versus simultaneous peaks, changes in queue size with worker count fixed, two conditional strategy caps, and the worker-only counterexample. The six named public proofs report exactly `propext`, `Classical.choice`, `Quot.sound`; direct report SHA256 `4d1d9afeefa1c810b4ecf474bb253996c2eccf7254da09fe814df16fd1c3734d`. No scheduling or trace-completeness invariant was checked.

Static coverage passes for 2,063 proved manifest rows and 2,133 unique named reports. The eleven new manifest IDs, declaration kinds, links and dossier crosswalk were checked; nineteen manifest/compendium tests passed. Four Mermaid diagrams and the two-page standalone dossier rendered without generated files in the receiver source tree. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/peak-memory-integration.cL7gUN/`.

The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. The invocation used `--packages` for the two private cache copies described in `AUD-VAL-243`, with clean `LeanCert` and `floatlib` sources rechecked at their manifest revisions. Dispatcher log SHA256: `623c3dcaffb83a49f4e6330e49685652a016214de9c53c0a83a81750d49938a7`. This is neither an unmodified-cache dispatcher pass nor a bare repository-wide build. All ten non-receiving checkouts matched their resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-248"></a>

## `AUD-VAL-248` — Sequential depth-first storage from transition guards

The receiver is `1ef237161d8f53e42c6bdbb27181ea617899162f` plus the [depth-first memory slice](worktree-consolidation-2026-12.md#seventeenth-batch--sequential-depth-first-storage). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; all twelve revision pins passed inspection. The exact SHA256s are `edb79ea444e5e9956904ba761a10429896fb6bf9a6a3eb71c2f54b1138eb423c` for `DepthFirst.lean`, `ff0ab74d05da6e51e14f8ae78583a3865e0a24e404d737821087dbaf8d5be04a` for `DepthFirstMemory.lean`, and `9e91a9a7d8248357ecabda5a3592d9780176f5a623bfb8b2ec613b162b9df5b6` for the client.

Both owners passed `lake --no-cache --wfail build` (1,663 jobs with cache reuse). `lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoDepthFirstMemory.lean` passed without package overrides. The five controls attain four deferred records at depth two and branching three, exercise finish/resume/pop, reject one more descent at the depth limit, check zero pending records for unary branching and attain 56 modeled charge units. Named replay reports `propext`, `Quot.sound` for `reachable_depth_deferred_le`; `peakUnits_le_of_depthFirst` also uses `Classical.choice`. Direct report SHA256: `563ac498efbce75f512cdb7d0df3d2659361a08cf6e31da86197fb487ce7ffd3`.

Static coverage passes for 2,065 proved manifest rows and 2,135 unique named reports. All eight new IDs, declaration kinds, architecture links and dossier crosswalk entries were checked; nineteen manifest/compendium tests passed. Both owners' diagrams, both architecture diagrams and the two-page standalone dossier rendered outside the receiving tree. Local logs: `/Users/eugene/.local/share/projectkoios-formal/dfs-memory-integration.28ZfqT/`. The checks concern individually reachable model states, not a measured or necessarily chronological run.

The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. For this invocation `--packages` selected the two private cache copies described in `AUD-VAL-243`, rechecked at the clean pinned `LeanCert` and `floatlib` revisions. Dispatcher log SHA256: `f330ca59fe37d0855a0a620ef483163d60662fe77bf69541cf7c6c3af6958d45`. This is not a bare repository-wide build or an unmodified-cache dispatcher pass. The ten non-receiving checkouts matched their resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-249"></a>

## `AUD-VAL-249` — Bounded parallel handoff copies and peak charge

The receiver is `148a7ceb504dd844b093b2bbbc37d7ae469e5f9c` plus the [parallel handoff slice](worktree-consolidation-2026-12.md#eighteenth-batch--bounded-parallel-handoff-storage). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; twelve revision pins passed inspection. SHA256s are `ec1895f9044e50a2b5eaf3cfdacd33c0545fb3a79c957c5e39ec5b2afe544ddf` for `BoundedParallel.lean`, `efc8b9d4291b526a5478ece14ba68e3cb70981645f1037b390861bbe45e212d2` for `ParallelMemory.lean`, and `811826f21c6873adf8998c7f0c8deed729b8fdce91dd4094d46cfe5ecf27981b` for `tests/lean/ParetoParallelMemory.lean`.

Both owners passed `lake --no-cache --wfail build` (1,663 jobs with cache reuse). The six controls passed `lake env lean -j 1 -DwarningAsError=true tests/lean/ParetoParallelMemory.lean` without package overrides. They check copy overlap at unchanged handoff count, delivery into a reserved bundle, two occupied worker slots, rejection of dispatch into a full table, the exact 48-unit peak and rejection of the 45-unit cap. `reachable_queue_record_bounds` reports `propext`, `Quot.sound`; `peakUnits_le_of_boundedParallel` additionally reports `Classical.choice`. Direct report SHA256: `26946f652876c7f68b500767657505c1db3c6fbc347cdc6e5f48d707809182f0`.

Static coverage passes for 2,067 proved manifest rows and 2,137 unique named reports. The ten new IDs, kinds, architecture links and dossier crosswalk were checked; nineteen manifest/compendium tests passed. All four Mermaid schematics and the two-page standalone dossier rendered outside the receiver. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/bounded-handoff-integration.rSBSmw/`. The model assumes at most two simultaneously live copies per transfer; the controls are not measurements of native memory.

The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. The invocation used `--packages` for the two private cache copies described in `AUD-VAL-243`; the `LeanCert` and `floatlib` sources were rechecked clean at their pinned revisions. Dispatcher log SHA256: `82ecb537812a3fa0cac59a68bde5f0ce6aa49b57321a9a4956cfad8dfe012cd2`. This was neither a bare repository-wide build nor an unmodified-cache dispatcher pass. The ten non-receiving checkouts still matched the resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-250"></a>

## `AUD-VAL-250` — Logical work accounting across parallel handoff

The receiver is `9c2f767551e1164f1e98612e1cdefcb28c7cc5bc` plus the [ticket-ledger slice](worktree-consolidation-2026-12.md#nineteenth-batch--logical-tickets-across-parallel-handoffs). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; twelve revision pins passed inspection. Exact SHA256s are `b3b7c1bb37c2b2f9469e5998d518dc8be2d0c412f475b5b8b1c8d04b5c20c9b8` for the Lean owner and `360fe6aa4059939269cc17ceb5990127773d2bbae8c66ec90002cd527f16e922` for the client.

`lake --no-cache --wfail build ProjectKoios.Numerics.Search.ParallelWorkAccounting` passed (1,481 jobs with cache reuse), and `lake env lean -j 1 -DwarningAsError=true tests/lean/ParallelWorkAccounting.lean` passed without package overrides. Five exact examples distinguish two copies from one ticket, reject a false retirement label, construct a full retirement run with an inherited storage bound, reject resubmission of a retired ID with a new payload, and allow the original payload with a fresh ID. Each of the seven named proofs reports exactly `propext`, `Classical.choice`, `Quot.sound`; direct report SHA256 `5e4cc412c6cb4b4813dfa022978be4d1f25c11ba0cbf78411b8f9d0050bd3d87`.

Static coverage passes for 2,074 proved manifest rows and 2,144 unique named reports. All eighteen new IDs, kinds, architecture links and dossier crosswalk entries were checked; nineteen manifest/compendium tests passed. Both Mermaid schematics and the three-page standalone dossier rendered outside the receiving tree. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/ticket-ledger-integration.Zvww5q/`. The ledger prevents duplicate retirement within a freshness-guarded run; it does not force completion or authenticate a runtime effect.

The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. For this invocation `--packages` selected the two private cache copies described in `AUD-VAL-243`, rechecked at the clean pinned `LeanCert` and `floatlib` revisions. Dispatcher log SHA256: `0fef8cce51bf9e9d3a57f5806821ab7404bb11d598bcfb71df9432fbafdcaa13`. This is neither a bare repository-wide build nor an unmodified-cache dispatcher pass. The ten non-receiving checkouts matched their resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-251"></a>

## `AUD-VAL-251` — Cover refinement and fixed-cap regional enclosures

The receiver is `a74b5d564586c380b4f1e13e28afd92d92ed9fc4` plus the [cover and prune slice](worktree-consolidation-2026-12.md#twentieth-batch--cover-refinement-and-fixed-cap-pruning). Lean `4.36.0` and Lake `5.0.0-src+611c117` retain `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a` and `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; twelve revision pins passed inspection. The SHA256s of `LowerBound.lean`, `CoverRefinement.lean`, `LipschitzRegionBounds.lean` and `Certification.lean` are respectively `a56ca23469830b00c998a39a179ecbd8e924412e49ccb75ce24823d326c64ee8`, `b7868af451d4ec3703df37486ad8a77a563371baf952cf22dc9e9f1975b0a413`, `899e01d363dac3838f0c5a45f80effa907bf442c3935eec3b0a0d659c560a66a` and `ccd91f98694f8aa54e3dedb7d886cfac91022b7cc462566b8e3296a3268893e8`. The unchanged cover and Lipschitz client hashes are `d3408159bf9e9800c454360b7d1a767b9e821fa32b864adb74345400a15191a9` and `6842e5af12dc9e4eb412cd606a35ac0912f379cbed323748505a09f5ae3214e5`.

All four owners passed `lake --no-cache --wfail build` (2,639 jobs with cache reuse); both clients passed `lake env lean -j 1 -DwarningAsError=true` without package overrides. Four cover controls include an overlapping split, a prune before and after improvement, a missing-region rejection and a false zero-gap rejection. Five enclosure controls include a center outside the feasible set, an optimistic lower bound, an insufficient radius, a comparison not supporting a tighter tolerance, and a final $1/50$ guarantee under the $5/8$ squared action cap. The weaker enclosure does not disprove a tighter actual gap. The five cover-owner proofs report `propext`, `Quot.sound`; the four other public proofs additionally report `Classical.choice`. Direct report SHA256: `238b6226b65f703075d1399d25015673a2ee7ab5ef9f9840f268228df1886c2b`.

Static coverage passes for 2,083 proved manifest rows and 2,153 unique named reports. The fourteen new IDs, declaration kinds, links and dossier crosswalk were checked; nineteen manifest/compendium tests passed. Eight Mermaid schematics and the three-page standalone dossier rendered outside the receiving tree. Local logs: `/Users/eugene/.local/share/projectkoios-formal/cover-prune-integration.fvJosP/`. These are conditional exact-real soundness results, not a numerical certificate or proof of search termination.

The full `scripts/audit.sh` dispatcher, including aggregate Audit and the admission scan, exited zero with eight existing warnings. For this invocation `--packages` selected the two private cache copies described in `AUD-VAL-243`, rechecked at the clean pinned `LeanCert` and `floatlib` revisions. Dispatcher log SHA256: `46d3e4a1cb5aadb66debccc7c9ff8252b0f99ca082e937b3b6307f561275fef4`. This was not a bare repository-wide build or an unmodified-cache dispatcher pass. All ten non-receiving checkouts matched their resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-252"></a>

## `AUD-VAL-252` — Ordered spectral loss at fixed orthonormal frames

Source tree: `53a5b3e96aaf4b910396b76a0ee0bd1031b749b1` plus the [ordered spectral Lipschitz slice](worktree-consolidation-2026-12.md#twenty-first-batch--ordered-spectral-lipschitz-bounds). Lean `4.36.0`, Lake `5.0.0-src+611c117`, `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; twelve immutable pins checked. Owner SHA256 `fc213301051044741cd4162e583bcab7bc9061c0a580a94eba39be17cc0732be`, client `baab917edea090aa6284990a22f3b8f8aae8d3afbbfb9b15f15f20d1ea23f07d`, unchanged receiving budget owner `118c959c2209db156ddce554c77e1ec7d7a055e8917fb65768cae279d5bd983f`.

`lake --no-cache --wfail build ProjectKoios.BandGauge.Projection.OrderedSpectralLipschitz` passed (5,787 jobs with cache reuse). Strict `lake env lean -j 1 -DwarningAsError=true` checks passed for the six new controls and the unchanged `OrderedSpectralBudget`, `ParetoLeakageExample` and `ParetoLipschitzCertification` clients (fifteen further examples). No package override was used for these affected checks. The six controls exercise the $108\times10$ RMS normalization, preservation of coefficient synthesis, the design norm factor, a regional lower enclosure with supplied geometry and error, scalar sharpness, and an imaginary action whose Hermitian part vanishes. Positive dimensions give the usual RMS interpretation; the Lean theorem does not require a nonempty mesh. No eigenvector matching, solver output or physical data is certified.

The four new proofs and the earlier decoder identity each reported `propext`, `Classical.choice`, `Quot.sound`; direct report SHA256 `e04816d02d0cd5347bd95674c8a1260476258708025fa74debcd0663acdf61f0`. Static coverage: 2,087 proved rows and 2,157 unique named reports. The seven declaration IDs, per-proof axiom sets, links and dossier crosswalk passed inspection; nineteen manifest/compendium tests passed. The two Mermaid schematics and two-page dossier rendered outside the worktree. Logs: `/Users/eugene/.local/share/projectkoios-formal/spectral-lipschitz-integration.eW0Lyz/`.

The full `scripts/audit.sh` dispatcher exited zero with eight warnings, 2,157 distinct runtime axiom reports, and no admitted declaration markers in repository-owned Lean sources. Dispatcher log SHA256 `9e5e45b6fa36ee026a28a3dc7a97f2f98e7d6cd1ac1744182e1b91fe4a8cc252`. As in `AUD-VAL-251`, only the dispatcher used the two private `--packages` cache locations: both checked clean and at their pinned revisions. This was not a bare repository-wide build. All ten non-receiving worktrees matched the resumption inventory by HEAD, Git-visible status and changed file bytes/modes.

<a id="aud-val-253"></a>

## `AUD-VAL-253` — Entrywise Cartesian derivatives of finite hopping sums

Receiver `495b43662606e1b34018f3f0e04a77952b2b0253` plus the [Cartesian derivative slice](worktree-consolidation-2026-12.md#twenty-second-batch--cartesian-hopping-entry-derivatives); Lean `4.36.0`, Lake `5.0.0-src+611c117`. `lean-toolchain` SHA256 `582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a`, `lake-manifest.json` SHA256 `fff35edf49c676528d86bf7de2b6a3f8825d2f9d751e887a3ebb4ed1ceb5b194`; twelve revision pins checked. The donor owner and client match the historical `AUD-VAL-215` hashes `20dfbf2fefb55ae6591201244baba1bdb27fe3869c6876f158d0b815942c3697` and `d35176be63e687b8e54e4ef6d2493585bf7067f2c6fb95d49d85d802bf8d0d66`. Receiving owner SHA256 `93d6ed5993b4df0133880872a3b679b8a354f20a7b74bef54ba48bb995f7bddb` reflects documentation changes only. All declaration bodies, the manifest page and the client match the donor.

`lake --no-cache --wfail build ProjectKoios.CondensedMatter.Bloch.CartesianHoppingDerivatives` passed (5,803 jobs with cache reuse). Both `CartesianHoppingDerivatives` and the existing `BlochCurvature` client passed `lake env lean -j 1 -DwarningAsError=true` without package overrides. For the symmetric pair the four-control client checks value one, slope zero, and diagonal second derivative $-4$ at the origin. A distinct-coordinate, one-term control gives $-6$ for components $2$ and $3$. These are exact complex matrix-entry identities, not evidence about any measured or computed band curvature.

Direct `#print axioms` reports for `deriv_cartesianHoppingSymbol_entry` and `deriv_cartesianHoppingSymbol_mixed_entry` each list only `propext`, `Classical.choice`, and `Quot.sound`. Direct log SHA256 `cd40125fa3155ad14a0853762deb7be577e2c3e8f895746eb04ee71184e1a2d2`. Static coverage: 2,089 proved rows and 2,159 unique named reports. The four IDs, declaration kinds, dossier crosswalk, links and axiom sets were checked; nineteen manifest/compendium tests passed. Both Mermaid schematics and the two-page dossier rendered outside the worktree. Local evidence: `/Users/eugene/.local/share/projectkoios-formal/cartesian-hopping-integration.VDkqOe/`.

`scripts/audit.sh` exited zero, with eight warnings, 2,159 distinct runtime axiom reports and no admitted declaration markers in repository-owned Lean sources. Dispatcher log SHA256 `739895473cdab87608eeed78e46b2e4da1a998aba0b4f1dbc25b41c84cd8b411`. The dispatcher used the two private package cache locations described in `AUD-VAL-243`, rechecked clean at the pinned `LeanCert` and `floatlib` revisions. This is not a bare repository-wide build or an unmodified-cache dispatcher pass. All ten non-receiving worktrees matched their inventory by HEAD, Git-visible status and changed file bytes/modes.
