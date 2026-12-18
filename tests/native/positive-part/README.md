# Native spectral-clipping certificate pilot

Integration boundary: the exercised solver/owner observations below belong to the [isolated Higham history](../../../docs/audit/higham-isolated-history.md), not fresh foreign execution on canonical main. [AUD-VAL-228](../../../docs/audit/trusted-base-audit.md#aud-val-228) records current pure Lean, source/tool and independent packet controls. The scripts remain opt-in; adopting their source neither runs them nor authorizes owner calculations. The authored C shim is explicitly tracked rather than hidden by the generated-C ignore rule.

Run from the Formal repository with `bash tests/native/positive-part/run.sh`. This opt-in synthetic test requires macOS, Clang, Python 3 and an existing LP64 OpenBLAS build exporting `LAPACKE_zheev`. Set `OPENBLAS_PREFIX` if it is not installed under `/opt/homebrew/opt/openblas`. The script does not install a backend, add a Lake target, or change a dependency. It emits all captures, binaries, replay source and checksums in a fresh temporary receipt directory outside the repository.

The [solver and FFI path map](../../../docs/tasks/numerics/spectral-clipping.md#solver-and-ffi-paths) distinguishes the two exercised paths from the proposed Mojo and Rust solver calls and defines a fair benchmark comparison.

## One fixed ABI

The input and both returned packets are exactly 67 bytes: tag `1`, row count `2`, column count `2`, and four row-major entries. Each entry is an eight-byte little-endian binary64 real word followed by an eight-byte imaginary word. No alternate stride, inferred shape, implicit symmetrization of the input, or arbitrary view is accepted. The C shim borrows the Lean input, copies values into LAPACK workspace, and returns a pair of freshly allocated Lean byte arrays for the proposed positive and negative spectral parts. It reconstructs each upper triangle and writes its conjugate below the diagonal.

```mermaid
flowchart LR
    input[Immutable input bytes] --> foreign[Native zheev and spectral clipping]
    foreign --> returned[Fresh positive and auxiliary packets]
    input --> gate[Lean decoding and exact checker]
    returned --> gate
    gate --> delivered[Same bytes on acceptance]
    input --> replay[Kernel replay on captured bytes]
    returned --> replay
```

`ClipSnapshot.lean` proves that its parser retains the supplied bytes and reads each decoded word in bounds. The acceptance theorem uses the existing [certificate soundness theorem](../../../ProjectKoios/Numerics/Certificates/PositivePart.lean) to guarantee that the delivered bytes equal the supplied output, that its decoded matrix is PSD, and that its squared Frobenius distance to the decoded input’s positive spectral part is within the budget. The foreign object is only used to produce bytes. The capture also exercises the reusable [packed boundary](../../../ProjectKoios/Numerics/Certificates/PositivePartSnapshot.lean), which reads the same bytes and generates both exact weighted Gram witnesses rather than relying on the fixture factors. The replay uses `decide +kernel` and imports neither the external declaration nor the native library.

## Controls and limits

The diagonal fixture must be accepted at zero error. Mutating a byte of one output word and replacing the output layout tag must each reject. The coupled complex fixture is exercised with the ideal zero-budget witness and with a nonzero budget and a fixture-specific rational Gram witness for the observed rounded output. The gate never changes a returned matrix to make it pass. The script verifies byte-for-byte that each delivered packet equals the captured return.

The two coupled outcomes are reported, not assumed portable across backends. On the recorded host, the zero-budget certificate failed and the rounded witness certified the same returned matrix with squared error at most $2^{-100}$. See [`Higham candidate AUD-VAL-196`](../../../docs/audit/higham-isolated-history.md#higham-val-196). In the [automatic follow-up](../../../docs/audit/higham-isolated-history.md#higham-val-197), the same foreign clipped bytes passed with the foreign auxiliary packet, automatic rational weighted Gram witnesses and budget $2^{-99}$. Neither check trusts a foreign error report or silently raises its supplied budget.

This is a test-only, per-output pilot. The C compiler, Lean runtime ABI, native loader, and association of the recorded snapshots with the executed call are deployment assumptions, not logical premises in the pure theorem. Checksums identify the retained files but do not alone authenticate a run. No general layout adapter, production owner integration, completeness or performance guarantee for witness generation, LAPACK correctness proof, or scientific certificate is claimed.

## Read-only owner bridge probe

Run `bash tests/native/positive-part/run_owner.sh /path/to/projectkoios-optimization` against a clean checkout at `ef608716ae9f515f56406dd517c1a8b7487d3391`. It uses the owner’s existing `.venv/bin/python` (override with `OWNER_PYTHON`), disables bytecode writes, and captures receipts in temporary storage. It requires NumPy already installed in that interpreter; it does not install dependencies or alter the owner checkout.

The probe invokes the owner’s existing public Hermitian subspace solver and places a temporary observer around its single `numpy.linalg.eigh` call. The observer forwards the call to NumPy and returns the result unchanged. Capture records the actual ndarray consumed by NumPy and its transient eigenpairs, not an inferred operand from the high-level request. Test-only code then reconstructs positive/auxiliary candidates. Those candidates are not fields of the owner’s projector result and this observer is not a production integration contract.

`ClipOwnerGate.lean` checks the supplied captures using the reusable packed boundary, with squared budgets zero and $2^{-96}$ for the diagonal and coupled fixtures. The replay imports no foreign bindings and checks two deliveries and two rejection controls (altered candidate word and conflicting layout). The script compares all delivered packets with the original candidates. See [`Higham candidate AUD-VAL-198`](../../../docs/audit/higham-isolated-history.md#higham-val-198) for the tested owner/backend identity and exact receipts.

## Compare the delivered outputs

Run `bash tests/native/positive-part/compare.sh NATIVE_RECEIPT OWNER_RECEIPT` using the receipt directories printed by `run.sh` and `run_owner.sh`. Use an existing `rustc`, `mojo`, and Python (or set `RUSTC`, `MOJO`, and `PYTHON`; keep Mojo’s companion tools on `PATH`). The comparison builds into a fresh temporary directory. No C bridge, solver call, Cargo dependency, or Python interop from Mojo is used for the comparison.

| Language | Implementation | Unit controls |
|---|---|---|
| Python | [`python/src/compare_clip_packets.py`](../../../python/src/compare_clip_packets.py) | [`python/test`](../../../python/test/test_compare_clip_packets.py) |
| Rust | [`rust/src/compare_clip_packets.rs`](../../../rust/src/compare_clip_packets.rs) | [`rust/test`](../../../rust/test/compare_clip_packets.rs) |
| Mojo | [`mojo/src/compare_clip_packets.mojo`](../../../mojo/src/compare_clip_packets.mojo) | [`mojo/test`](../../../mojo/test/compare_clip_packets_test.mojo) |

Each executable reads the original bytes independently. It validates tag `1`, matching row and column bytes, the exact payload extent, and finite binary64 words. For two valid packets of the same dimension, `bit_mismatches` counts component words with any different bits (not the number of individual bits that changed), and `value_mismatches` counts those not explained by two encodings of zero. Other finite binary64 values have unique encodings. Invalid inputs and valid packets with different dimensions are separate report classes, not equality. The output line is a diagnostic; command success alone does not mean the packets matched.

The harness requires all three report lines to agree and checks them against explicit expectations for altered words, layout mismatches, signed zeros, nonfinite input, dimension mismatch, the maximum permitted extent, and one byte beyond it. It reports what it observes for the two delivered matrices rather than requiring that all solvers produce the same bytes. See [`Higham candidate AUD-VAL-199`](../../../docs/audit/higham-isolated-history.md#higham-val-199). This is not a speed benchmark, a PSD/error certificate, or an implementation of the separate exact-direct-matrix conformance protocol.
