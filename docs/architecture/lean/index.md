# Lean source documentation

This tree mirrors the **current repository-owned Lean source paths**. For a source file `ProjectKoios/<Subject>/<Module>.lean`, the corresponding module documentation is `docs/architecture/lean/ProjectKoios/<Subject>/<Module>.md`. Relative subject paths, spelling and case follow actual source files, not a proposed future layout or declaration-namespace guess.

A module page documents its source's mathematical/physical role, actual declarations, imports/consumers, significant assumptions and source provenance. It is supplementary documentation, not a duplicate theorem-status ledger or replacement for the owning module's Lean-native docstrings and proof schematic. An absent page means documentation is not yet mirrored, not that the source is absent or unproved.

## Mirrored modules

| Current Lean source | Mirrored module documentation |
|---|---|
| `ProjectKoios/OperatorReduction/FiniteFrame.lean` | [FiniteFrame — semantic retained states, selected subspace and right gauge](ProjectKoios/OperatorReduction/FiniteFrame.md) |
| `ProjectKoios/OperatorReduction/FrameRepresentation.lean` | [FrameRepresentation — coordinate binding and matrix right action](ProjectKoios/OperatorReduction/FrameRepresentation.md) |
| `ProjectKoios/BandGauge/Alignment/FiniteFrame.lean` | [Legacy frame-coordinate algebra — unchanged public API](ProjectKoios/BandGauge/Alignment/FiniteFrame.md) |
| `ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean` | [LocalDensity — deferred DFT track](ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md) |

Only the listed modules have mirrored pages from these bounded inspections; this is not complete coverage of the Lean tree. No `Math/`, `Physics/` or per-work Papers source move is performed by documenting a module. When an authorized source path changes, update its mirror with the same exact path mapping and review all inbound links rather than retaining a misleading old-path facade.

## Separate architectural and planning documents

- [Scientific layer cake](../scientific-layers.md): semantic roles, target grouping and source attribution, not mirrored module implementation documentation.
- [Lean verification architecture](../lean-verification.md): general mathematical/checker responsibilities and planned byte/conformance boundaries.
- [Deferred local-XC migration draft](../../tasks/dft/kohn-sham/local-xc/index.md): future DFT mapping, not the current architecture pilot or an implemented source module.
- [Module layout](../../module-layout.md), [declaration manifest](../../theorem-manifest.md) and [Lean code standards](../../lean-code-standards.md): existing ownership, status and documentation authorities.

Do not place one-off migration plans, generic verification architecture or documents for nonexistent target modules in this mirror. General plans belong in the appropriate `docs/tasks/` subject; architecture decisions belong outside the mirrored module tree.
