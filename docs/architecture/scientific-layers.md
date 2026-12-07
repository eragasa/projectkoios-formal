# Scientific layer cake: mathematics, physics and computation

**Status: operator-authorized architectural direction, documented without a Lean migration.** This page separates scientific semantics; the [language architecture](index.md) separately describes implementation and evidence channels. It changes no declaration, assumption, proof status, dependency or scientific-acceptance claim. Existing paths remain valid; prospective paper leaves are not implemented merely because they appear below.

## Two axes, not a continuum-versus-computer split

Scientific role and mathematical representation are different axes. Generic mathematics, physical models, representation/approximation bridges and application bindings have different responsibilities. Independently, their objects may be continuous, exact discrete/finite, or finite-precision. Numerical analysis is exact mathematics about approximation and algorithms; it is not synonymous with running floating-point code.

| Scientific role | Continuous / continuum objects | Exact discrete / finite objects | Numerical and finite-precision questions |
|---|---|---|---|
| Mathematics | topology, differentiation, distributions, function spaces and operator theory | finite sums, matrices, lattices, exact transforms and algorithm specifications | consistency, convergence, stability, conditioning, rounding models and checker soundness |
| Physics | continuum Hamiltonians, fields, densities, domains and boundary conditions | lattice models, finite physical systems and discrete symmetries | selected representations, physical scales, observables and justified use of approximation bounds |
| Representation / application bridges | identification of the source model and its admissible states | actual basis, projection, mesh, cutoff, selected coefficients and ordered data | correspondence to the exact model, error composition and authentic implementation/data bindings |

“Continuous” is a property with a specified topology; “continuum” identifies a model's underlying domain. Neither is a synonym for noncomputable or infinite-dimensional. A finite orbital family may consist of functions on continuum space. A finite hopping inventory can define a smooth function of continuous momentum. Conversely, a finite matrix may be an exact physical model or an approximation to another model. Its type alone does not distinguish those roles.

An exact lattice model need not be a discretization of a continuum model. That connection requires a separately justified model-reduction or approximation bridge. The same rule applies to finite-dimensional physical systems: do not add an unproved continuum parent merely to fit the diagram.

## Responsibilities and semantic homes

The operator's target grouping is `ProjectKoios/Math/` for Mathlib-shaped subjects, `ProjectKoios/Physics/` for Physlib/PhyslibAlpha-shaped subjects, `ProjectKoios/Numerics/` for machine-arithmetic/refinement concerns, and one `ProjectKoios/Papers/<Work>/` layer for work-specific argument formalizations, including `KohnSham1965/` and `Ragasa2026a/`. Authorship and contribution/source relations do not define separate `Papers/` and `Publications/` Lean responsibilities. The library name is **Mathlib**. `Math/` and `Physics/` are target filesystem groups, not directories or code migrations introduced by this documentation pass. Current subject paths and the existing staging/promotion rules remain in force until a bounded implementation/layout amendment establishes their mapping.

These are responsibilities, not catch-all theorem modules or a demand to move every file into a `Continuous/`, `Discrete/` or global `Physics/Finite/` directory. A subject may span several regimes; classification follows its actual declarations and assumptions, not its filename or scalar type.

