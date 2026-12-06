# Floating-point models, error-free transformations and checked bounds

Part of the [numerics task](index.md), supported by the [eight-work reading plan](reading/index.md). Start with a precise rounding model and one small error-free transformation, then connect reduction error to the existing numerical owner. **Status: planning and bounded private proof probes; no production adoption.** The [authorized FloatLib/LeanCert probe](library-probe.md) adds a scratch binary64 error contract and kernel-only bound/rejection controls. No production Lean module, TwoSum or IEEE runtime-conformance proof, new production dependency, compensated runtime or benchmark is added.

## 1. Mathematical route

The supplied references are complementary:

- **Flocq / BoldoMelquiond2011:** mathematical formats, real interpretation, rounding operators and reusable correctness lemmas. It is a Coq/Rocq library, not a native Lean dependency.
- **BoldoMelquiond2017:** specification and proof development, particularly error-free computations and the separate program/compiler correctness layer.
- **DaumasMelquiond2010 / Gappa:** generated bounds on rounded expressions, with an explicit proof artifact/checker boundary. External success is not Lean kernel acceptance.
- **RumpOgitaOishi2008:** TwoSum and faithful summation; an error-free two-number expansion is a building block, not a proof that an arbitrary long reduction is correctly or faithfully rounded.

- [ ] Freeze a concrete initial format, rounding direction/tie rule, real-value interpretation, representable-input predicate and intermediate range conditions. Distinguish an unbounded-exponent mathematical format from finite-exponent IEEE binary64 and state any adaptation.
- [ ] First compare the [library candidates](library-evaluation.md), especially FloatLib's actual Sterbenz, native-model and reduction APIs. Reuse adequate rounding/representability/error results after qualification; prove only missing bridges. Do not assume TwoSum correctness as a field of an interface and call its projection a new proof.
- [ ] Locate and reuse any adequate FastTwoSum/TwoSum result before implementing another proof. If the selected variant needs a new proof, retain its magnitude/range assumptions without importing FastTwoSum's magnitude-order requirement into general TwoSum.
- [ ] Preserve the source's underflow/subnormal coverage, or label a narrower first result explicitly. Nearest-even and no overflow are not a universal licence to ignore the format's other cases.
- [ ] Give each compensated/chunked/tree/vector-lane reduction its own algorithm and error contract; prove its connection to the weighted-map/reduce specification and total error budget.
- [ ] Bind only an explicitly selected owner implementation. The inspected scalar Fourier loops, `numpy.matmul` batches and quadrature weight construction do **not** currently implement this proposed TwoSum/compensated schedule. Runtime changes remain owner-led and separate.

## 2. Supplied TwoSum template — bounded technical review

**Review outcome: `CHANGES_REQUIRED` before production promotion. Operator request: `NONE`.** The algorithm definition compiled in the existing Lean 4.36.0 / Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` environment. Compilation is not a correctness proof.

| Disposition | Evidence/problem | Smallest correction before promotion |
|---|---|---|
| `MUST_FIX` | An arbitrary `fl : ℝ → ℝ` carries no format or rounding contract. Taking `fl := fun _ => 0`, `a = b = 1` gives `(s,e) = (0,0)`, not `s + e = 2`. A scratch Lean control checks this counterexample. | Keep the function generic if useful, but prove exactness only after binding a genuine rounding model, representable inputs and the precise range/subnormal hypotheses. |
| `MUST_FIX` | The supplied module prose lists `twoSum_exact` as proved and mentions FastTwoSum, but the snippet declares neither. | List only the algorithm definition; mark correctness and FastTwoSum as future work until actually present and audited. |
| `MUST_FIX` | The compiler warns that `Mathlib.Data.Real.Basic` is deprecated at the pinned revision. | Import native `Mathlib.Basic.Real.Basic`; do not suppress the warning or add an alias. |
| `MUST_FIX` | The supplied Higham §4.3 / Muller Algorithm 4.4 locators have not been checked against actual source pages in this tranche. | Verify them before attaching those locators to production declarations. Use the separately identified, bounded Rump reading evidence without conflating editions/copies. |

The ordering `a' := fl (s - b)` is not itself a discovered defect: it is the input-swapped form of the usual Knuth six-operation construction. A scratch symbolic identity checks that equivalence for arbitrary `fl`; it proves no floating-point exactness. The identity-rounder sanity check is likewise not an IEEE result.

A corrected **definition-only draft**, not a production placement or theorem claim:

```lean
import Mathlib.Basic.Real.Basic

namespace TwoSumDraft

/-- Six rounded operations parameterized by a supplied function; correctness is not asserted. -/
def twoSum (fl : ℝ → ℝ) (a b : ℝ) : ℝ × ℝ :=
  let s := fl (a + b)
  let a' := fl (s - b)
  let b' := fl (s - a')
  let δa := fl (a - a')
  let δb := fl (b - b')
  let e := fl (δa + δb)
  (s, e)

end TwoSumDraft
```

