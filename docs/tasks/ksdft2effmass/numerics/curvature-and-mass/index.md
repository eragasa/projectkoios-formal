# Curvature estimators and numerical effective-mass error

[Numerics map](../index.md) · [Band geometry](../../theory/band-geometry/index.md) · [Current scalar slice](../../applications/periodic1d-isolated-band/curvature/index.md)

**Inputs:** an identified continuous band/interpolant, selected expansion point, physical coordinate convention and justified regularity. A finite energy table alone is insufficient.

## Checklist

- [ ] Distinguish analytical hopping differentiation, finite-difference stencils and local polynomial fits; record their actual radius, order, coordinate and sample/evaluation uncertainties.
- [ ] Derive derivative-weighted coefficient/truncation bounds for the selected support; do not substitute unweighted Fourier power or finite-mesh energy agreement for a Hessian estimate.
- [ ] For numerical differentiation, account for step-size amplification of energy/coordinate error, truncation bias and cancellation. A smaller stencil is not automatically more accurate.
- [ ] For fitted curvature, include fit conditioning, sampling/window selection and parent-band uncertainty, not only a reported optimizer residual.
- [ ] Carry reciprocal-basis, energy, length and $\hbar$ conversion into the physical inverse-mass quantity before comparing units or literature values.
- [ ] Bound scalar/matrix mass inversion only on a justified nonzero/nonsingular curvature region; separate sign/positivity, degeneracy and uncertainty near a flat band.
- [ ] Compare the producer's actual scalar/complex loop and verifier's NumPy reduction through distinct [execution contracts](../arithmetic-execution/index.md), not exact-real reassociation.

**Exit:** a derivative/mass-estimator error statement for a specified model and implementation boundary. No converged silicon mass, valley selection, physical validation or authenticated runtime certificate is assumed.
