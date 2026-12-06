# KSD scientific-theory work packages

Part of the [KSD program](../index.md). These are mathematical model/bridge tasks, not claims that the current Python package or physical approximations are verified.

| Package | Inputs | Supplies |
|---|---|---|
| [Parent models](parent-models/index.md) | Physical specification, geometry, units, domains and selected branch | A declared reference problem and realization. |
| [Bloch/Wannier](bloch-wannier/index.md) | Periodic parent, spectral window, gap/regularity assumptions | Subspaces, frames and represented operators with explicit projection error. |
| [Alignment](operator-alignment/index.md) | Comparable spaces/frames, overlap and energy-reference data | Aligned operators and separately controlled frame/subspace errors. |
| [Hopping reduction](hopping-reduction/index.md) | Represented field, actual mesh/characters and support | Fourier/hopping model and reconstruction/locality statements. |
| [Model adequacy](model-adequacy/index.md) | Declared model class, observations, norms and witnesses | Identifiability/error/decision statements, not an automatically valid fitted model. |
| [Band geometry](band-geometry/index.md) | Differentiable band/cluster and coordinate convention | Curvature, Taylor and inverse-mass statements under their actual hypotheses. |
| [Impurities](impurity-operators/index.md) | Aligned host/defect operators and extraction convention | Defect operator, locality and spectral conditions. |
| [Continuum](continuum-reduction/index.md) | Host band-edge data, impurity model, scaling and embedding | A specific approximation theorem, not an assumed effective-mass endpoint. |

A finite supplied-data result can proceed before a full physical parent theorem, but must retain that supplied-data boundary. [Numerical contracts](../numerics/index.md) and [runtime bindings](../runtime-bindings/index.md) then address approximations and actual implementations; they do not silently discharge the mathematical or physical hypotheses.

Every package must first locate prior source statements and adequate pinned Lean APIs. Local construction/proof work needs a semantic home and real consumer, not a duplicate carrier or assumed endpoint structure.
