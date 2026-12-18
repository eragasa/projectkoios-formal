# Higham: numerical certification follow-ups

**Status:** Proposed, not an execution queue. Keep Higham’s §2.3 Lemma 2.4 as the exact reference for spectral clipping. The [word-level clipping checker](../../ProjectKoios/Numerics/Certificates/PositivePart.lean) targets that construction, not an arbitrary operator-norm minimizer; none of the alternatives below replaces it.

Source: [Higham (1986)](https://eprints.maths.manchester.ac.uk/694/1/high86p.pdf), DOI `10.1137/0907079`, inspected PDF SHA-256 `fc82b1617805593ef30c767a5a764ff9c2c854f77c9969eba55008608cc399a4`. See the [source audit](../audit/source-literature.md#aud-src-074) for the exact §2.3 crosswalk.

## FFI binding for spectral clipping

The [synthetic native pilot](../../tests/native/positive-part/README.md) exercised one fixed 2×2 complex packet ABI with `LAPACKE_zheev`, bound the supplied input/returned snapshots to exact checking, and replayed acceptance and output-corruption/layout rejection in the kernel. This does not bind a production owner or general matrix layout.

For a production call, bind a single owner implementation and ABI. Specify component order, endian interpretation, dimensions, byte extents and strides, and whether transport copies or freezes the results. Prove the original-byte and view contract for the supported packet, qualify the native capture boundary, and require the consumer to use the checked snapshot. A correct word-level theorem, a returned Boolean, and successful native execution are each insufficient on their own.

The [packed certificate handoff](../tasks/numerics/spectral-clipping.md) now implements exact rational weighted Gram generation and independent verification for the same output claim. Broader layout support, production ownership and provenance, pivoting or resource bounds, and any separately specified tolerance-based feasibility claim remain open. A rounded eigensolver result can still fail exact positivity. Do not silently replace a failed output, weaken the current contract, or infer runtime acceptance rates from synthetic fixtures.

## Alternative diagonal-shift certificate

Higham explicitly mentions $-\lambda_{\min}(A)I$ in §2.3 for negative $\lambda_{\min}$ (printed p. 1162 / PDF p. 4). Formalize this as a separate operator-norm minimizer; in the already-PSD case use zero. For the later implementation extension, certified endpoints $\ell\le\lambda_{\min}(A)\le u$ imply that $s=\max(0,-\ell)$ produces an exact PSD shift and pays at most $u-\ell$ beyond the minimum. The enclosure-to-near-optimality argument is a project proof proposal, not a statement attributed to Higham.

For a rounded candidate, check unchanged off-diagonal entries and actual decoded diagonal increments $d_i$. Given $d_i\ge\max(0,-\ell)$ for every index, PSD follows from the order bound; for a nonempty matrix the cost is $\max_i d_i$. A nonzero Rayleigh witness can provide the upper spectral endpoint; a lower endpoint needs a separate checked order bound. Reject an increment that rounded down below the guard. The shift may be singular and can change positive eigenvalues; it does not certify closeness to the clipped matrix.

## Exact Newton convergence and finite-precision certification

Higham §3.2, Eqs. (3.1), (3.7)–(3.10) and Theorem 3.1 (printed pp. 1165–1166 / PDF pp. 7–8): formalize the square nonsingular inverse-adjoint iteration, the scalar transform $q_{k+1}=q_k^2$ in fixed singular-vector coordinates, preservation of nonsingularity, convergence to the unitary factor of the original input, and the printed operator-norm bounds. Keep scaling and the practical stopping rule of §§3.3–3.4 separate.

Higham §4 (printed pp. 1168–1169 / PDF pp. 10–11) gives a conditional *a posteriori* backward-error test for his Newton-based Algorithm Polar, not a general stability proof for it. Formalize the printed model and its conditions separately from a particular implementation. A later FFI certificate must bind actual solves/outputs, control any omitted rounding terms and address the chosen stopping rule. Near-unitarity is insufficient; a useful check also needs consistency with the original input and its positive factor. Forward error requires a perturbation bridge such as the separately pending §2.4 Theorem 2.5 under its own assumptions. None of these plans is a native execution receipt or scientific-validation claim.
