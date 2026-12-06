# Parent discretization, meshes and sampling

[Numerics map](../index.md) · [Parent models](../../theory/parent-models/index.md)

**Inputs:** a declared physical/model parent and the actual finite plane-wave, finite-difference, supercell or external-calculator representation. The representation is not the parent operator by definition.

## Checklist

- [ ] Bind basis/grid/cell construction, boundary conditions, kinetic normalization, potential sampling and discrete inner product to exact represented objects.
- [ ] Separate basis/grid/box/supercell cutoffs; prove selected consistency, stability and convergence/error statements rather than formalizing observed refinement trends.
- [ ] Distinguish SCF integration meshes, high-symmetry paths, valley-local stencils, Wannier grids and withheld tests. A dense path is not an SCF integration rule.
- [ ] Reconcile complete centered product meshes, reciprocal basis, endpoint/Nyquist choices, weights and normalization; finite checks on arrays do not establish exact inventory equality.
- [ ] Connect quadrature to the actual scalar product/observable and units. Reuse [native trapezoidal analysis and the numerical owner bridge](../../../numerics/index.md), rather than duplicate it.
- [ ] Track finite-supercell images and defects as a separate approximation; periodic dopant arrays are not isolated impurities without a justified limit.
- [ ] Carry represented coordinate/node errors and evaluation regularity into sampling bounds; exact grid formulas do not prove every rounded node is distinct or admissible.

**Exit:** one finite-parent/sampling error contract for a named [application](../../applications/index.md), with exact source identity and an explicitly open implementation boundary where appropriate.
