# Selected curvature case — retained-data gate

[Curvature task](index.md) · [Implemented word-level checker](../../../../numerics/dot-product.md) · [Source inspection](../../../../../audit/source-owner-repositories.md#aud-src-057)

**Status: blocked on missing execution data.** The authorized read-only selection and owner query are complete. No original runtime word trace was identified in the inspected package or its referenced provenance. No byte parser, actual-case Lean certificate, new numerical execution or native/backend correctness claim is promoted by this record. The runtime scientific-certificate count remains zero.

## Selected existing case

Owner: `ksdft2effmass`, `/Users/eugene/repos/ksdft2effmass`, branch `work/monograph-current-library-capabilities`, inspected HEAD `4835e7bf9161729cc8f0537bcc13db083896a6ae`. There were 325 visible dirty entries repository-wide, none in the selected package; ignored state is not certified. This is current inspection identity, not authenticated historical execution identity.

Package: `calculations/ICMSEP2026/conference/paper_1/isolated-band/`; calculation ID `icmsep2026.paper1.periodic1d.isolated-band.v1`; result schema `ksdft2effmass.periodic1d.isolated-band-calculation-result.v1`. The selected record is `range_study` with `maximum_range = 1`, ordered `retained_representatives = [-1,0,1]`, and the corresponding `retained_hopping_blocks`, not the different `direct_fit` coefficients.

`result.json` has SHA-256 `c7262e3527a58dfd8fe237fa495549c53a1a65f3e46a98ed6d40673f14b6a394`. Its real curvature token is `1.6875063472076284`; the maximum-imaginary token is `3.4312709899414135e-17`. These were inspected as JSON number strings, not converted to runtime floats or recomputed. All 13 base package seal entries and all five documentation-amendment seal entries match their current referenced bytes. Hash matches establish those byte identities only.

## Source mathematics and actual interface

The monograph `chapters/isolated-band-fourier-reduction.tex`, lines 581–599, labels `eq:training-isolated-reduced-curvature` and `eq:training-isolated-physical-curvature`, states the finite positive-phase formula

$$
E_R(\kappa)=\sum_m e^{2\pi i m\kappa}t_m,
\qquad E_R''(0)=-(2\pi)^2\sum_m m^2t_m,
\qquad E_{kk}''=G^{-2}E_{\kappa\kappa}''.
$$

Those mathematical weights are not automatically the computed binary64 weights. Current `analysis/hopping_diagnostics.py:312–328` starts with complex zero, computes `-((2.0 * np.pi * float(representative)) ** 2)` inside the ordered loop, multiplies the complex coefficient and accumulates. It returns only `float(curvature.real)` and the aggregate `max(max(abs(sample.imag)), abs(curvature.imag))`. Current `isolated_band/verify.py:444–456` instead uses a NumPy vectorized square/product/sum. An exact-real identity does not establish floating-point equivalence of those executions.

| Retained / observed | Missing qualification |
|---|---|
| Ordered representatives and decimal real/imaginary coefficient tokens | A checked wire-to-word/source-selection binding; no raw word export was observed. This is not a claim that decimal serialization necessarily lost coefficient precision |
| Real curvature token | A checked token/word binding and the complete complex result before projection |
| Maximum-imaginary aggregate | It does not determine the sign or exact value of the discarded imaginary curvature; neither zero nor the maximum may be substituted |
| Input, software, source and seal records | They do not supply the missing computed weight words or authenticate the exact historical operation trace |
| Current source loop and verifier | They are inspected implementation contracts, not proof that the current tree generated the historical result |

`software.json` records dirty execution HEAD `1c9a2f7719b64758a1e7ede4b867acb420a2b6ab`. `protocol-amendment.json`, SHA-256 `61154a7de04b0facd85058cfa78255435bfb1df7e2bba00a99ea62d4209812a5`, separately records a source-manifest correlation defect involving identified M1 commit `ee89d347`; its cause is not established. It explicitly says the documentation-amendment source manifest is **not** asserted to identify the producer of the retained result. The original source manifest also omits `analysis/hopping_diagnostics.py`. Most current inspected source/dependency files differ from the historical manifest, which is not itself evidence of new corruption; they are later source observations, not a repaired execution history.

## Smallest prospective owner capture

This is a request for a **new, separately identified wire-replay capture**, not reconstruction of missing old values, replacement evidence for the old run or authorization to run anything. If it consumes the retained JSON coefficients, that origin and the actual decoding behavior must be recorded explicitly. Its output must not overwrite, reseal or relabel the historical package.

The owner must instrument one genuine analyzer invocation at the operation site, preserving the evaluated expression, term order and dtype, rather than generating a parallel weight formula in Formal. Required observations are:

- Actual three computed weight words, including signed zero, in the recorded representative order: 24 binary64 bytes.
- Actual three complex coefficient operands as ordered real/imaginary binary64 words: 48 bytes.
- Actual final complex accumulator **before** real projection and max aggregation: 16 bytes.
- Actual initial complex accumulator and dtype/order information; retaining its two component words adds 16 bytes.
- Exact original result/input selection, ordered representatives, explicit byte order/format/component layout, actual source closure including the analyzer and serializer, and runtime/dependency identities. Hashes identify these inputs but are not correctness or chronology proofs.

The final-sum numerical payload is 88 bytes; including the initial accumulator gives 104 bytes, excluding provenance. Per-term products/partial accumulators are needed only if a later claim verifies a particular recurrence or rounding schedule. An a posteriori final-sum certificate does not by itself verify that recurrence, FMA behavior or compiled implementation.

The proposed work is local and bounded to three weighted terms plus the analyzer's existing comparison-sample evaluation. It requires no plane-wave or finite-difference eigensolve, fitting, FFT campaign, plotter, external calculator, QE, Wannier90, native BLAS/LAPACK binding, dependency installation or old-result rewrite. Owner implementation details must be reviewed before execution; no new runtime or competing calculation is owned by Formal.

## Lean exit and non-substitutable controls

After genuine data exist, reuse the existing FloatLib/LeanCert checker for real and imaginary component dot products, with exact byte-to-word and source-selection proofs and explicit rational arithmetic tolerances. The old imaginary-residual criterion is not automatically an arithmetic-error budget. Preserve weight-formation, coefficient-representation, omitted-tail, coordinate, unit, physical-model and conditioning errors as separate obligations.

Malformed length/byte-layout, nonfinite values, wrong result and source-order binding must have rejecting controls. **A numerical dot bound cannot detect every permutation:** equal weights or jointly reordered operands can preserve the exact sum. Order rejection therefore needs a checked correspondence to the selected source labels/positions/bytes, not merely another dot-product tolerance check.

No synthetic bytes can close this retained-data gate. A new capture may support a new accepted arithmetic result; it cannot retroactively certify the historical run or establish effective mass, solver convergence, backend conformance or scientific acceptance.
