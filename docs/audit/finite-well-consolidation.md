# Bounded finite-well consolidation

This record documents the authorized construction → full spectral analysis → retained reduction consolidation. Declaration status remains exclusively in the [root manifest](../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding); this page is a provenance/path crosswalk, not a second status ledger.

## Source identities and limits

The receiving checkout is `/Users/eugene/repos/projectkoios-formal`, branch `v2/physlib-units`, HEAD `21b2599fb65dc175fd586e8275839ca49935e144`. Its 1,006-file pre-consolidation candidate, including untracked Units/sine/retained/product work, was snapshotted before edits. No staging, commit or push is part of this operation.

The read-only source is `/Users/eugene/worktrees/projectkoios-formal-mathematics-layout`, branch `work/finite-matrix-layout`, observed HEAD `546c454c9597b329dc960af8d14e973ca0853d4c`, at 2026-12-13T13:59:35Z with 45 visible tracked/untracked status entries; ignored state is excluded. The two adopted files are untracked working candidates, not claimed contents of that commit. No Git merge, branch-history import, owner mutation or whole-layout adoption is performed.

| Adopted same-owner working file | Observed SHA-256 |
|---|---|
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/DirichletProblem.lean` | `bd66d671725aba95ae34b17a64cba036f210907414b085b95a6725384b441a08` |
| `ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/TimeEvolution.lean` | `0e413eb265a5810c0ea533262b82face46c19db0653a5f4b646ef6c77cc0a140` |

Their declarations, IDs, propositions and proof bodies are retained. Declaration-ID metadata, field documentation, schematic headings and explicit placement notes are normalized locally. The preserved scalar stencil/spectrum modules are moved from the receiver's own candidate rather than overwritten from the other tree. The inherited centered-stencil warning is not silently repaired during this consolidation.

## Ownership/path crosswalk

| Previous receiving path | Consolidated owner | Preservation boundary |
|---|---|---|
| `QuantumMechanics/Piab1d.lean` | `FiniteMatrix/QuantumMechanics/InfiniteSquareWell.lean` | narrow subject initializer; no old-path façade |
| `QuantumMechanics/FiniteDifference/CenteredDirichlet1D.lean` | `FiniteMatrix/FiniteDifference/CenteredDirichlet1D.lean` | same mathematical bodies, names and IDs |
| `QuantumMechanics/Piab1d/{FiniteDifference,Spectrum,Units,SineBasis,RetainedControl}.lean` | `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/` with the same basenames | established semantic namespaces, IDs and propositions remain |
| `QuantumMechanics/PiabNd/Rectangular.lean` | `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/{RectangularProblem,RectangularSpectrum}.lean` | actual construction separated from product spectral analysis; declaration blocks retained |
| Source-mirrored architecture pages and `proofs/QuantumMechanics/{Piab1d,PiabNd}/` companions | corresponding `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/` locations | bibliography/proof content preserved; exact literal path/link transport, no Markdown reflow |

Paths in this table are beneath `ProjectKoios/` unless explicitly marked otherwise. Active imports, script targets, manifest/compendium ownership and relative links follow the actual owner. Historical audit prose remains attached to its original source-tree observation; previous isolated receipts are not relabeled integrated evidence.

The same-path generic `Mathematics/Analysis/InnerProductSpace/PiL2.lean` candidate in the other worktree is not copied. The receiver's product-vector mathematical code is preserved, with only its module-docstring consumer locator updated; the scalar trigonometric helper receives the same documentary locator correction. The earlier orthonormal-extension file is byte-preserved at its established `Mathematics/ForMathlib/Analysis/InnerProductSpace/PiL2.lean` owner. Thus both results remain without overwriting either proof or importing the unrelated broad Mathematics migration.

## Exact mathematical correspondences

For the adopted one-dimensional well, $L=b-a$, $m$ is its own mass and the explicitly tagged SI action has value the existing scalar `Constants.ℏ`. `WellParameters` proves equality of the actual quantity-factory matrix with `DirichletGrid.hamiltonianMatrix`, and proves the original node is $a+L(j+1)/(N+1)$. The energy and normalization correspondences in `SpectralDecomposition` retain the old unnormalized sine mode rather than renaming it normalized.

The full normalized counting basis defines the square matrix $U$. Actual columns and native basis unitarity yield $HU=U\operatorname{diag}(E)$ and the named reconstruction $H=U\operatorname{diag}(E)U^\dagger$ for the same constructed parent. In the established eight-node control, $J$ is proved to be exactly the first three columns of this $U$; its original exact-range projection and retained compression remain downstream, not replacements for the parent or full basis.

For the adopted rectangular well, grid data add only positive interior counts. The widths, common mass and scalar action come from the same adopted well/context. Each axis is an existing one-dimensional `DirichletGrid`. The translated positions are proved identical to those actual axis points, and the parent action is proved equal to the sum of their actual Hamiltonian actions. Canonical matrix representation and the preserved complete product basis give the full square reconstruction, allowing energy degeneracy without sorting tuple labels.

```mermaid
flowchart TD
    adopted["One adopted Physlib well and actual finite construction"]
    correspondence["Explicit parameter/offset/operator correspondences"]
    spectral["Actual full normalized basis<br/>square U and same H = U diag(E) U†"]
    retained["Proper selected columns J of that same U<br/>exact retained range, projector and J†HJ"]
    evolution["Preserved finite-target dynamics for that same H"]
    adopted --> correspondence
    correspondence --> spectral
    spectral --> retained
    adopted --> evolution