| Layer | Owns | Location / boundary |
|---|---|---|
| Exact mathematical foundations | source-neutral continuous and discrete mathematics | target `Math/<Mathlib subject suffix>`; current `Mathematics/ForMathlib/` staging and adopted Mathlib remain unchanged; no local physics or paper imports |
| Exact physical models | model-specific states, observables, operators, units and physical assumptions | target `Physics/<Physlib or PhyslibAlpha subject suffix>`; current `QuantumMechanics/`, `CondensedMatter/`, `DensityFunctionalTheory/` and other adopted-carrier bindings remain unchanged |
| Representation and approximation | actual maps between models/carriers, projection, basis reconstruction, discretization, truncation and their hypotheses | cohesive semantic subject modules; distinguish an exact representation identity from an approximation/error theorem |
| Numerical mathematics | algorithm specifications and justified consistency, stability, convergence, conditioning and residual/error bounds | adequate adopted mathematical APIs or subject-shaped extensions; physical instantiations depend on this mathematics, not the reverse |
| Finite-precision semantics and certificates | modeled arithmetic, exact/interval decoding, rounding and reduction errors, fail-closed acceptance and soundness | existing `Numerics/` subjects and certificate implementations; modeled words do not establish host-FPU or native-backend conformance |
| Application binding | source-specific conventions, units, support, coefficient identity, source-to-model instantiation and qualified evidence | cohesive Koios-specific leaves and crosswalks; work-specific argument implementations in `Papers/` regardless of author; no new runtime service or replacement model |
| Runtime and scientific use | execution, numerical production, empirical adequacy and interpretation | existing owner repositories; Formal consumes explicit checked evidence without taking over their runtimes or scientific acceptance |

The mirror is the **relative semantic subject path**, not a copied library or an extra `PhyslibAlpha` declaration namespace. Record the actual target library, revision, file and namespace; core and Alpha are different source/maintenance tiers. Do not pretend a proposed DFT subject already exists upstream or force distinct source homes into a colliding flattened path. Filesystem/module paths and declaration namespaces are separate Lean choices: no grouping decision silently renames existing semantic declarations.

There is no global `Physics/Finite/` layer. Keep finite systems and finite representations in the relevant physical subject, mirroring actual upstream placement where adequate. Core Physlib's `QuantumMechanics/FiniteTarget.lean` is an example of a finite physical subject; a finite KS trial-space matrix belongs with its KS representation bridge. Neither should move into a common bucket merely because both use finite indices.

`Numerics/` has no single upstream mirror. Reuse appropriate Mathlib exact-algorithm/analysis results, the qualified FloatLib arithmetic semantics and selected LeanCert bounds/checker APIs. Library extensions identify their real upstream home; local composition/refinement and data/implementation bindings stay Koios-owned. This does not authorize wholesale adoption of those libraries or another floating-point, interval, state or backend framework. Existing `Numerics/Certificates/DotProduct.lean` and `Numerics/Blas/DotProduct.lean` illustrate supplied-word soundness and checked strided-view binding, not native BLAS execution verification.

Numerical-analysis results that are purely mathematical retain their native mathematical promotion home even when a physical application motivated them. A statement specifically about an adopted physical carrier remains a physics-facing binding. Extract reusable mathematics only when it has an actual consumer and a justified native API; do not manufacture generalized wrappers or duplicate Mathlib to make every diagram box contain a new module.

## Dependency direction

In this **prospective dependency diagram**, `A → B` means “A may depend on B.” It is not a claim that all depicted modules exist or that the current repository has passed a new whole-tree import audit. Source attribution and runtime evidence are not extra import edges.

```mermaid
flowchart TD
    papers["Work-specific argument formalization<br/>all authors, identified work/version and contribution"]
    application["Application / representation bindings<br/>actual model, units, basis, selected data"]
    physics["Exact physical models<br/>continuum and lattice / finite systems"]
    approximation["Numerical and approximation mathematics<br/>exact algorithms, stability and error"]
    arithmetic["Finite-precision semantics / checker soundness<br/>not native execution correctness"]
    mathematics["Reusable exact mathematics<br/>continuous analysis and discrete algebra"]

    papers --> application
    papers --> physics
    papers --> approximation
    papers --> mathematics
    application --> physics
    application --> approximation
    application --> arithmetic
    physics --> mathematics
    approximation --> mathematics
    arithmetic --> mathematics
```

Reusable mathematical foundations must not import a local physical model or paper leaf. Reusable model definitions must not depend on a particular paper/publication instantiation or runtime implementation. Generic arithmetic/certificate soundness stays independent of a particular physical application; the application combines it with the physical binding. Independent subject modules need not import every lower box. Appropriate existing semantic dependencies remain the guide, not a universal base class or a mandatory linear import chain.

