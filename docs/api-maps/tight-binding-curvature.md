# Scalar tight-binding curvature — adopted-model map

## Source and model

The mathematical route is **existing Physlib chain / Alpha Bloch symbol → exact scalar dispersion → derivatives → reciprocal-coordinate conversion**. The word-level numerical checker is downstream; it does not supply this model. Physlib/PhyslibAlpha stay pinned at `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd` with actual namespaces `CondensedMatter`, `CondensedMatter.Bloch` and `CondensedMatter.Crystal`—not a parallel local state or Hamiltonian system.

| Adopted source | Existing declaration / role |
|---|---|
| Core `Physlib/CondensedMatter/TightBindingChain/Basic.lean` | `CondensedMatter.TightBindingChain`, its actual Hilbert space, Hamiltonian, quantized wavenumbers, `energyEigenvalue` and `hamiltonian_energyEigenstate` |
| Alpha `Crystal/BrillouinCoordinates.lean` | `CondensedMatter.Crystal.brillouinPoint` and `brillouinPoint_apply`: positive phase $e^{2\pi i\kappa m}$ |
| Alpha `Bloch/PointSymmetry.lean` | `CondensedMatter.Bloch.hoppingSymbol`, `entry`, `hoppingSymbol_apply` and `isHermitian_hoppingSymbol` |
| Alpha `Bloch/TightBindingChain.lean` | `CondensedMatter.TightBindingChain.hoppingMatrix` and `hopping_hoppingMatrix`: actual finite hopping action agrees with the core chain Hamiltonian in localized coordinates |
| Alpha `Bloch/FiniteBloch.lean` | Finite periodic Bloch/spectrum route uses a **negative** character; do not silently identify it with the positive-phase symbol for general coefficients |

KSD's mathematical source is `docs/publications/research-monograph/chapters/isolated-band-fourier-reduction.tex:581–599` at inspected owner HEAD `4835e7bf9161729cc8f0537bcc13db083896a6ae`, labels `eq:training-isolated-reduced-curvature` / `eq:training-isolated-physical-curvature`, SHA-256 `14b65a4f60910db278ec5ac2fb95d4e1033ee3e72bc956fca2615cc578296583`. This locates a working-source statement; it does not authenticate the historical runtime producer.

## Implemented exact-model extension

[`CondensedMatter/Bloch/ScalarDispersion.lean`](../../ProjectKoios/CondensedMatter/Bloch/ScalarDispersion.lean) uses the existing finite hopping family on `Fin 1 → ℤ`, one orbital and its actual integer coordinate $m=r(0)$. It proves

$$
B(\kappa)=\sum_r c_r e^{2\pi i\kappa m_r},\qquad
B'(\kappa)=\sum_r (2\pi i m_r)c_r e^{2\pi i\kappa m_r},\qquad
B''(0)=-(2\pi)^2\sum_r m_r^2 c_r.
$$

This is `CM-BLOCH-SCALAR-THM-001`, with supporting first/second derivatives, the separate real-projected diagnostic, exact-Hermitian reality and coordinate-chain-rule lemmas. For $P_G(k)=B(k/G)$, $P_G''(k)=G^{-2}B''(k/G)$. The Lean identity is total at $G=0$, where the function is constant; physical use requires a nonzero reciprocal scale. No matrix-entry Hessian is promoted to a multiorbital band Hessian.

[`CondensedMatter/TightBindingChain/Dispersion.lean`](../../ProjectKoios/CondensedMatter/TightBindingChain/Dispersion.lean) is the real non-Audit consumer. It embeds the **existing** chain's $E_0$ and $-t$ coefficients into the adopted lattice/matrix carrier, proves the cosine symbol and its equality to core energy eigenvalues at the existing quantized momenta, and proves its actual finite hopping action through Alpha's existing operator bridge. With site spacing $a>0$ and $G=2\pi/a$,

$$
B(\kappa)=E_0-2t\cos(2\pi\kappa),\qquad
P_G(k)=E_0-2t\cos(ka),\qquad P_G''(0)=2ta^2.
$$

The last identity is `CM-TB-DISP-THM-001`. Core nonzero site count is inherited, with no extra $N\ge3$ assumption. Continuous off-grid values are a dispersion extension, not new finite-chain eigenvalues. The hopping parameter may have either sign; no positive-mass or band-minimum conclusion is included. Units/calibration are not enforced by real scalars.

The intended promotion homes are the matching Alpha `Bloch/ScalarDispersion.lean` and `TightBindingChain/Dispersion.lean`, with corresponding semantic namespaces. This is local staging, not an upstream port or acceptance. Existing `SolidState/TightBinding` tetrahedral results and namespaces are untouched.

## Finite truncation and the actual KSD range predicate

For the same supplied coefficients and finite displacement sets $S\subseteq F$, `CM-BLOCH-SCALAR-LEM-018`–`020` and `THM-002` prove

$$
|B_F''(0)-B_S''(0)|\le (2\pi)^2\sum_{r\in F\setminus S}m_r^2|c_r|.
$$