```

## Subsequent bounded proof-structure pass

After this consolidation, the authorized first-pass refactor preserves every established name, ID and proposition while cutting the construction layer's remaining local spectral dependency. The four unchanged canonical mode/energy/eigen-equation declaration blocks move from `DirichletProblem` to `SpectralDecomposition`; unchanged Hermiticity moves from `TimeEvolution` to `DirichletProblem`, retaining its `FM-ISW-EVOLUTION-LEM-001` ID. Three unchanged complexification/periodic comparison blocks move from `FiniteDifference` into `Spectrum`, removing the legacy twisted-cycle/Dirichlet-mode/exponential-mode import chain from construction rather than merely excluding a file named Spectrum. `TimeEvolution` explicitly imports analysis for its mode-phase results; splitting core dynamics from spectral evolution remains deferred. The historical adoption hashes above and `AUD-VAL-198` are not relabeled current source identities.

The new Mathlib-only `Mathematics/Analysis/InnerProductSpace/Spectrum.lean` helper derives diagonal coordinates, intertwining and reconstruction from native complete orthonormal bases and actual intrinsic action. Both adopted-parent spectral owners use it after proving their concrete intrinsic normalized-state equations. The four existing intertwining/reconstruction propositions are unchanged, but their proof bodies intentionally change to share this substantive representation passage. No spectral endpoint carrier, operator replacement, energy sorting, retained-selector generalization or broad layout migration is introduced. [AUD-SRC-072](source-library-provenance.md#aud-src-072) records exact local/library provenance; [AUD-VAL-199](trusted-base-audit.md#aud-val-199) records descendant targeted evidence and reuse of, not replay/extension of, the prior exact-tree whole-build receipt.

## Subsequent bounded Lean-practice improvement

[AUD-SRC-073](source-library-provenance.md#aud-src-073) and [AUD-VAL-200](trusted-base-audit.md#aud-val-200) record the separately authorized successor: the existing nonzero-mode statement reuses normalized sine nonvanishing/scaling, and algebraic basis coordinates are factored below the unchanged orthonormal statements. The actual 1D/rectangular intertwining consumers use `Basis.matrix_intertwining`; orthonormality remains for the adjoint inverse. This changes the earlier preserved nonzero-mode proof body, not its attached proposition/ID, so historical adoption-byte/body observations above are not claims of current binary identity. The scoped scalar-stencil/spectrum docstring and `lemma`-keyword cleanup likewise preserves all existing IDs and propositions. No further owner-source adoption or path migration is performed.

## Validation and remaining boundaries

Fresh integrated source/pin identity, required whole-build evidence for changed roots/import ownership, affected validation, axiom/admission coverage, controls, source/style/import checks and visually inspected companions are recorded in `AUD-VAL-198`, separately from earlier isolated `AUD-VAL-194`–`197`. Source identity/adaptation is `AUD-SRC-071`. The private source-preservation and validation packet is `/private/tmp/projectkoios-isw-consolidation.9p6p__03/`.

The explicit SI specialization is not runtime word/unit authentication or a new coherent physical-constant implementation. No continuum Hamiltonian/domain/state/measure or sampling bridge is imported from the other worktree. Its unrelated continuum, layout and generic Mathematics candidates remain there. Native sorted-spectrum identification, higher-dimensional retained-cutoff/degeneracy policy, residual adapters, numerical tolerances and scientific acceptance remain separate. Runtime scientific-certificate count remains zero.