Work-specific arguments may depend on reusable mathematics or explicitly cited results from another work, but source-independent foundations must not depend back on work leaves. New combinations or original derivations do not retroactively become conclusions from the cited earlier sources. Existing namespace roots and source-facing modules are not silently reclassified or moved by this policy; any incompatible current dependency needs a bounded migration review, not a forwarding facade.

## Work-specific arguments and attribution

[`ProjectKoios/Papers/`](../../ProjectKoios/Papers/README.md) is the single repository-wide work-specific layer, including the documentation-only [`Higham1986/`](../../ProjectKoios/Papers/Higham1986/README.md) crosswalk and prospective `KohnSham1965/` and `Ragasa2026a/` leaves. Different authorship, faithful reuse, adaptations, alternative proofs and original contributions must be explicit provenance—not a duplicate `ProjectKoios/Publications/` Lean hierarchy. A folder does not establish canonical identity, full-paper coverage, novelty, published status, empirical adequacy or permission to publish.

The Higham leaf introduces no work-specific Lean module, namespace, umbrella import, theorem alias or declaration migration. It records that Theorem 1.1 and the squared adaptation of Theorem 2.2 equation (2.4) are owned by reusable Mathlib-shaped matrix mathematics with independent proofs, while the established BandGauge Procrustes declarations remain application adapters in their semantic alignment module. Existing `BandGauge/Papers/Ragasa2026A/` is a candidate for the common work layer. The target label `Ragasa2026a` follows the operator's `Ragasa####[a-z]` pattern; no current path, uppercase `Ragasa2026A` namespace or stable ID is renamed. Other established source-facing paths remain intact. Every migration requires a bounded path/namespace/proposition/consumer/crosswalk review with affected validation.

A faithful paper implementation must map the actual mathematical argument and significant assumptions to the source, not merely encode or independently prove its conclusion. Proved expansions of implicit steps are legitimate when justified and recorded; stronger hypotheses, different proof methods, missing endpoints and adaptations must remain explicit. Scope may be a named argument or subset of statements without implying the whole paper is implemented; no new full-paper transcript gate is imposed. The existing source relations are unchanged—this is argument correspondence in the existing documentation, not a new fidelity registry or acceptance enum.

The same work layer can support a draft's original constructions and proofs, provided its actual work/version, argument scope and contribution history are identified. Original results and adaptations must not be mislabelled as faithful reproductions of an earlier source argument. This applies equally to Ragasa's work and other authors' work. Paper leaves are not import-only credit facades, copies of reusable mathematics, assumed endpoint packages, runtime services or storage for source-publication bytes. Reusable results retain citations/adaptation history after extraction and may serve many works without duplication.

The [reference crosswalk policy](../reference-crosswalk-policy.md) remains authoritative. Source authorship, Lean implementation authorship, formal proof checking, source fidelity and scientific acceptance are separate. Folder labels such as `KohnSham1965` are navigation names, not newly minted canonical References identities. A DOI, local `.bib` label or paper-shaped path does not resolve an unresolved identity. Modern extensions retain their own provenance instead of inheriting the date of the foundational paper.

## Current operator-reduction slice

**Operator reduction is current; DFT is future work.** The [semantic FiniteFrame source](lean/ProjectKoios/OperatorReduction/FiniteFrame.md) now binds a finite ordered state family to an independently specified retained subspace. Its [separate representation consumer](lean/ProjectKoios/OperatorReduction/FrameRepresentation.md) chooses ambient coordinates and proves the matrix correspondence. These local domain interfaces live under the operator-selected `ProjectKoios/OperatorReduction/` root, reuse native Mathlib data and proofs, and introduce no second Hilbert-space or operator framework. Finite retained rank does not imply finite ambient dimension, spatial discretization or finite precision.

