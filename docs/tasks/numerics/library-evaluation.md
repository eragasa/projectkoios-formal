# Lean numerical libraries — bounded reuse evaluation

Supports the [numerics plan](index.md), [floating-point work](floating-point.md) and [Lean-checked physics foundation](../lean-checked-physics/index.md), including PhysKit and [KSD theory/numerics](../ksdft2effmass/index.md).

## 1. Recommendation

**Evaluate FloatLib first for arithmetic, rounding and reduction proofs; evaluate LeanCert alongside it for selected kernel-checked bounds/certificates.** Both inspected revisions use our exact Lean and Mathlib identities. Compare FloatSpec's generic-format theory where useful. Treat SciLean as a selective AD/specification/code-transformation research candidate, not an accepted floating-point proof foundation. Defer NumLean unless a concrete low-level backend need justifies its port.

Do not add all five packages, merge their carriers or replace the current PhysKit/Numerics runtime merely because they are written in Lean. Choose the smallest adequate proof-facing dependency and an actual consumer. These libraries may avoid substantial reinvention, but neither package branding nor matching toolchain metadata establishes compatibility, proof-cone cleanliness or physical fit.

**Historical five-library survey outcome: `REVIEW_INCONCLUSIVE`. Operator request at that milestone: `NONE`.** The initial assessment was read-only metadata/bounded source inspection, without builds or execution. The separately authorized [FloatLib/LeanCert probe](library-probe.md) now supplies selected-target compilation, kernel proof/control and loaded-profile axiom evidence. Its bounded review found no blocking issue; production adoption, runtime refinement and broader library profiles remain open. The source survey below must not be read as whole-library proof or compatibility coverage.

