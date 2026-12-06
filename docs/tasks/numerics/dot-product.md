# Checked binary64 dot-product slice

## Implemented boundary

[Certificate core](../../../ProjectKoios/Numerics/Certificates/DotProduct.lean) → [strided-view consumer](../../../ProjectKoios/Numerics/Blas/DotProduct.lean) → [kernel controls and loaded-profile audit](../../../tests/lean/CheckedDot.lean).

The input is exact supplied binary64 **word data**, not a native `FloatArray` or a scientific calculation record. FloatLib performs canonical finite decoding; LeanCert checks the actual result-minus-sum-of-products expression; Mathlib supplies the exact real dot product. Acceptance proves

$$
\left|R(r)-\sum_{i=0}^{n-1}R(x_i)R(y_i)\right|\le\eta,
$$

with finite canonical selected operands/output and nonnegative rational tolerance. No exact-real Float field, assumed backend error budget, reduction order or intermediate-finiteness premise is used. This is an a posteriori result check, not an a priori floating-point error theorem. Fixed Dyadic resolution `-2200` is a verifier choice, not a completeness or performance guarantee.

The concrete request checks count/positive strides against signed C-int32 limits, offsets and packed byte extents against index64 limits, canonical buffer word widths, and each last selected index. Supporting proofs show that every selected index is in bounds and extraction never uses a default zero. Empty views, element-based strides and unused canonical nonfinite padding are explicit. These arithmetic guards do not establish running-ABI identity or native memory safety.

## Library reuse and status

The exact selected production dependencies are FloatLib `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c` (MIT) and LeanCert `9a8e32901dc4606b6cfc5769fc35a6801a5662a6` (Apache-2.0). Lean 4.36, Mathlib, Physlib/PhyslibAlpha/QuantumInfo and the ten pre-existing resolved revisions are unchanged. Source/header and compiler-substitution review is bounded to the selected import cone, not whole-package acceptance. The earlier [private probes](library-probe.md) remain historical evidence.

No umbrella `FloatLib`/`LeanCert` module, admitted `CertifiedBounds.Li2`, native verifier router, unchecked host-FPU surface or vendored SciLean/LeanBLAS execution module is imported. The public `API.Bounds` checker is called directly; closed acceptance/rejection proofs use `decide +kernel`, so no automatic/native proof fallback exists in this route. Native/compiled checker execution alone is not accepted proof evidence.

The [five-page companion](../../../proofs/Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex) supplies complete proofs for all eight supporting lemmas; both modules contain rendered source-defined Mermaid schematics. Exact definition/lemma IDs and status are in the [manifest](../../theorem-manifest.md). No established ID or physical theorem is relabelled.

## Controls

The 34 Lean examples check absence of Float ring/field instances and cover exact acceptance, positive/negative output errors, NaN/Inf, negative tolerance, noncanonical words and modular aliases, zero/oversized strides, bad offsets, truncated buffers, oversized count/byte extent, actual strided views, padding outside the selected view, empty vectors, signed zero, subnormals including an error of $2^{-2148}$, cancellation and a derived mathematical error guarantee. All inputs are synthetic. The loaded-profile audit rejects nonstandard axioms and unqualified implementation replacements; compiled-code equality proofs do not certify the compiler or processor.

```bash
LEAN_NUM_THREADS=1 lake --no-cache --wfail build ProjectKoios.Numerics.Blas.DotProduct
lake env lean -j 1 tests/lean/CheckedDot.lean
./scripts/check-pins.py
LEAN_NUM_THREADS=1 bash scripts/audit.sh
```

## Concrete application gate

The selected [KSD isolated-band three-term curvature case](../ksdft2effmass/applications/periodic1d-isolated-band/curvature/capture.md) was inspected read-only. Its coefficients and real result are retained as decimal tokens, but no computed weight words or separate signed imaginary curvature output were found in the package/referenced locators. An existing owner amendment also records an unresolved historical source-manifest correlation defect. No synthetic payload or reconstruction closes that gap; a fresh owner-managed capture would be new evidence requiring separate authorization, not recovery of the historical run. The mathematical checker above remains implemented and unchanged; actual-case acceptance remains open.

## Still open before native or application acceptance

- [ ] Bind original byte data and exact byte order to the supplied words, including result provenance and producer/parser behavior.
- [ ] Bind the arithmetic views to actual buffer contents, capacities, allocation, alignment, ownership/aliasing, pointers, ABI and native conversions before enabling any FFI call.
- [ ] Record concrete backend/compiler identity and qualify any compiled acceptance path independently; the current native FFI stays unlinked and unexecuted.
- [ ] Add an actual owner data consumer/certificate; the current runtime scientific-certificate count remains zero.
- [ ] Bind KSD's real/complex curvature components, stored weights, coefficient representation, derivative identity, omitted tail, reciprocal coordinates, units and conditioning separately. This dot-product bound alone is not an effective-mass certificate.

No scientific calculator, benchmark, owner repository mutation, publication or release is performed by this slice. AD and the matrix-product FFI extensions remain outside it.