The [established BandGauge coordinate module](lean/ProjectKoios/BandGauge/Alignment/FiniteFrame.md) still owns exact rectangular-matrix compression, reconstruction and right-unitary identities; its raw `ComplexFrame` alias is not the scientific frame object. This is a semantic distinction, not a rule inferred merely from which libraries a module imports. The native mathematical foundations, supplied physical state/subspace meaning and authenticated numerical data remain distinct. Finite matrix size does not put a subject in a generic `Physics/Finite/` bucket.

The existing [operator/frame alignment task](../tasks/ksdft2effmass/theory/operator-alignment/index.md) and compression/error consumers drive the current architecture work. Do not make future DFT foundations, the Kohn–Sham example or an XC-functional taxonomy a gate on this cone. Existing names, proof statements, working `Ragasa2026A` modules and source attribution remain unchanged; no mass migration is performed by these source mirrors.

<a id="kohnsham-worked-example"></a>

## Deferred Kohn–Sham worked example

**Kohn–Sham is a model/theory family; Kohn–Sham (1965) is a particular work by W. Kohn and L. J. Sham.** The source is *Self-Consistent Equations Including Exchange and Correlation Effects*, Physical Review 140, A1133–A1138, DOI `10.1103/PhysRev.140.A1133`. Exact source identities and the current partial formalization are already recorded in the [Kohn–Sham source/API map](../api-maps/kohn-sham-1965.md); this architecture does not create a new bibliographic authority or re-audit the paper.

The following is a role map of existing files, not a move plan or an expansion of their propositions. All paths in the first column are current. The mixed roles identify where future source-specific instantiation or genuine mathematical extraction might be useful; they do not declare every existing boundary ideal or require a full-file relocation.

| Existing module under `DensityFunctionalTheory/KohnSham/` | Actual role | Boundary to preserve |
|---|---|---|
| [`FunctionalDecomposition.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/FunctionalDecomposition.lean) | abstract real-valued functional bookkeeping with source-attributed exact remainder algebra | combines source (2.1)–(2.2); supplied functionals and an exact remainder do not realize physical kinetic/Hartree functionals or the local approximation |
| [`OccupiedOrbitals.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/OccupiedOrbitals.lean) | exact finite-index scalar density construction, with an arbitrary position carrier | finite occupied index does not discretize physical space; normalization, occupations and source spin conventions need their explicit hypotheses |
| [`ContinuumDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/ContinuumDensity.lean) | representative-safe continuum orbital/density binding using adopted $L^2$ and $L^1$ carriers | identities of equivalence classes and a.e. formulas are not unqualified pointwise identities |
| [`ContinuumSpinDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/ContinuumSpinDensity.lean) | exact spinor-to-scalar trace and normalization-dependent particle-count binding | reusable extension; not a complete formalization of the paper's spin treatment or a new spin–orbit Hamiltonian |
| [`FiniteBasisDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisDensity.lean) | exact finite-basis amplitude/density representation | source (2.9) supplies the occupied-density convention, not the finite-basis expansion, basis completeness or numerical solver |
| [`FiniteBasisSpinDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteBasisSpinDensity.lean) | analytical $L^2$/$L^1$ convergence transfer and exact coefficient-tail/particle-number deficit results | an oscillator approximation basis is not a KS eigenbasis; no SCF, energy or floating-point convergence follows |
| [`LocalDensity.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.lean) | local physical expressions with explicit source (2.3)–(2.10) correspondence and conditional calculus/algebra | local XC approximation is not the exact remainder; totalized integrals do not supply Coulomb finiteness; a supplied band balance is not derived spectral balance |
| [`AtomicOperator.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/AtomicOperator.lean) | actual atomic-unit core operator, domains, symmetry and a conditional selected closure | ESA remains an explicit premise; a solution predicate does not establish existence, lowest-level filling or SCF convergence |
| [`FiniteOperator.lean`](../../ProjectKoios/DensityFunctionalTheory/KohnSham/FiniteOperator.lean) | exact Hamiltonian/overlap matrices on supplied core-admissible trial functions and a weak residual bridge | finite matrix identity is not a discretization error bound, continuum spectral convergence, nonzero eigenstate or verified eigensolver |

