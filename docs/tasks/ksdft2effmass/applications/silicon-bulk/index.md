# Bulk silicon: KS to Wannier/operator to reduced bands

[Applications](../index.md) · [Parent models](../../theory/parent-models/index.md) · [Bloch/Wannier](../../theory/bloch-wannier/index.md)

**Selected owner branch:** pristine diamond-structure Si, PBE/declared pseudopotential and internally consistent geometry, scalar-relativistic non-SOC bulk pilot, then an orthogonal $sp^3s^*$ reduction. The [physical/numerical specification links](../../runtime-bindings/index.md) define the actual choices; this plan does not modify them.

## Checklist

- [ ] Research the specific Slater–Koster/Vogl orbital model, symmetry conventions, parameters and source equations before binding the abstract tetrahedral structure-factor/block algebra. The 1D scalar source review is not that full model derivation.
- [ ] Fix primitive/supercell geometry, atom/orbital ordering, units, target subspace/windows and physical branch; keep PBE parent-model error distinct from numerical/reduction error.
- [ ] Bind KS/QE outputs and Wannier90 conventions through reviewed provenance and actual subspace/operator assumptions, not an eigenvalue table or executed command alone.
- [ ] Identify the bulk Wannier/reduced spaces, gauge/orbital correspondence, projection leakage and truncation/fitting maps before comparing operators or bands.
- [ ] Apply ordered spectral bounds with their actual norms and rank normalization; separate withheld bands, global/valley gaps and local derivative observables.
- [ ] Locate the selected conduction valley and physical reciprocal axes before interpreting longitudinal/transverse masses; no zone-center training curvature is automatically a silicon mass.
- [ ] Develop the needed [curvature/error](../../numerics/curvature-and-mass/index.md) and convergence statements without reporting unspecified calculation values as results.

**Exit:** a particular mathematical/specification/implementation binding or error statement relative to the selected parent. QE/Wannier90 calculations, convergence acceptance and material validation require separately authorized owner work.
