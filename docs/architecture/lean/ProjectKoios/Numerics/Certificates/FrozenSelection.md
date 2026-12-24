# Frozen-window selector-output certificates

Source: [`FrozenSelection.lean`](../../../../../../ProjectKoios/Numerics/Certificates/FrozenSelection.lean). Namespace: `ProjectKoios.Numerics.Certificates.FrozenSelection`. The [declaration manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Certificates/FrozenSelection.md) owns exact status; the [complete dossier](../../../../../../proofs/Numerics/NUMERICS-FROZEN-SELECTION-THM-001-selector-output.tex) supplies the mathematical proof.

## What is certified

A numerical selector returns window-coordinate columns $C$, not a proof-bearing orthonormal frame. The checker bounds their squared Frobenius Gram defect and separately certifies a Hermitian idempotent projector $P$ onto their exact decoded range. It verifies $WC=I_r$ and $CW=P$ with an untrusted rational witness $W$, proving the rank and trace are $r$. It does not replace the original output words with $P$, orthonormalize them, or claim their raw Gram is exactly identity.

The input score is recomputed as $Z=B^\dagger(\sum_jw_jN_j)B$ from finite-word outer and neighbor matrices and explicit rational weights. It checks the exact outer Gram, neighbor Hermiticity/idempotence and nonnegative weights. Common basis identity and the association of logical words/weights with a runtime call remain packer obligations. Weight normalization is not required.

A checked dual identity $Z=tI+R^\dagger R-S^\dagger S$ supplies $U=rt+\operatorname{Re}\operatorname{tr}(R^\dagger R)$. Generic projector trace positivity proves every rank-$r$ orthogonal competitor has score at most $U$. For selected score $L=\operatorname{Re}\operatorname{tr}(PZ)$ and exact raw score $v=\operatorname{Re}\operatorname{tr}(C^\dagger ZC)$, the combined check is $|v-L|+(U-L)\le\varepsilon$. Thus the selected score is within $\varepsilon$ of the optimum, and the raw score is within $\varepsilon$ of every value in $[L,U]$, which encloses any attained optimum. This does not certify a separately rounded trace calculation.

## Reuse and boundaries

The reusable trace lemmas live in the existing generic [matrix Ky Fan staging module](../../../../../../ProjectKoios/Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean). They use native Mathlib star-square factorization, positive congruence and cyclic trace, with no local physics/paper dependency. The certificate consumes these exact facts and the existing complex binary64 decoder. Neither a numerical eigenvalue list nor an estimated gap appears in acceptance. Different projectors may accept at a tied cutoff; no general gap-uniqueness theorem is added.

The [synthetic Lean controls](../../../../../../tests/lean/FrozenSelection.lean) include zero-budget acceptance, feasible-but-suboptimal range rejection, malformed witness and nonfinite-word rejection, distinct tied optimizers, and the empty logical carrier. The [opt-in capture/replay tools](../../../../../../tests/native/frozen-selection/README.md) call the external selector through its supplied-backend interface. Native capture is never run by the ordinary audit driver; pure Lean controls are.

[Source `AUD-SRC-086`](../../../../../audit/source-library-provenance.md#aud-src-086) and [validation `AUD-VAL-239`](../../../../../audit/trusted-base-audit.md#aud-val-239) record the bounded local synthetic capture and current proof replay. The capture is engineering evidence, not a production mesh, certified physical window, solver refinement, publication package or scientific-validation claim. The source-defined Mermaid schematic is owned by the Lean module.