In a theorem about the eventual floating-point carrier, `s + e = a + b` means an equality of **decoded exact real values**, not another rounded floating-point addition. The algorithm's arithmetic schedule must also survive compilation: reassociation or fast-math simplification is not justified by this algebraic equation.

## 3. Pinned library observations — reuse before constructing

Inspection identity: Lean **4.36.0**, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; Lake `5.0.0-src+611c117`; Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`; Physlib/PhyslibAlpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`. Dependency checkouts were inspected read-only and tracked/visible-untracked clean; ignored state was not exhaustively certified.

| Source path | Observed fit and limitation |
|---|---|
| Toolchain `Init/Data/Float/Float.lean` | `Float` has `toModel`/`ofModel`, and addition/subtraction/multiplication/division have logical model definitions as well as compiled external implementations. Do not describe all arithmetic as merely opaque. This is not already a real-valued TwoSum correctness theorem. |
| Toolchain `Init/Data/Float/Model/Float.lean` | Existing `Float.Model` carries valid binary64 bits and arithmetic, including FMA. Its own documentation recommends a mathematical floating-point library plus an operation-equivalence bridge, rather than treating these internals as that general-purpose theory. Inspect the bridge before inventing a competing runtime carrier. |
| Toolchain `Init/Data/Float/Model/Format/Basic.lean` | Native binary32/binary64 format parameters and exponent handling are already present. Reuse adequate public identities; bit-layout parameters alone do not establish a real-rounding specification. |
| Mathlib `Mathlib/Data/FP/Basic.lean` | Explicitly experimental, deprecated since 2026-10-02, with unsafe conversion/arithmetic definitions and unfinished proof obligations in the source. Not an accepted proof foundation or a reason to suppress deprecation diagnostics. |
| Mathlib `Mathlib/Algebra/Order/Round.lean` | `round` rounds to an integer, breaking ties towards positive infinity. It is not binary64 nearest-even rounding. |
| Pinned Physlib / PhyslibAlpha | A bounded source search did not locate a TwoSum/FastTwoSum floating-point API. This is a search observation, not a library-wide absence theorem. |

**Initial external-candidate pass, not adoption:** [FloatSpec](https://github.com/Beneficial-AI-Foundation/FloatSpec/tree/158263e983ec3925e02b10f5b312498bf414e0f1), branch `main`, commit `158263e983ec3925e02b10f5b312498bf414e0f1`. That initial pass inspected only `README.md`, `LICENSE`, `lean-toolchain` and `lake-manifest.json`. The root licence is Apache-2.0; full provenance, semantic proof coverage and compatibility remain unqualified. The toolchain file pins **4.34.0-rc2** and Mathlib `85e3a25e006c35636f0e53b0e9296caca2685bc0`, despite the README's older 4.29.0 description. Flocq's published source carries LGPL-3.0-or-later notices, so review provenance and licence obligations before any source translation or copying.

The follow-up [five-library evaluation](library-evaluation.md) reads selected FloatSpec source windows and identifies FloatLib and LeanCert revisions with our exact Lean/Mathlib metadata. It records SciLean's admitted real-to-float route and LeanCert's native/default and `CertifiedBounds.Li2` placeholder boundaries. The authorized [follow-up probe](library-probe.md) now supplies selected FloatLib/LeanCert compatibility and axiom replay evidence; the other candidates, unimported profiles, full licence review and runtime correspondence remain unqualified.

- [ ] Compare actual candidate declarations/hypotheses and proof dependencies at immutable revisions; do not adopt a README-level claim or download a new dependency simply to explore this task.
- [ ] Select the smallest compatible mathematical model and native-operation bridge with evidence; separate licence review, compatibility testing and mathematical fit.
- [ ] Choose semantic module/namespace placement only after that API comparison. A reusable upstream-shaped addition is not automatically an accepted Mathlib contribution; avoid a broad `Numerics` catch-all or compatibility facade.

## 4. Evidence and promotion boundary

- [x] Compile the supplied definition in a scratch file; retain the actual deprecated-import warning.
- [x] With the native import, kernel-check the arbitrary-rounder counterexample, identity-rounder sanity check and swapped-input symbolic equivalence, warning-free. Their axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. These are controls, not IEEE theorems.
- [x] Compile the selected private FloatLib/LeanCert profiles and prospective real-component KSD error contract; reject false bounds/goals and invalid domains; inspect actual logical axiom dependencies. This does not close production adoption, source-loop refinement or TwoSum.
- [ ] Compile any eventual production declaration, its bounded consumers and relevant audit target; add stable IDs, exact manifest/crosswalk entries, complete proof companions and schematics.
- [ ] Treat compiler/backend equivalence, numerical tests, benchmark observations and scientific acceptance as separate evidence. Do not infer any of them from the scratch controls.

The accompanying [Pi review skill](../../../.agents/skills/formal-lean-review/SKILL.md) helps apply this repository's review/crosswalk checks; it grants no additional action or proof authority.
