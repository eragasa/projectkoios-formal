# Work-specific argument formalizations

`ProjectKoios/Papers/` is the repository-wide home for **formal implementations of identified works' arguments, regardless of author**. Examples of prospective work leaves are `KohnSham1965/` and `Ragasa2026a/`. There is no parallel `ProjectKoios/Publications/` Lean layer: authorship, source fidelity, adaptation and original contribution are provenance, not different mathematical responsibilities. See the [scientific layer cake](../../docs/architecture/scientific-layers.md#work-specific-arguments-and-attribution).

**Current status: a documentation-only Higham work leaf plus source-specific Löwdin and SMV modules.** [`Higham1986/`](Higham1986/README.md) records a bounded source-to-reusable-formalization crosswalk without adding a paper `.lean` module, namespace, theorem, alias, umbrella `Papers.lean` import or declaration migration. [Löwdin 1950](Lowdin1950/README.md) binds overlap correction and symmetric orthonormalization; [SMV 2001](SouzaMarzariVanderbilt2001/README.md) owns source-shaped definitions, finite spillage and projected-trial initialization, with a deliberately restricted common-window spectral adaptation and a separate finite current-window constrained extension for unmixed frozen inputs. No umbrella `Papers.lean` is added. Directory presence does not establish faithful full-work coverage, novelty or publication status.

## Argument and scope

A source-facing module identifies the work/version, claim, significant hypotheses/conventions and argument it implements. It explains how the actual mathematical steps correspond to the argument. Expanding an implicit step with a proved library result is legitimate when its assumptions and role are explicit. A stronger hypothesis, changed physical regime, supplied endpoint, unclosed source gap or genuinely different proof must not be concealed as faithful implementation.

Proving an equivalent conclusion by a different method is not by itself a faithful implementation of the source argument. Keep faithful implementations, adaptations, alternative proofs and original derivations explicit in the existing documentation/crosswalk records; do not invent a new status registry or change the closed source-relation vocabulary. This applies equally to Kohn and Sham's work and Eugene Joseph M. Ragasa's work. Source fidelity and Lean checking remain separate review questions.

Coverage may be a clearly named argument or set of statements, not the whole work. Mark exact covered scope, work/draft version and remaining obligations; do not claim entire-paper completion from a few lemmas. This does not impose a new full-paper transcription or canonical-acceptance prerequisite for using an adequately located, reviewed source argument. Do not add empty Lean placeholders for unfinished arguments.

Reusable mathematical, physical, representation and numerical results stay in their semantic homes **with citations and adaptation history retained**. Work-specific leaves consume those results and own genuine argument-specific constructions/proofs and instantiations. They must not become import-only credit facades, copies of reusable declarations, assumed endpoint packages, a bibliography catalog or storage for source-publication bytes. One reusable result can support many works without duplication.

## Attribution record

Use existing module/declaration documentation, the [manifest](../../docs/theorem-manifest.md), [publication crosswalk](../../docs/publication-crosswalk.md) and [reference crosswalk policy](../../docs/reference-crosswalk-policy.md); do not add a parallel registry or mandatory wrapper structure.

- Identify the actual authors, work/version, section/page/equation/theorem, argument scope and existing source/evidence records; use immutable repository identity and dirty-state limits for repository-owned sources.
- Distinguish original scientific authorship from Lean implementation authorship, contributors and AI/automation assistance. Neither a copyright header nor a citation implies that source authors wrote or accepted the Lean proof.
- Record source/formal assumptions, conventions and argument correspondence, including justified expansions, adaptations, alternative methods, original derivations and unresolved ambiguities. Retain the existing relations `formalizes`, `adapts`, `depends-on`, `compares-with` and `background-only` where appropriate.
- Preserve established declaration IDs, presentation kinds, propositions and authoritative reusable locations; do not create alias theorems merely to attach a work's name.
- Keep canonical identity, argument fidelity, proof status, empirical applicability and scientific/publication acceptance independent. Directory labels and local `.bib` labels are not canonical References identities or accepted citekeys.

## Current documentation-only work leaf

[`ProjectKoios/Papers/Higham1986/`](Higham1986/README.md) identifies the inspected 1986 article and records that Theorem 1.1's proposition is formalized in reusable matrix mathematics by an independent spectral/orthonormal-extension proof. It also records the adapted right-Procrustes lower and upper endpoint theorems for equation (2.4) and the unformalized remainder. No work-specific Lean argument module is created because the reusable declarations belong in their semantic modules, the covered Higham theorems do not print source proofs to transcribe, and an import-only theorem alias would misrepresent ownership.

## Examples and existing paths

The prospective `ProjectKoios/Papers/KohnSham1965/`, namespace `ProjectKoios.Papers.KohnSham1965`, would implement explicitly identified arguments of W. Kohn and L. J. Sham's *Self-Consistent Equations Including Exchange and Correlation Effects* (1965). The reusable `DensityFunctionalTheory/KohnSham/` theory/model family stays separate, as do later analytic, spinor, finite-basis or SCF results with their own provenance. The [worked role map](../../docs/architecture/scientific-layers.md#kohnsham-worked-example) classifies all nine current KS modules; the [source/API map](../../docs/api-maps/kohn-sham-1965.md) retains their partial scope and open Euler/ESA/existence obligations.

`ProjectKoios/Papers/Ragasa2026a/` illustrates the operator's `Ragasa####[a-z]` work-label pattern. It has the same architectural role as other work leaves, not privileged status because of its author. It may support a draft or publication's original constructions and arguments, with that work/version and all borrowed contributions identified. A folder does not establish publication, originality, scientific acceptance or permission to publish.

Current `BandGauge/Papers/Ragasa2026A/`, source-facing Garrigue and historical HK paths remain intact. Moving a work to the repository-wide layer—including a possible directory-case change from `Ragasa2026A` to `Ragasa2026a`—requires a bounded path/namespace/proposition/ID/consumer/companion review and affected validation. No grouping decision silently renames established declarations or adds forwarding facades.

## Dependencies and artifacts

Work-specific arguments depend on reusable mathematical/physical/numerical subjects, never the reverse. Work leaves may consume explicitly cited results from another work without circular imports or retroactively attributing new conclusions to it. A future paper module must establish genuine argument/model correspondence, not simply re-export existing modules or assume unresolved endpoints.

This Lean layer is distinct from [`proofs/`](../../proofs/README.md), which holds textbook-style dossiers, and [`docs/papers/`](../../docs/papers), which holds longer argument-centred expositions. Source-publication ownership, canonical bibliography identity, runtime calculations, publishing/release authority and scientific acceptance remain with their existing owners. No publication, submission or owner-source mutation is authorized by this directory documentation.
