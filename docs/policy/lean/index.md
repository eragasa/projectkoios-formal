# Lean source placement

This page explains how to choose a source location. [Formal conventions](../../conventions.md#adopted-library-namespace-mirroring) remain authoritative for mirroring and promotion. The [scientific-layer architecture](../../architecture/scientific-layers.md#responsibilities-and-semantic-homes) records current paths and prospective groupings separately.

## Mathematics and legacy `ForMathlib` paths

`ProjectKoios/Mathematics/` is organized by mathematical subject. For new files, mirror the relative Mathlib subject path, including the filename where there is an appropriate counterpart. For example, `Mathlib/Analysis/Matrix/PosDef.lean` gives the relative layout `Analysis/Matrix/PosDef.lean`. Import the upstream definitions you need; do not copy their files. The file path does not determine the declaration namespace or the future owner.

The legacy Lean modules formerly under `ProjectKoios/Mathematics/ForMathlib/` now live directly under `ProjectKoios/Mathematics/`. When updating an old import, remove `ForMathlib` and consult the migration record for modules whose filenames also changed. Declaration names and stable IDs are unchanged. The corresponding proof dossiers now live directly under `proofs/Mathematics/` and keep their theorem-ID filenames. Historical records and pins still identify their original revisions and paths; see the [migration record](../../audit/mathematics-path-migration.md).

## What stays in other subject areas

- **Physics:** Use the physical subject for states, operators, and assumptions specific to a model. `ProjectKoios/Physics/` is a target grouping; the present subject paths remain in use.
- **Papers:** Use `ProjectKoios/Papers/<Work>/` for a work-specific argument or adaptation, such as binding the projected-trial matrices to SMV's equations. Cite the reusable proof in its owning module.
- **Numerics:** Use `ProjectKoios/Numerics/` for machine arithmetic, decoding, and checker soundness. An exact matrix inequality can stay in Mathematics even when a numerical checker uses it. Checker soundness does not establish where the checked words came from.

## Ownership transfer is separate

Record any intended transfer in a separate ownership or migration document, not in a directory name. The subject mirror says where the code fits; it does not say that Mathlib or any other repository will take it. A proposed destination does not authorize moving code, renaming imports, or submitting it upstream.