**Subsequent vendoring:** the authorized [source-only SciLean/LeanBLAS FFI profile](../../../vendor/README.md) now retains selected buffer conversions and dot/matrix-product interfaces at the recorded SciLean commit and its LeanBLAS pin. This is not wholesale SciLean adoption, a qualified AD cone, native execution or a floating-point correctness foundation. FloatLib/LeanCert remained probe-only at that FFI milestone; the subsequent checked-dot integration below records their selected adoption. See [`AUD-DEP-007`](../../audit/dependency-audit.md#aud-dep-007) and [`AUD-SRC-055`](../../audit/source-library-provenance.md#aud-src-055).

**Subsequent checked-dot integration:** [the word-level dot-product checker](dot-product.md) now uses narrow FloatLib decoder/real-semantics and LeanCert public bound APIs at these immutable revisions, with its own selected-source/axiom/compiler-replacement and full-build evidence. This supersedes probe-only status for those imports, not the whole-library, native-runtime or physical applicability limits of the original survey.

## 2. Immutable inspection identities

Host: Lean **4.36.0**, Mathlib **`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`**, Physlib/PhyslibAlpha **`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`**. Inspections on 2026-12-01 resolved the public branches below once and read immutable commit bytes remotely; no owner checkout was mutated.

| Candidate | Inspected branch / commit | Actual toolchain file | Root licence |
|---|---|---|---|
| [FloatLib][floatlib] | `main` / `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c` | Lean 4.36.0 | MIT |
| [LeanCert][leancert] | `main` / `9a8e32901dc4606b6cfc5769fc35a6801a5662a6` | Lean 4.36.0 | Apache-2.0 |
| [FloatSpec][floatspec] | `main` / `158263e983ec3925e02b10f5b312498bf414e0f1` | Lean 4.34.0-rc2 | Apache-2.0 |
| [SciLean][scilean] | `master` / `95f8119a2884e9c41f82136523bd5568ea7075c5` | Lean 4.28.0-rc1 | Apache-2.0 |
| [NumLean][numlean] | `master` / `ed5e568cafc3eddf2aa62fc04eda0d06e6b9bb47` | Lean nightly-2022-01-15 | Apache-2.0 |

- **FloatLib and LeanCert:** `lake-manifest.json` resolves Mathlib to the host commit above; every shared resolved transitive package revision also matches. The subsequent [bounded probe](library-probe.md) also compiles selected modules alongside our existing Physlib/local consumer. Neither that check nor the metadata match qualifies every module, backend or future version.
- **FloatSpec:** Mathlib `85e3a25e006c35636f0e53b0e9296caca2685bc0`, plus CSLib. The README's older 4.29.0 description does not override its toolchain/manifest files.
- **SciLean:** Mathlib `5352afccd6866369be9de43f5b7ec47203555f44`, plus LeanBLAS `926cd897a7d2f403d6a0e2c5600adcf573e22b42`; its README describes a proof of concept and requires OpenBLAS for accelerated execution. Do not change our pins to make an old example compile.
- **NumLean:** the inspected revision dates to 2022 and has no `lake-manifest.json`; its early matrix/tensor interface is not a current-toolchain proof library by inspection alone.

Root licences are metadata, not a completed per-file/transitive provenance or licence review. FloatSpec/Flocq translation lineage and every selected dependency cone still need that review.

## 3. Source-level fit and trust boundaries

### FloatLib — strongest first arithmetic candidate

The inspected [trust document][floatlib-trust] distinguishes kernel proofs from compiled execution, unchecked host-FPU calls, native half/bfloat16 arithmetic, approximate elementary functions and external tests. Keep these distinctions; the library explicitly does **not** claim a full IEEE-754-2019 conformance proof.

Concrete candidates, with their actual premises retained:

- [`Analysis/Sterbenz.lean`][floatlib-sterbenz]: `Model.toReal_sub_eq_of_sterbenz_of_same_sign` connects finite IEEE model subtraction to an exact real difference under same-sign and factor-of-two hypotheses. Reuse adequate exact-subtraction theory rather than re-proving it under an arbitrary `fl : ℝ → ℝ`.
- [`Reduction/Tree.lean`][floatlib-reduction]: `ReductionTree.FiniteEval` requires finite leaves and **every intermediate addition**, not merely a finite final answer. The source provides half-ULP, mixed-budget and depth-based error bounds, including subnormals, and a combined-budget comparison between schedules with permuted leaf inventories. Its exact-accumulator `Model.sum` is explicitly different from a repeatedly rounded reduction tree.
- [`FloatDecide.lean`][floatlib-decide] delegates to `KernelCheck.prove`; the inspected `KernelCheck.lean` builds fresh kernel-validated auxiliary lemmas, rather than native-evaluation axioms. Registered kernel rewrite rules are required to have proved equations and standard-only axioms. A caller-supplied additional lemma still brings its own dependencies.
- [`IEEE754/Native/Roundoff.lean`][floatlib-native] exposes real-valued rules linking Lean's logical `Float`/`Float32` model with binary64/binary32. This is relevant to the existing native-model bridge task, but is not a proof about CPython/NumPy/BLAS or the physical processor.

Useful targets are the weighted quadrature/curvature product-and-reduction budget, explicit sequential versus tree/lane schedules, and certified coefficient bounds. First inspect the narrow imports and actual theorem statements; do not assume `roundoff` generates the intended reference, that a host `exp` is correctly rounded, or that all format/transcendental paths share the same proof coverage. IEEE/ML/posit feature breadth is not itself a reason to import those unused surfaces.

### LeanCert — useful certificate layer, kernel-only route required

[`API/Bounds.lean`][leancert-bounds] provides executable bound checks and `verifyUpperBound`, `verifyLowerBound` and box soundness statements. [`API/Optimization.lean`][leancert-opt] exposes `globalMinimize_correct` and `globalMaximize_correct`: these prove lower/upper bounds, **not** attainment or that `bestBox` contains an optimizer. Root existence, uniqueness, exclusion and integration are separate APIs with their own domain/continuity/certificate hypotheses.

Two independent integration conditions matter:

1. [`Tactic/Verification.lean`][leancert-verification] sets `leancert.trust` to **`"native"` by default. `auto` can also route directly or fall back to native checking. For this repository's accepted proofs use explicit `leancert (trust := kernel)` or file-local `set_option leancert.trust "kernel"`; kernel mode fails rather than falling back. Inspect the actual generated proof's axioms. Numerical backend choice is independent of verification mode.
2. [`CertifiedBounds/Li2.lean`][leancert-li2] contains two deliberate `sorry` proofs. The [verification-status document][leancert-status] explains that separate CI proofs with matching statements are **not kernel-linked aliases**. Exclude that lightweight interface from accepted imports/claims, or bind actual completed proof constants after review; kernel tactic mode does not repair a dependency on `sorryAx`. The same status document qualifies some ML statements as shape/interval-order results rather than semantic output enclosures.

Selected interval/root/bound APIs may still fit well. Determine their complete transitive import and proof cones before acceptance; this pass does not establish that a convenient umbrella import is clean. A bound for a supplied exact expression does not authenticate runtime arrays, establish a spectral gap by itself, prove a physical approximation or replace Carleman/UCP analysis.

### FloatSpec — useful generic-format comparison, port not yet qualified

The follow-up source windows include `src/Core/Generic_fmt.lean`, `src/Prop/Sterbenz.lean`, `src/Prop/Plus_error.lean` and `src/IEEE754/PrimFloat.lean` under `FloatSpec/`. The inspected `sterbenz` and `plus_error` statements have substantive format/representability hypotheses and conclusions; their names are not the sole evidence of mathematical content. The `Valid_exp` and `generic_format` definitions also carry real format conditions. The inspected `PrimFloat` window models Coq-style primitive binary64 through a proof-carrying `PrimitiveFloat`/`StandardFloat`; it is not an automatic identification with Lean 4.36's `Float.Model`.

The older toolchain, native bridge, scaffold/compatibility dependencies, full semantic fidelity to pinned Flocq and actual compiled axiom closure remain unqualified. Compare these APIs to FloatLib before introducing another format carrier or undertaking a port. No whole-library no-admission claim is inferred from the selected source windows.

### SciLean — selective AD/specification research, not the trusted Float route

The broad scientific-computing/AD/code-transformation intent and OpenBLAS integration are real project goals. They are not evidence that its current numerical stack meets this repository's kernel-only/no-admission requirements.

The concrete inspected issue is not just age or a README caveat:

- [`Util/SorryProof.lean`][scilean-sorry] declares `sorryProofAxiom {P : Prop} : P` and defines `sorry_proof` through it, as well as a data placeholder axiom.
- [`Analysis/Scalar/FloatAsReal.lean`][scilean-float] uses those placeholders for ring/field/order and real-scalar structures on `Float`.
- `Logic/Isomorph/RealToFloat/Basic.lean` postulates arithmetic conversion rules; and `Analysis/Scalar/FloatRealEquiv.lean` describes empty metaprogramming tags, not a rounding-error refinement. These are not substitutes for verified IEEE arithmetic.

Keep this real-to-float cone out of the accepted proof base. A specific clean mathematical AD module or transformation design may be reusable after full statement/import/axiom review and a bounded toolchain port. An OpenBLAS call needs a separate backend refinement/error boundary; the presence of a symbolic derivative does not prove PDE convergence or hardware arithmetic correctness.

### NumLean — defer as a backend-history/reference candidate

[`NumLean/NLMatrix.lean`][numlean-matrix] exposes an opaque `NLMatrix` carrier, `IO` operations and external C functions; `NLTensor` composes/checks operation shapes. The inspected C backend is an implementation surface, not a proved matrix-arithmetic refinement. Combined with the 2022 nightly, this is not the first route for our scientific proof foundation or numerical error analysis. Revisit only for a named backend capability absent from the maintained numerical owner, with porting and semantic correctness obligations stated. Do not replace that owner's array/backend contracts or confuse dimensionality checks with numerical correctness.

## 4. Probe progress and remaining adoption gates

- [x] Resolve five immutable revisions, inspect root licences/toolchain/package metadata and record byte identities; compare shared resolved dependencies with the existing host manifest.
- [x] Inspect selected rounding/reduction/checker/AD/FFI source windows and identify known trust gaps.
- [x] **FloatLib:** compile selected binary model, Sterbenz, reduction-tree, native logical bridge and kernel-check imports against the unchanged host pins; inspect exact reused declarations and private probe consumers. See the [qualified scope](library-probe.md).
- [ ] Bind one actual weighted-sum consumer, preferably the KSD finite-hopping curvature contract: identify stored coefficient/product errors, actual schedule and finite-intermediate obligations. Reuse the library's model and bounds rather than adding a parallel floating-point universe. A prospective real-component product/reduction contract now compiles; actual Python complex-operation, initial-zero, source-loop, input-error and physical correspondence remain open.
- [x] Check small closed arithmetic and schedule controls with `float_decide`, including a false goal that must fail; distinguish these checks from a general TwoSum/reduction theorem.
- [x] **LeanCert:** test the narrow `API.Bounds` / white-box `Tactic.Verification` profile in explicit kernel mode, including success, false-certificate rejection, unsupported/domain failure and forced no-native-fallback behavior; audit actual loaded logical dependencies.
- [ ] Qualify any eventual public-router, root, optimization, root-finding or integration profile separately. Do not turn the bound/checker probe into umbrella-library acceptance.
- [ ] Compare overlapping FloatLib/LeanCert enclosure features for the selected contract before deciding whether a second dependency earns its cost. Do not identify their interval types by name or silently coerce one checker result into the other's soundness theorem.
- [ ] Audit source/per-file/transitive licences and backend/code-generation replacements; retain the distinction between a proved Lean equation and compiled CPU/BLAS behavior.
- [ ] Present a bounded adoption decision with exact imports, statements, proof/axiom closure, compatibility evidence and limitations. Obtain separate authorization before modifying dependency identity, runtime owners or protected execution surfaces.

Use existing populated dependency state for any separately scoped probe; do not run upstream quick-start `lake update`, install OpenBLAS/Python SDKs, change toolchains, add remotes/worktrees or launch benchmarks as a side effect of reading these repositories. A later approved dependency change triggers the repository-wide validation gate; the earlier Formal full build is **not** compatibility evidence for any package that was not then imported.

[floatlib]: https://github.com/lean-dojo/FloatLib/tree/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c
[leancert]: https://github.com/alerad/leancert/tree/9a8e32901dc4606b6cfc5769fc35a6801a5662a6
[floatspec]: https://github.com/Beneficial-AI-Foundation/FloatSpec/tree/158263e983ec3925e02b10f5b312498bf414e0f1
[scilean]: https://github.com/lecopivo/SciLean/tree/95f8119a2884e9c41f82136523bd5568ea7075c5
[numlean]: https://github.com/arthurpaulino/NumLean/tree/ed5e568cafc3eddf2aa62fc04eda0d06e6b9bb47
[floatlib-trust]: https://github.com/lean-dojo/FloatLib/blob/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c/TRUST.md
[floatlib-sterbenz]: https://github.com/lean-dojo/FloatLib/blob/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c/FloatLib/Floats/Formats/BinaryInterchange/Analysis/Sterbenz.lean
[floatlib-reduction]: https://github.com/lean-dojo/FloatLib/blob/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c/FloatLib/Floats/Formats/BinaryInterchange/Reduction/Tree.lean
[floatlib-decide]: https://github.com/lean-dojo/FloatLib/blob/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c/FloatLib/Tactic/FloatDecide.lean
[floatlib-native]: https://github.com/lean-dojo/FloatLib/blob/7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c/FloatLib/Floats/Formats/IEEE754/Native/Roundoff.lean
[leancert-bounds]: https://github.com/alerad/leancert/blob/9a8e32901dc4606b6cfc5769fc35a6801a5662a6/LeanCert/API/Bounds.lean
[leancert-opt]: https://github.com/alerad/leancert/blob/9a8e32901dc4606b6cfc5769fc35a6801a5662a6/LeanCert/API/Optimization.lean
[leancert-verification]: https://github.com/alerad/leancert/blob/9a8e32901dc4606b6cfc5769fc35a6801a5662a6/LeanCert/Tactic/Verification.lean
[leancert-li2]: https://github.com/alerad/leancert/blob/9a8e32901dc4606b6cfc5769fc35a6801a5662a6/LeanCert/CertifiedBounds/Li2.lean
[leancert-status]: https://github.com/alerad/leancert/blob/9a8e32901dc4606b6cfc5769fc35a6801a5662a6/docs/architecture/verification-status.md
[scilean-sorry]: https://github.com/lecopivo/SciLean/blob/95f8119a2884e9c41f82136523bd5568ea7075c5/SciLean/Util/SorryProof.lean
[scilean-float]: https://github.com/lecopivo/SciLean/blob/95f8119a2884e9c41f82136523bd5568ea7075c5/SciLean/Analysis/Scalar/FloatAsReal.lean
[numlean-matrix]: https://github.com/arthurpaulino/NumLean/blob/ed5e568cafc3eddf2aa62fc04eda0d06e6b9bb47/NumLean/NLMatrix.lean
