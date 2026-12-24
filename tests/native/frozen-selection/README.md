# Opt-in frozen-window selector capture and Lean replay

This is a small engineering pilot, not a solver implementation or a scientific calculation package. It calls the existing `FrozenOuterWindowSelector.execute` in `projectkoios-operator-reduction` at immutable commit `8d0ef5ee92f703685b7093ac5feee654a5be5711`, with one direct NumPy `eigh` backend call per case. The owner repository remains read-only. No backend, default dependency or production integration is adopted by Formal.

## Fixed scope

Supply the KSD-authored `frozen-window-rank-three/fixture.json` with SHA256 `10925dfe6b58e9b1482bfc8463dffee5c46080fab89575a952aae86c12dd8852`. Its two cases have a five-dimensional ambient basis, a four-column outer window and retained rank three. Gapped weights are $3/4,1/4$; tied weights are $1/2,1/2$. The fixed squared raw-Gram budget is $2^{-72}$ and the combined score budget is $2^{-36}$, corresponding to the authored unsquared $2^{-36}$ Gram tolerance. Budgets are not tuned after observing a return.

`capture.py` requires an existing Python 3.14 environment with NumPy. It checks the owner commit and source bytes, then supplies the owner's required abstract-backend adapter. It captures actual input matrices, the exact backend operand and the returned coefficient columns as row-major little-endian binary64 complex pairs. Each candidate is 192 bytes. No output repair, eigenvector replacement, retry or reference-frame substitution occurs. The captured eigenvalue estimates and cutoff gap are diagnostics, not certificate witnesses. New output directories must not already exist.

## Explicit local run

From the Formal repository, with the paths chosen explicitly:

```sh
PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /path/to/existing/numpy/python -B tests/native/frozen-selection/capture.py \
  --owner-root /path/to/projectkoios-operator-reduction \
  --fixture /path/to/frozen-window-rank-three/fixture.json \
  --output /new/private/capture

PYTHONDONTWRITEBYTECODE=1 /path/to/python -B \
  tests/native/frozen-selection/render_replay.py \
  --capture /new/private/capture --output /new/private/replay

LEAN_NUM_THREADS=1 lake env lean -j 1 -DwarningAsError=true \
  /new/private/replay/Replay.lean
```

Do not install a runtime or rerun a numerical calculation merely to reproduce a pure proof check. A retained replay can be checked without NumPy or the numerical producer once its imports are built. These commands do not transmit data or alter the owner repository; local execution authorization is still required for a new capture.

## Independent witness checking

The replay generator is an untrusted proposal tool for these two fixed fixtures. It requires a diagonal, positive decoded column Gram; otherwise it fails instead of inventing a fallback. It proposes $W$ from the exact conjugate columns divided by their diagonal Gram entries and $P=CW$. Fixed dual factors are independent of the numerical eigenvalues. The Lean checker rechecks all equations and budgets using exact rational complex arithmetic, then its soundness theorem supplies the selected-range, raw-Gram and score conclusions. The generic checker is not restricted to diagonal column Grams; that restriction belongs only to this small proposal tool.

The generated controls reject a zero Gram budget for the actual nonexact gapped columns, a forged inverse, a nonfinite candidate and a feasible but suboptimal gapped range. A distinct synthetic tied optimizer also accepts. These synthetic controls are explicitly distinguished from the two actual numerical returns. There is no comparison against a unique tied reference projector.

The source/audit records identify the concrete local engineering capture and its checker. No generated payload, replay, PDF, log or runtime environment is committed here. Pure deterministic controls in `tests/lean/FrozenSelection.lean` run in the ordinary audit; these opt-in tools do not. Neither a word certificate nor a source checksum authenticates a producer, proves all NumPy behavior, fixes a physical basis, or establishes scientific/publication acceptance.
