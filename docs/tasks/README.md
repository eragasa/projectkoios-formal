# Tasks

**Start with the [priority queue](index.md#current-priority).** It owns cross-track ordering; directory order, historical phase numbers and unchecked subject checklists do not create another execution queue.

The active programme is [operator reduction on controlled quantum benchmarks](operator-reduction/index.md). The immediate deliverable is [one 1D Dirichlet-box benchmark contract](operator-reduction/protocol.md#first-contract-to-freeze), not a new numerical run or a full DFT implementation.

## Directory guide

- [`operator-reduction/`](operator-reduction/index.md): current programme; [protocol](operator-reduction/protocol.md), [benchmarks](operator-reduction/benchmarks.md), [representations](operator-reduction/representations.md) and [staged HF](operator-reduction/hartree-fock.md).
- [`ksdft2effmass/`](ksdft2effmass/index.md): detailed supporting theory/numerics/binding inventories and later material applications; select individual leaves, not the whole tree at once.
- [`numerics/`](numerics/index.md): shared numerical support needed by a selected case.
- [`lean-checked-physics/`](lean-checked-physics/index.md): selected physical-model, units, geometry and runtime-refinement support.
- [`lean-docstrings-update/`](lean-docstrings-update/README.md): affected-module documentation and a retained migration checklist, not a competing first priority.
- [`dft/`](dft/index.md): future/deferred DFT/HK/KS/XC work and reading plans; preserve existing results.
- [`icme/`](icme/index.md): long-term scale architecture and later multiscale bridges.

Task documents are plans, not theorem-status, numerical-evidence, scientific-acceptance or publication records. Organizing them authorizes no scientific execution, owner mutation, dependency change, stage/commit/push, publication or release.
