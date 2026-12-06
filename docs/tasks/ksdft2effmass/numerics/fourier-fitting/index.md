# Fourier transforms, truncation and parameter-fitting numerics

[Numerics map](../index.md) · [Hopping theory](../../theory/hopping-reduction/index.md) · [Model adequacy](../../theory/model-adequacy/index.md)

**Scope:** actual centered transforms, reconstruction, support selection and direct/least-squares fits. An analytical finite Fourier theorem does not establish NumPy route agreement, numerical rank or conditioning.

## Checklist

- [ ] Freeze phase, FFT shift, normalization, integer representatives, axes, dtype, complete sample inventory and support semantics for each producer/verifier route.
- [ ] Bind runtime inputs to the existing exact Fourier/Parseval/least-squares inventory; separate quotient arithmetic from physical reciprocal geometry.
- [ ] Distinguish a complete-grid DFT, support truncation, over/underdetermined least squares and roughness-regularized band interpolation. Shared Fourier form does not make their algorithms identical.
- [ ] Analyze numerical rank/conditioning, data perturbations, solver residuals and reconstruction error; distinguish training and withheld observables and preserve leakage between error channels.
- [ ] Retain direct omitted/nononsite sums where required. Subtracting independently rounded large totals may not resolve a small tail or curvature difference.
- [ ] Treat nonlinear physical/orbital parameter fitting separately from linear coefficient fits; distinguish local stationarity, global optimality, parameter identifiability and model-class limitation.
- [ ] Specify which independent routes share inputs/reference conventions before claiming agreement, and give their distinct rounding schedules an explicit [arithmetic contract](../arithmetic-execution/index.md).

**Exit:** one owner-specific transform/fit/refinement statement tied to the current API, not a new Fourier runtime, broad optimizer guarantee or scientific model-selection result.
