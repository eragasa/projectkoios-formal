# Packed spectral-clipping certificate handoff

**Status:** Formal-side packet binding and weighted Gram witness generator implemented. The [isolated Higham records](../../audit/higham-isolated-history.md) report kernel replay of the standalone native pilot and read-only owner NumPy capture; neither foreign path is rerun by the receiving integration. [AUD-VAL-228](../../audit/trusted-base-audit.md#aud-val-228) separately records fresh pure checking and independent packet controls. The owner probe builds clipping proposals in test code; no production owner endpoint is connected. Higham’s Lemma 2.4 remains the exact reference, with its original statements and mathematical proof adapter retained. The certificate checks closeness to spectral clipping, not an arbitrary nearest PSD matrix.

## Owner boundary

**Use Formal to check the existing routines where they live:** select a routine in `projectkoios.numerics`, `projectkoios.physics`, or `projectkoios-operator-reduction`, run it at a pinned owner revision, and check the actual returned data against the matching Formal certificate. The routine, backend, and application stay in the owner repository; Formal keeps the specification, checker, and small capture/replay tests. Record the exact routine, the inputs it actually consumed, and the output the caller would use. Do not replace the routine with a Formal-owned implementation just to make a test pass.

This page’s certificate covers spectral clipping only. An owner routine for physics or operator reduction can use this checker for a clipping step it actually performs; its other outputs and physical assumptions need their own contracts. The owner names above identify intended consumers, not implementations already bound or verified. The current evidence is limited to the numerical capture described below. An operator-reduction consumer must additionally satisfy its [case protocol](../operator-reduction/protocol.md), bind the actual donor/receiver behavior and independently check any extracted runtime routine. The separate donor-migration proposal is not adopted by this bounded clipping integration.

The read-only numerics owner inspection covered [`projectkoios-optimization`](https://github.com/eragasa/projectkoios-optimization/tree/ef608716ae9f515f56406dd517c1a8b7487d3391), branch `work/closed-loop-polar-frame-transport`, commit `ef608716ae9f515f56406dd517c1a8b7487d3391`. Tracked and visible untracked status was clean; ignored state was not examined. Its [NumPy Hermitian spectral-subspace backend](https://github.com/eragasa/projectkoios-optimization/blob/ef608716ae9f515f56406dd517c1a8b7487d3391/src/python/projectkoios/numerics/linalg/numpy/hermitian_spectral_subspace.py) calls `numpy.linalg.eigh` on a template-provided Hermitian representative. Its internal eigensystem is not a public clipping endpoint, and the inspected owned numerical surface did not provide this capture contract. No owner files were changed. A [read-only owner probe](../../../tests/native/positive-part/README.md#read-only-owner-bridge-probe) invokes the public `solve` method and observes the ndarray and raw eigenpairs at its single real `numpy.linalg.eigh` call. The hook returns the native pair unchanged. It does not expose those eigenvectors as part of the owner API: construction of the two clipping proposals happens afterward, in the test adapter. The standalone OpenBLAS pilot is a different path.

## Solver and FFI paths

There are four solver paths to compare, but only two have been exercised. This is a cross-runtime comparison plan, not a plan to house four solvers in Formal. Formal owns the exact mathematics, certificate checking, and small replay/comparison tools. Production solvers and their native adapters belong with their respective runtime owners; do not grow the standalone Python, Mojo, or Rust tools into separately maintained packages here.

Here **C ABI** means the native calling convention and argument layout. It does not require writing a separate C shim for every language. The Lean pilot uses a small test shim to bridge Lean byte arrays to native workspace; a Mojo or Rust runtime owner can call a compatible native function directly.

```mermaid
flowchart TD
    lean[Lean] --> shim[Lean C shim] --> openblas[OpenBLAS LAPACKE zheev]
    mojo[Mojo planned] -.-> cabi[Shared C ABI]
    rust[Rust planned] -.-> cabi
    cabi -.-> openblas
    python[Python] --> numpy[NumPy eigh and compiled extension] --> accelerate[Accelerate LAPACK on the tested host]
```

| Path | Status | Evidence and boundary |
|---|---|---|
| Lean → C shim → LAPACK | Exercised | The [standalone pilot](../../../tests/native/positive-part/README.md) uses OpenBLAS `LAPACKE_zheev` and returns both proposed spectral parts to Lean. [`Higham candidate AUD-VAL-197`](../../audit/higham-isolated-history.md#higham-val-197) records the capture and replay. |
| Mojo → C ABI → LAPACK | Proposed owner-side path | Formal's Mojo code compares delivered packets only; there is no Mojo eigensolve in this pilot. |
| Rust → C ABI → LAPACK | Proposed owner-side path | Formal's Rust code compares delivered packets only; there is no Rust eigensolve in this pilot. |
| Python → NumPy → compiled extension → LAPACK | Exercised | The read-only owner probe observes `numpy.linalg.eigh`; the tested NumPy extension links to Accelerate. The test adapter constructs the clipping proposals afterward. [`Higham candidate AUD-VAL-198`](../../audit/higham-isolated-history.md#higham-val-198) records the actual link and capture; it does not identify NumPy's call with the pilot's `LAPACKE_zheev` call. |

All solver paths can target the same packet contract below. The [packet comparators](../../../tests/native/positive-part/README.md#compare-the-delivered-outputs) run on captured outputs and do not invoke a solver or add an FFI layer. Word agreement ([`Higham candidate AUD-VAL-199`](../../audit/higham-isolated-history.md#higham-val-199)) and Lean's per-output PSD/error acceptance are separate checks; neither measures overhead.

### Fair timing comparison

To isolate call-boundary cost, hold fixed the loaded LAPACK binary and routine, integer and complex ABI, input words, native matrix layout and triangle, workspace policy, and thread setting. Time the same work on each path: distinguish wrapper/copy/allocation cost from the solver and from reconstruction of the two parts. If reconstruction is included, use the same algorithm and operation order. Keep build/startup, packet or file I/O, and Lean's certificate check outside those timings unless the reported metric explicitly includes them. Measure certification separately if the question is total time to a usable checked result.

The existing NumPy/Accelerate run is an **end-to-end baseline**, not a matched FFI-overhead measurement against OpenBLAS. No timing series or benchmark conclusion is recorded here.

## ABI and acceptance

Supply three immutable packet snapshots from one call context: the exact input that the eigensolver consumed, the positive candidate that the caller would use, and an auxiliary negative-part proposal. For a fixed dimension $n$ in $0,\ldots,255$, each packet is exactly $3+16n^2$ bytes: tag `1`, row byte $n$, column byte $n$, followed by dense row-major entries, each an eight-byte little-endian binary64 real word and then its imaginary word. Endianness and layout are part of the format, not guessed from the host. Copy a supported owner array into the immutable packet once, with the owner’s and checker’s interpretation of the contents aligned. Do not relabel a transpose/strided view by changing its header.

[`PositivePartSnapshot.lean`](../../../ProjectKoios/Numerics/Certificates/PositivePartSnapshot.lean) checks shape and exact byte extent and assembles each word with in-bounds reads. It rejects nonfinite data before generating witnesses, requires the auxiliary matrix to reconstruct exactly, and returns the original accepted candidate packet. Only the candidate packet is deliverable; it is never symmetrized, shifted, or rebuilt after checking. The synthesized loader/copy code and call-to-snapshot provenance are not consequences of the Lean theorem. A production consumer must capture the actual buffers, pin its runtime ABI and loader identity, and enforce this same-byte delivery path. Do not check a pre-symmetrized matrix and report the bound for a different original input.

The [`PositivePart.lean`](../../../ProjectKoios/Numerics/Certificates/PositivePart.lean) generator proposes a rational $LDL^\dagger$ reconstruction as a weighted Gram witness. It uses the exact active Schur complement, rejects negative or nonreal pivots and rejects a zero pivot with a nonzero active row; a zero pivot with zero active row needs no square root. The independent verifier rechecks the weight signs and the exact reconstructed matrices before checking the clipping budget. Acceptance is sound without a correctness or completeness hypothesis on the generator. A rounded candidate that is actually indefinite must reject. Exact rational arithmetic can be costly even within the dimension cap; no performance, availability, or general PSD completeness claim is made.

## Tested surface and next gate

The [native pilot](../../../tests/native/positive-part/README.md) supplies both proposed parts from the same `LAPACKE_zheev` call and checks the captured packets independently of the native library in the kernel. On the recorded host the diagonal fixture accepted at zero budget, and the coupled complex fixture accepted with automatic witnesses at squared Frobenius budget $2^{-99}$. The previously recorded hand-supplied witness on the coupled output is a different check with a tighter budget. A finite packed 3×3 rank-deficient fixture, dimension/header/extent mismatches, negative pivots and zero pivots with nonzero active rows, NaN auxiliary data, and the empty matrix exercise the reusable boundary independently of OpenBLAS.

On the owner-probe run, both proposals were accepted and delivered byte-identically: diagonal at zero budget, coupled complex at squared Frobenius budget $2^{-96}$. Altered-word and layout controls rejected. The captured operand is the exact Hermitian representative passed to NumPy; agreement of these synthetic fixture values with the nominal input does not justify that identification for a general caller.

For owner-led integration, expose a separate clipping endpoint, rather than overloading the selected-projector result or intercepting `eigh`. Capture the actual solver operand and both spectral parts within that call, make the consumer use only the accepted snapshot, and preserve the rejection path. Pin a caller/packer and supported sizes before laying out production evidence. The [alternative shift and Newton proposals](../../proposed_proofs/higham-numerical-certification.md) are not prerequisites for that handoff.