Prospective work-specific leaves would live under `ProjectKoios/Papers/KohnSham1965/`, in namespace `ProjectKoios.Papers.KohnSham1965`, and consume the reusable physical/model modules. This prospective path is not created as an empty Lean package in this pass. It would own faithfully implemented, explicitly covered source arguments with reviewed original-equation/assumption correspondence, not merely theorem aliases or the reusable `DensityFunctionalTheory.KohnSham` theory family. The current partial map does not assert that every covered conclusion already reproduces the original argument. Later convergence or SCF papers require their own authors, source versions, locators and adaptation deltas; modern theorems must not be presented as results printed in 1965.

For example, source (2.9)'s density equation, its explicit scalar occupation adaptation, a generic finite basis expansion, an analytical coefficient-tail limit and a computed density array are five distinct claims. Their relationship must be stated through actual constructions and hypotheses, not inferred from the shared word “density.” Likewise, the exact weak matrix relation in `FiniteOperator.lean` must not silently become a numerical approximation theorem.

The [local-XC draft](../tasks/dft/kohn-sham/local-xc/index.md) records six declarations around source (2.3)/(2.7), their assumptions and native calculus dependencies, but is **deferred future DFT work**. Its earlier whole-file Physics candidate is not an approved semantic split or the current architecture pilot. It performs no code move and does not fill a Papers layer with duplicate theorem aliases. The [current LocalDensity module page](lean/ProjectKoios/DensityFunctionalTheory/KohnSham/LocalDensity.md) lives at its actual source-mirrored path under `docs/architecture/lean/`; the migration plan remains in tasks.

## Curvature cross-check

The [scalar Bloch/chain map](../api-maps/tight-binding-curvature.md) illustrates another hybrid: fixed discrete hopping labels determine an exact function of continuous momentum. The reusable finite-sum analysis, the Alpha hopping-symbol interpretation, the finite same-coefficient truncation estimate, the KSD ordered-inventory specialization, the supplied-word checker and authentic runtime output occupy different roles. Their current modules and declaration IDs remain unchanged. A parameterized exact coefficient binding is not original-byte or execution authentication, and a finite comparison-model bound is not an infinite/continuum-tail result.

## Bounded adoption and validation

1. Classify the proposed declaration's exact object, regime, scientific role and source relation before selecting a file; record mixed roles when needed.
2. Reuse adopted carriers and APIs; keep mathematical staging native-subject shaped and physical extensions in their matching semantic namespaces.
3. Use one work-specific `Papers/<Work>/` layer regardless of author; preserve exact argument scope, source fidelity/adaptations and contribution attribution there, in reusable modules and in the existing crosswalks.
4. Before moving an established declaration, identify its old/new path and namespace, exact proposition, stable ID, all affected consumers, companion/crosswalk links and the smallest meaningful migration. Do not change hypotheses or duplicate declarations to avoid a migration review.
5. Validate changed Lean modules, bounded consumers and audit targets when Lean actually changes; use the existing full-build escalation gates. The earlier architecture-only adoption needed no Lean compilation. The subsequently implemented `OperatorReduction/` interface and representation consumer have their own source/manifest/build evidence under `AUD-VAL-181`; no mass source migration or dependency change follows.

This is a documented dependency and attribution architecture, not an implemented import-boundary linter, migration engine, source registry, owner-runtime change or assertion that every existing module is already separated. New migrations remain ordinary bounded implementation tasks; commit/push, dependency changes, upstream contributions, protected execution and publication remain separately authorized actions.
