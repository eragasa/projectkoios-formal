# KSD source, runtime and evidence bindings

[KSD program](../index.md) · [Theory](../theory/index.md) · [Numerics](../numerics/index.md) · [Applications](../applications/index.md)

**Scope:** attach one encoded proposition to the actual owner model/API/data/algorithm. This is not a universal runtime wrapper, importer, catalog or execution system.

## Source inspection and existing support

The inspected KSD checkout is branch `work/monograph-current-library-capabilities`, commit `4835e7bf9161729cc8f0537bcc13db083896a6ae`, with 112 short-status entries. Specifically inspected paths match that commit; dirty siblings, ignored state, directory presence and runtime behavior are not thereby authenticated. All source links below are commit-pinned, not live branch links.

| Owner source | Required correspondence |
|---|---|
| [Physical specification][physical-spec] | Actual parent, geometry, units, state/spin/charge branch and interpretation. |
| [Numerical specification][numerical-spec] | Mesh/SCF/valley/mass/Wannier protocols, stopping criteria and provenance—not a completed calculation. |
| [`electronic_structure/sampling.py`][sampling] | Cartesian `2π/alat` coordinates and weights; represented checks versus exact inventory/normalization. |
| [`periodic1d/isolated_band/calculate.py`][isolated-calculator] | Finite parents, transform/truncation/direct-fit composition and withheld/diagnostic reference objects. |
| [`analysis/hopping_diagnostics.py`][hopping-diagnostics] | Actual scalar/complex curvature accumulation, units and imaginary-tolerance interpretation. |
| [`periodic1d/isolated_band/verify.py`][isolated-verifier] | Independent recomputation scope and NumPy reduction versus the producer's loop. |
| [`solid_state/hopping_transforms.py`][hopping-transforms] | Centered transform/reconstruction, representatives, phase, normalization, dimensions and support. |

Reuse the [calculation-family inventory](../inventory.md), [higher-rank plan](../../../BandGauge/higher-rank-composite-band-formalization-plan.md), [owner audit](../../../audit/source-owner-repositories.md) and existing [lattice/Fourier crosswalk](../../../BandGauge/ksdft2effmass/finite-periodic-lattice-matrix-least-squares-crosswalk.md). Finite frame/compression/gauge, ordered spectral, Fourier/Parseval, support, folding/spin and resolvent results already exist under their manifest assumptions; do not restart them or infer runtime applicability.

## Statement-to-implementation checklist

- [ ] For each selected claim, record source repository/branch/commit/path/dirty-state limits, exact model/algorithm and literature version/locator, existing Lean declaration, assumption delta and remaining obligation.
- [ ] Authenticate represented dimensions, integer representatives, axes/order, basis/gauge, geometry, units, scalar reference, dtype and coefficient provenance before identifying runtime data with exact objects.
- [ ] Refine the actual operation schedule, initial values and failure behavior; distinguish logical model execution, compiled code, backend/library behavior, software tests and checked result certificates.
- [ ] Preserve exact algebra versus approximate premises: numerical Hermiticity, orthonormality, rank, eigensolver order, gap and loop closure are not exact facts merely because tolerances pass.
- [ ] Keep retained source/run evidence and independently recomputed results distinct; no chronology/hash/replay flag establishes mathematical or scientific correctness by itself.
- [ ] Treat external QE/Wannier90 adapters and serialization/provenance/workflow infrastructure as explicit boundaries only where a selected proof needs them. Inventorying package modules is not verification of every legacy/supporting subsystem.

## Certificate boundary

Reuse the existing [external matrix/frame contract recommendation](../../../BandGauge/ksdft2effmass/authenticated-external-matrix-frame-binding-contract.md) and [exact direct-matrix specification](../../../../specification/certificates/exact-direct-matrix/index.md) when they fit the selected proposition. V1 is historical; v2 is frozen but unimplemented and synthetic/source-neutral. There are **zero checked KSD runtime certificates**. Do not silently introduce a new schema, restart a synthetic fixture or infer producer verification from one checked result.

## Integration gate for every production slice

- [ ] Pin consumed source/revision/locator and library/API identity; reuse reading artifacts and keep canonical source/acceptance authority with its owner.
- [ ] Add semantic declarations with accurate kinds/IDs, exact manifests/crosswalks, complete proof companions and truthful schematics; do not rename established propositions to fit a task tree.
- [ ] Compile affected modules/consumers and the smallest relevant audit; check pins, admissions/axioms, links/rendering and source/generated-state preservation. A dependency/root change triggers the full-build gate.
- [ ] Report assumptions and remaining source/physical/numerical gaps; keep author review, independent/human acceptance, publication and scientific validation separate.

**Exit:** a bounded source/API/refinement or checked-evidence binding for a named application—not blanket Python, compiler, solver, material or package verification. All runtime-owner edits, dependency changes, protected execution and Git/publication actions remain separately scoped.

[physical-spec]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/specification/ksdft2Effmass.physical-specification.v1.md
[numerical-spec]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/specification/ksdft2Effmass.numerical-specification.v1.md
[sampling]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/python/src/ksdft2effmass/electronic_structure/sampling.py
[isolated-calculator]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/python/src/ksdft2effmass/periodic1d/isolated_band/calculate.py
[hopping-diagnostics]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/python/src/ksdft2effmass/analysis/hopping_diagnostics.py
[isolated-verifier]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/python/src/ksdft2effmass/periodic1d/isolated_band/verify.py
[hopping-transforms]: https://github.com/eragasa/ksdft2effmass/blob/4835e7bf9161729cc8f0537bcc13db083896a6ae/python/src/ksdft2effmass/solid_state/hopping_transforms.py
