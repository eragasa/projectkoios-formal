# Operator-reduction benchmarks and pre-DFT representations

[Task index and priorities](../index.md#current-priority) · [Reference-model applications](../ksdft2effmass/applications/reference-models/index.md) · [Operator/frame theory](../ksdft2effmass/theory/operator-alignment/index.md)

**Status:** planning record for the operator's proposed first arXiv methods paper and a pre-DFT representation endpoint. The benchmark families and representation goals are the direction; the precise case inventory, Hartree–Fock capstone, scientific claims and publication scope still need to be frozen. This document does not establish novelty, completed implementations, numerical evidence or publication readiness.

**Priority:** operator reduction is current. Hartree–Fock (HF) is a useful staging target, not a logical prerequisite for DFT or plane-wave representations. Existing DFT/HK/KS results remain preserved and future/deferred; this plan does not resume their expansion or the local-XC migration.

## Start here

**Freeze the first 1D Dirichlet-box benchmark contract using [the common protocol](protocol.md#first-contract-to-freeze).** Identify the physical parent, computational representation, retained states, actual reduction rule, aligned comparison and observable before selecting additional mathematical implementation or numerical execution. Source acquisition/transcription/notes gaps remain with their maintained owners; use the existing citation-first sequence rather than another reading pipeline.

The [root task index](../index.md#current-priority) is the single cross-track execution queue. The subject pages below hold scientific detail and later options; an unchecked item is not a parallel instruction to start every case.

## Scientific question and proposed paper contribution

Develop one operator-reduction method across controlled quantum reference systems, rather than a catalogue of textbook solutions. The proposed central question is: **can one reduced Hamiltonian reproduce both the spectrum and the aligned operator action of a declared parent model, within stated tolerances?** A different candidate independently optimized for each criterion does not answer that common-candidate question.

The existing [model-adequacy proof companion](../../papers/gauge-constrained-model-adequacy/README.md) provides related exact compatibility logic, with its own historical snapshot and limitations. Reuse appropriate results after checking their actual assumptions. Do not silently rename, merge or promote the working `Ragasa2026A` source into this proposed paper.

Compression, orthonormal bases and $J^*HJ$ are established mathematics, not a novelty claim by themselves. The paper must identify what the actual reduction procedure, comparison criterion, error analysis or scientific findings add, through citation-first source review and nontrivial benchmarks. A first-arXiv intention is not authorization to submit or publish.

## Subject map

| Detail page | Role and scheduling boundary |
|---|---|
| [Common protocol](protocol.md) | Immediate first-box specification and the reusable case contract; not execution approval |
| [First 1D box specification and proof list](box-1d.md) | Source-qualified $D=8$, $M=3$ mathematical case, exact existing-proof reuse and thirteen concrete obligations; no numerical run or new theorem claim |
| [Benchmark ladder and current support](benchmarks.md) | Box, Bloch cell and oscillator in 1D/2D/3D, then hydrogen; cases are not all active or fully formalized |
| [Representation tracks](representations.md) | Physical space → computational basis → retained model; distinct localized-orbital metric and plane-wave/Bloch obligations |
| [HF endpoint](hartree-fock.md) | Frozen-reference Fock reduction before self-consistent reduced HF; conditional helium capstone, H₂ later |
| [Wannier-to-Dirac proof idea](../../proposed_proofs/wannier-dirac-reduction.md) | Later candidate: bound the local Dirac approximation to a two-band Wannier model separately from the Wannier interpolation error |

## Milestones and first-paper gate

1. Freeze the common benchmark contract and the meaning of Bloch box; begin with one concrete 1D Dirichlet box, then reuse the 1D oscillator work.
2. Exercise state/observable comparison and a genuinely nontrivial reduction in 1D, not only exact eigenbasis compression.
3. Develop the periodic/Bloch representation track and the localized-orbital metric track as distinct inputs to the shared reduction method.
4. Extend to 2D/3D with explicit tensor/degeneracy assumptions; add the hydrogen bound-state case at its actual source/proof status.
5. Add one frozen-reference HF example after basis, density and integral contracts are ready; decide separately whether self-consistent reduced HF belongs in the first paper.
6. Freeze the manuscript's actual contribution, selected cases, claims, references and evidence before any publication decision. Complete formalization of every continuum model is not silently assumed, nor is a kernel-checked finite core called scientific validation of the whole study.

**Planning exit:** a reviewed case inventory and first bounded benchmark specification, with both representation tracks and the HF staging boundary explicit. A paper-ready claim additionally requires source comparison/novelty review, completed case-specific proofs and/or clearly delimited analytic inputs, appropriate scientific/numerical evidence and separate publication authorization. The intended paper is one methods study, not a novelty badge for each textbook identity or supporting lemma.

## Ownership and protected actions

Formal owns mathematics, proofs, source/API bindings and checked refinement/certificate soundness. Scientific/runtime owners retain model specifications, algorithms, calculations and interpretation; PhysKit owns reusable runtime physical representations/units/geometry, Numerics/Optimization the relevant algorithms/backends, and References/Ingestion/Notes source custody, transcript production and reading notes. Reuse those owner surfaces rather than implementing another framework here.

This plan authorizes no new scientific run, SCF/eigensolver/FFT/QE/Wannier90 execution, native linking, dependency/toolchain change, source-owner mutation, stage/commit/push, remote/worktree operation, scientific-validation claim, arXiv submission, publication or release. Those are separately scoped actions. No DFT expansion, old-API migration, new paper namespace or rekeying of existing working publications follows from documenting this direction.