[`BandGauge/Bloch/ScalarHopping.lean`](../../ProjectKoios/BandGauge/Bloch/ScalarHopping.lean) is the genuine source-specific consumer. It embeds paired positions of an ordered integer/complex coefficient inventory into the existing Alpha carrier, proves actual coefficient extraction under uniqueness, and proves selection of positions equals displacement filtering. Strictly increasing labels match `BlockHoppingModel1D`; the actual `BlockHoppingTruncator1D` predicate is $|m_i|\le R$, without coefficient changes or refitting. `BG-KSD-SCALAR-THM-001` and `LEM-006` bound complex and reported real curvature errors by the omitted $m_i^2|c_i|$ sum. No exact Hermitian hypothesis is needed for this diagnostic bound.

The inspected M1 `complete_transform.representatives` has 64 labels `-32,…,31`. `BG-KSD-SCALAR-DEF-003`, `LEM-007`–`009` fix $m_i=i-32$, prove range one selects positions `31,32,33` with labels `-1,0,1`, and prove its exact real curvature is $-(2\pi)^2(\operatorname{Re}c_{31}+\operatorname{Re}c_{33})$. Coefficients remain supplied exact parameters; neither the JSON bytes, their original runtime values nor the retained output is Lean-authenticated. The source/parser/Float and historical provenance gates remain open.

This is a finite comparison-model corollary of the derivative formula, not an attributed monograph tail theorem, infinite-tail estimate or continuum convergence result. The source's unweighted omitted block $\ell^2$ diagnostic is not this squared-displacement $\ell^1$ budget. Empty selections are covered mathematically but are rejected by the actual runtime model contract. No Nyquist completion, integer re-lifting or boundary half-weight is inserted. The existing scalar dossier is extended with complete proofs; no separate dossier is created for the triangle inequality or each specialized lemma.

## Exact distinctions and remaining obligations

- [x] Adopted scalar symbol, finite first/second derivatives, real projection, exact-pairing reality and reciprocal-coordinate identities.
- [x] Existing chain parameters, core quantized eigenvalues and actual Alpha finite hopping/eigenstate action, with the physical curvature benchmark.
- [x] Bind the source's paired exact coefficient parameters, fixed integer lifts and actual range predicate to the Alpha family, including the inspected M1 64-label specialization. This is a parameterized mathematical/source crosswalk, not a byte-to-value certificate. Finite cyclic classes still do not determine off-grid derivatives.
- [ ] Supply actual byte/parser/runtime correspondence. The [selected retained case](../tasks/ksdft2effmass/applications/periodic1d-isolated-band/curvature/capture.md) still lacks a complete original execution trace. A fresh capture has not been run or authorized by this analytic task.
- [x] Prove the same-coefficient nested finite-support curvature-error bound and its source range-mask/real-diagnostic consumer.
- [ ] Bound coefficient representation/perturbation, computed weight/π errors, interpolation, subspace/solver and coefficients beyond the supplied finite model separately; prove any needed infinite-sum differentiability rather than infer it from the finite result.
- [ ] Supply band-edge, reciprocal/energy/length scales, nonzero curvature/conditioning and the appropriate Planck relation before interpreting inverse mass. No silicon/material validation follows.

Exact Hermitian pairing is a hypothesis, not a consequence of a small imaginary residual. The real-projected identity is valid even when the complex symbol is not real. A symmetric real nearest-neighbour chain does not silently replace the actual rounded complex KSD coefficients, and its Fourier-sign cancellation is not a general convention bridge.

## Evidence

The [manifest](../theorem-manifest.md) records exact declaration kinds and propositions; `CM-BLOCH-SCALAR-LEM-001`–`017` and `CM-TB-DISP-LEM-001`–`006` remain supporting lemmas, while the two principal curvature results retain `THM` presentation. Complete [scalar](../../proofs/CondensedMatter/CM-BLOCH-SCALAR-THM-001-scalar-curvature.tex) and [chain](../../proofs/CondensedMatter/CM-TB-DISP-THM-001-chain-curvature.tex) companions contain full mathematical proofs and pinned-source citations. Each owning Lean module includes a source-defined Mermaid schematic.

[Exact-model controls](../../tests/lean/BlochCurvature.lean) check the signs and $2\pi$ factor, nonreal coefficients, real projection, empty support, oriented/degenerate reciprocal scales, existing chain action and representative aliasing. Their bounded loaded-module audit excludes numerical/FFI libraries and accepts only standard Lean axioms. Initial source and validation scopes are [`AUD-SRC-058`](../audit/source-library-provenance.md#aud-src-058) / [`AUD-VAL-178`](../audit/trusted-base-audit.md#aud-val-178); the finite truncation/source-inventory extension is [`AUD-SRC-059`](../audit/source-owner-repositories.md#aud-src-059) / [`AUD-VAL-179`](../audit/trusted-base-audit.md#aud-val-179). No calculation, eigenvalue solver, native backend, source owner mutation, canonical promotion or scientific acceptance is performed by this model-level proof.
