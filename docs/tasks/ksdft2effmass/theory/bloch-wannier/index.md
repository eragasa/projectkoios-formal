# Bloch subspaces and Wannier representations

[Theory map](../index.md) · Depends on a declared [parent](../parent-models/index.md).

**Scope:** periodic fibers, retained spectral spaces, frames, projection/disentanglement and localized representations. Scalar energy interpolation is not a Wannier-function construction.

## Reuse and sources

Reuse the existing finite-rank analytic-parent, frame/projector/compression and gauge-loop work listed in the [Formal inventory](../../inventory.md). Prior-reading targets include the original Wannier/Bloch-localization and composite-band/disentanglement literature; the [bounded scalar-curvature source review](../../applications/periodic1d-isolated-band/curvature/sources.md) reviews only its explicitly listed windows, not this whole theory.

## Checklist

- [ ] Specify periodic/Bloch-fiber domains, spectral window, band/cluster, gaps and the required regularity. Finite sampled separation does not prove a global gap.
- [ ] Distinguish square unitary gauge changes from rectangular retained-space isometries and disentanglement; retain projection/leakage/reconstruction error.
- [ ] Prove required smoothness, sewing and admissible frame-family properties under their actual assumptions; do not infer smooth eigenvectors from ordered eigenvalues alone.
- [ ] Identify conditions for localization and any topological obstruction. Rapid numerical decay is not an existence or exponential-localization theorem.
- [ ] Reconcile actual Wannier90 matrix/overlap/phase/weight conventions with the represented objects, without treating execution or a small residual as an exact premise.
- [ ] Keep finite-mesh gauge-loop identities, phase branches, nonzero-overlap hypotheses and continuum topology distinct.

**Exit:** a source-reconciled retained-subspace/representation statement with explicit parent and localization limits. Feeds [alignment](../operator-alignment/index.md), [hopping reduction](../hopping-reduction/index.md) and the composite/physical applications; it does not recreate Wannier90.
