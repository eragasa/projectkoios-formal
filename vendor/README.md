# Selected SciLean / LeanBLAS sources

This is an initial **source-only FFI profile**, not a SciLean fork, replacement numerical runtime or verified BLAS backend. The five Lean modules compile on the existing Lean 4.36 toolchain without either upstream package's high-level proof assumptions. Their native sources are retained for provenance and later owner-managed integration, but are **not linked, loaded or executed** by this package. OpenBLAS stays external and is not installed or pinned by this change.

## Included slice

| Origin | Retained API | Intended use |
|---|---|---|
| SciLean | `SciLean.FFI.FloatArray`: `FloatArray.toByteArray`, `ByteArray.toFloatArray` | Existing buffer-conversion interface; no byte/value-preservation theorem is assumed |
| LeanBLAS | `LeanBLAS.FFI.FloatArray`: `BLAS.Float64Array`, its size, conversions and literal macro | Reuse the existing byte-backed binary64 carrier rather than invent another |
| LeanBLAS | `BLAS.CBLAS.ddot` | Weighted-sum/dot-product execution boundary |
| LeanBLAS | `BLAS.CBLAS.dgemv` | Matrix-vector execution boundary |
| LeanBLAS | `BLAS.CBLAS.dgemm` | Matrix-product execution boundary |

Each imported module is a narrow Lake library root; no `SciLean.lean`, `LeanBLAS.lean` or FFI umbrella is added. The default target remains `ProjectKoios`, whose mathematical modules do not import these bindings. The native shims retain their original external symbols; selected helper calls were adapted to Lean 4.36's `lean_sarray_ensure_exclusive` instead of introducing a compatibility facade. The initial FFI vendoring introduced no Git dependency or toolchain/manifest change. The later [checked word-level dot-product slice](../docs/tasks/numerics/dot-product.md) separately adds two immutable FloatLib/LeanCert dependencies; it does not import or enable these native bindings.

## Licence and provenance

Both selected upstream revisions are Apache-2.0. Their original licences are copied unchanged in [scilean/LICENSE](scilean/LICENSE) and [leanblas/LICENSE](leanblas/LICENSE); downstream attribution/adaptation notices are in [scilean/NOTICE](scilean/NOTICE) and [leanblas/NOTICE](leanblas/NOTICE). No upstream NOTICE files were present in the inspected trees. Modified source files carry prominent origin and change notices.

[upstream.json](upstream.json) records immutable upstream commits, original file/blob identities, selected paths, local adaptations and local SHA-256 hashes. The source archives were checked against every upstream Git blob before selecting this slice. Recorded hashes support provenance and change review; they do not authenticate a runtime result or establish correctness or legal title. OpenBLAS code and third-party headers are not copied into this tree.

## Trust and execution boundary

The seven `opaque` external value interfaces are **not mathematical specifications of their native implementations**. Lean supplies logical inhabitants/fallback bodies for these data-valued declarations; their native replacements are not proved equivalent to those bodies. They introduce no arbitrary proof or real-algebra law. In particular, the buffer invariant proves only divisibility of byte length, not native layout, byte preservation, alignment, conversion round-trips or correspondence to an exact real vector. Do not use a logical fallback result to justify a compiled FFI result.

SciLean's `FloatAsReal`, `FloatRealEquiv`, real-to-float conversion axioms, arbitrary proof/data placeholders, AD import cone and runtime package configuration are excluded. LeanBLAS's `Spec`, high-level `CBLAS` instances and `Util.silentSorry` are also excluded. No `CommRing Float`, `Field Float` or exact BLAS-arithmetic instance is supplied.

Before native execution can be enabled, its owning runtime must establish checked buffer extents, offsets/strides, leading dimensions, enum validity, `USize`/CBLAS-integer limits, allocation arithmetic, alignment, aliasing/copy-on-write/linear-array behavior, compiler/runtime ABI and concrete backend identity. The retained raw signatures do **not** enforce those conditions. C syntax compilation is not a native ABI, memory-safety or numerical-accuracy proof.

For checked numerical results, external execution remains an untrusted producer. Lean must bind exact input/output data and prove certificate/checker soundness. The separate [checked word-level dot-product slice](../docs/tasks/numerics/dot-product.md) uses selected FloatLib decoder and LeanCert bound-checker APIs in production Lean. That acceptance proof concerns supplied word data; it does not automatically verify these FFI calls or OpenBLAS. No KSD calculation validator or runtime certificate is added by this vendoring step.

## Validation

From the repository root:

```bash
python3 -B scripts/check-vendor.py
python3 -B -m unittest discover -s tests -p 'test__VendorInventory.py'
LEAN_NUM_THREADS=1 lake --no-cache --wfail build SciLean LeanBLAS
lake env lean -j 1 tests/lean/VendorFFI.lean
```

The integrity checker performs no network request or numerical validation. It also requires explicit `.gitignore` exceptions for each retained C source so that the existing generated-`.c` exclusion cannot silently omit vendored source. The Lean test checks declaration types, the exact loaded vendored import/axiom cone, absence of Float field/ring instances, and failure of proposed reflexive proofs of conversion preservation or a dot-product result from opaque bindings. It does not invoke external functions. The first package-configuration change also requires a separate repository-wide `lake build`; selected-target and full-build evidence must not be conflated.

AD/specification code should be selected only for a concrete mathematical consumer after inspecting its complete import and proof cone. Do not expand this slice by copying either upstream package root, suppressing diagnostics or accepting admitted statements.
