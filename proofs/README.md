# Proof dossiers

This directory contains one human-readable LaTeX dossier per publication-facing Lean statement. Dossiers explain proofs; they do not replace Lean, the theorem manifest, source authority, or expert review.

## Purpose

A dossier makes a mathematical result scientifically intelligible and its proof reviewable without
changing its authority. For a science-facing result, explaining the physical question is part of the
work, not a substitute for the proof and not an optional introductory sentence.

- Explain the scientific question, the model and its regime of validity, the relevant observables, and why this exact result answers part of that question.
- Preserve the exact statement, assumptions, sources, readable argument, Lean realization, and audit result.
- Expose AI and automation use.
- Separate kernel checking from source fidelity, scientific interpretation, novelty, and publication status.
- Support later rechecking without claiming permanent software executability.

The maintainer operates and reviews this process as a computational materials scientist, not as an independent expert mathematician or theoretical physicist. AI-generated material remains untrusted until checked by Lean and reviewed against the stated sources and assumptions.

## Relationship to publication proof companions

Dossiers are declaration-centred expositions with an explicit audit record. Their main body should
read as a scientifically motivated mathematical argument, not as a build report with a proof attached.
Longer publication proofs are organized separately as argument-centred proof companions under
`docs/papers/`. A companion may combine several definitions, helper lemmas, and main theorems into
one continuous mathematical argument while citing the stable Lean declaration IDs.

Do not duplicate the scientific publication narrative in every dossier. Each dossier nevertheless
owns a **complete textbook-style mathematical proof**, not merely a concise proof synopsis. The
proof companion may organize several such arguments into a broader exposition, but its existence
does not excuse an incomplete declaration-level proof. Its declaration crosswalk maps the narrative
back to Lean and the dossiers.

## Science-first exposition

For a result that serves a scientific model, use the following reading order:

1. **Scientific question:** What physical behavior, observable, or modeling difficulty makes the
   result worth studying? Name the system and the question, not merely a computational package.
2. **Model and regime:** Explain the idealization, variables, dimensions, units, physical assumptions,
   boundary/domain conditions where relevant, and the regime in which an approximation is justified.
   Separate a model-selection assumption from a mathematical conclusion.
3. **Physics-to-mathematics bridge:** Derive why the stated equation or mathematical object arises.
   Make coordinate and energy scalings, normalization, and the relation to measurable quantities
   explicit. Do not replace this bridge with “the theorem is useful for a calculation.”
4. **Exact statement and complete proof:** Keep the full `amsthm` exposition required below.
5. **Scientific interpretation and use:** Explain what the result says about the original question,
   what an analytic benchmark can help compare, and which model or numerical questions remain.
6. **Audit appendices:** Put stable IDs, detailed source checks, toolchains, hashes, axiom reports,
   and AI/review records after the argument. A short identifier in a subtitle is sufficient for navigation.

Scientific motivation is not scientific validation. State necessary qualifications concretely—such
as positive curvature at a nondegenerate equilibrium, a small-displacement approximation, or an
independently required normalization—rather than burying the physical explanation under generic
nonclaim boilerplate. Source-neutral algebra must not acquire invented physical semantics: identify
its actual role in a downstream argument separately, and say when no such binding is established.
This exposition belongs to the proof companion; source publications, experimental evidence, runtime
calculations, and validation authority remain with their owners.

Apply this structure prospectively and when a dossier is substantively revised. Moving audit
metadata behind the proof does not remove it or change any formal status. The Hermite pair provides
a bounded example, not evidence that the rest of the dossier corpus has been migrated.

## Bibliographic provenance: `.bib` files and footnotes

A completed dossier must keep bibliographic source metadata in a `.bib` file and use actual
bibliography-backed citations at the points where the source motivates a model, fixes a convention,
or supplies a result. Use `biblatex` with `biber` and `\footcite[exact locator]{local-label}` for
source footnotes; finish with `\printbibliography`. Do not manually repeat author/title/publisher
records or build a hand-written bibliography as a provenance table in the `.tex` body.

An equation-number citation alone is insufficient when a source equation is central to the argument.
State whose equation it is, name its physical/mathematical role, and display the relevant formula.
Keep source numbering visibly distinct from the companion's own numbering (for example,
`Z 9.2.32` for a Zwiebach equation). Explicitly identify coordinate/energy/normalization rewrites and
calculations derived in the companion; do not attribute an adapted or newly combined expression to
a source as though it were printed there verbatim.

Use ordinary `\footnote` for short source-version, adaptation, and evidence-boundary notes.
Keep large byte/hash observations and crosswalk/authority records in the owning audit documents and
identify those records from a footnote. Formal declaration identity, exact assumptions, reproducibility,
and axiom reports may remain in the technical appendices; they are not a replacement bibliography.

References retains canonical identity, citekey, and bibliography authority. A dossier-local `.bib`
may present explicitly non-authoritative, verified display metadata while that authority is unresolved;
its LaTeX labels must not be called accepted citekeys or cross-repository work IDs. Such a file is a
citation presentation projection, not a second catalog or an identity decision. It must record its
source and limitations, retain no private source bytes or absolute asset paths, and not silently
rewrite or promote a References-owned entry. The Hermite pair uses
`QuantumMechanics/HarmonicOscillator/harmonic-oscillator-sources.bib` with this explicit boundary.

Compile bibliography-bearing dossiers from the repository root with `latexmk`/`biber` and keep
outputs under `/tmp` or ignored build storage. Check resolved citations as well as equation references.
The unfilled template illustrates the required commands but asserts no source or completed bibliography.

## Mandatory textbook-proof and `amsthm` requirement

The following is a literal requirement, not optional style guidance:

> Every completed proof dossier must contain a full textbook-style mathematical proof, with the
> mathematics necessary to justify its exact statement made explicit. Use actual `amsthm`
> theorem/lemma and `proof` environments in the LaTeX source. A prose synopsis, tactic transcript,
> boxed schematic, list of proof steps, or a heading named “Proof” is not a substitute.

In particular:

- Load `amsthm`; declare and use `theorem`, `lemma`, and, where appropriate, `definition` and
  `corollary` environments. Present the principal statement in a theorem environment and its
  complete argument between literal `\begin{proof}` and `\end{proof}` delimiters.
- Define the notation, ambient spaces, scalars, domains, conventions, and every hypothesis before
  using them. Explain the relation between those mathematical objects and the exact Lean statement.
- State the supporting claims actually used. Prove claim-specific intermediate results, or identify
  a previously proved/imported result by its exact statement, hypotheses, and stable locator.
  Basic foundational results may be cited; an unspecified appeal to “standard mathematics” may not
  conceal a claim-specific gap.
- Display the decisive algebra, derivatives, estimates, substitutions, index changes, and case
  splits. Explain why each inference applies, including zero/endpoint cases, signs, denominators,
  summability, normalization, and operator-domain conditions when relevant. Do not leave “the rest
  is routine,” “by computation,” or a Lean tactic name in place of necessary mathematics.
- Distinguish formal polynomial differentiation from real/complex function differentiation, exact
  identities from bounds, supplied assumptions from conclusions, and illustrative notation from
  actual Lean carriers. Do not silently strengthen the proposition during exposition.
- Keep schematics and Lean signatures as navigation and crosswalks **in addition to** the full
  proof. `amsthm` numbering and exposition-only supporting claims do not create new Lean IDs or
  change theorem status.
- Mark incomplete material explicitly; an empty or placeholder proof environment must not be
  presented as a completed proof. Templates are unfilled templates, not proof evidence.

Apply this requirement to new dossiers and to existing dossiers when their proofs are substantively
revised. It does not retroactively certify the unmigrated corpus. The current Hermite pair is the
first bounded application in this pass; other legacy dossiers still require their own migration.
The shared preamble and template provide the environments, but loading them alone is not compliance.
Lean-native source docstrings retain their Markdown structure and should point to the expanded
LaTeX argument; putting raw `amsthm` commands in Markdown does not render a textbook proof.

## Reader-facing aliases and proof maps

New or substantively revised dossiers must read as explanations for humans, not as declaration inventories. Use short, explicitly defined reading aliases consistently in the argument and in a rendered proof-dependency schematic inside the standalone dossier. Explain how to read its branches and which mathematical assumption each implication uses. Keep the full Lean names and stable-ID crosswalk in an appendix; reading aliases do not create Lean declarations or change formal status. Maintain the conceptual diagram as fenced Mermaid source, and keep any self-contained LaTeX rendering faithful to the same alias nodes and edges. A diagram does not replace the complete textbook proof. This applies prospectively and to the bounded dossiers being revised, not as a claim that the entire existing corpus has been migrated.

## Statement formatting

Use `fragments/theorem-style.tex` after declaring the actual `amsthm` environments. The shared presentation
makes definitions, lemmas, corollaries, and principal theorems visually distinct through labeled
headings, restrained shading, and accent rules. Text labels and rule weights must preserve the
hierarchy in monochrome; color alone must not carry the distinction. The boxes are breakable across
pages. Keep proof prose in ordinary, unboxed `amsthm` `proof` environments so a long argument can
flow normally. The template and shared preamble use this presentation, as do the current Hermite pair.
Typeset differential symbols upright (`\mathrm{d}`), with a thin space before integration measures
such as `\,\mathrm{d}x`; use upright symbols in derivative fractions as well. Do not change an
italic degree variable $d$ or the named formal differentiation operator $D$ into a differential.

Formatting must not replace the literal environments, reset their counters, modify the mathematical
statements, turn an exposition-only lemma into a new Lean declaration, or imply that a colored block
is a checked theorem. Template statements and gaps remain explicitly marked. Existing dossiers that
have not adopted structured statements are not declared migrated merely by loading the shared style.

## Finite rectangular PiabNd product eigenbasis

[`PIABND-RECT-THM-001-finite-product-eigenbasis.tex`](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIABND-RECT-THM-001-finite-product-eigenbasis.tex) proves finite product inner-product/normalization geometry, actual interior coordinate placement, completeness of the prescribed product modes, the eigen-equation for the independently defined axis-stencil sum, and additive tagged finite energy/conversion. It does not define the Hamiltonian from desired eigenvalues, replace finite dispersion by continuum energies, impose periodic wrapping, or assume distinct total energies. Empty/zero-scale cases, degeneracy, tuple ordering, and the missing oblique/continuum/runtime bridges are explicit.

## Concrete first-three-state Dirichlet retention

[`PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex`](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex) constructs the actual three-state span and semantic frame inside the eight-coordinate source box, proves the prescribed columns/Gram/synthesis and exact projector range, and derives parent commutation, diagonal retained compression, ambient reconstruction and intrinsic state/operator pairings. It distinguishes projector rank from Hamiltonian rank at zero scale, positive-scale source ordering from an unauthenticated runtime ordering, and finite projection from continuum domains.

## Explicit finite Dirichlet sine basis

[`PIAB1D-SINE-THM-001-finite-sine-basis.tex`](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex) derives the actual finite squared-sine normalization, proves the exponential/sine correspondence, distinct eigenvalues and Hermitian orthogonality, and constructs the complete normalized complex coefficient basis without assumed endpoint fields. It includes all supporting proofs, native indexing/phase conventions, empty and aliased-mode cases, and the unit-aware energy/eigen-equation bridge. The complexification of the inspected real source assertion is explicit. Native decreasing-list identity, proper retained-frame construction, continuum and runtime correspondence remain outside this companion's conclusions.

## Unit-aware finite Dirichlet box

[`PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex`](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex) derives the finite box's energy scale from typed length, mass and action, proves its unit covariance and positivity, and proves the exact signed-stencil identity and the Hamiltonian's unit-change law. The two `Dimensionful` constructions include their complete consistency arguments. The fixed finite coefficient basis, totalized zero cases, positive physical hypotheses, unbound action constant, and missing continuum state/domain and runtime bridges are explicit. Status remains in the declaration manifest.

## Retained-state frame and coordinate companion

[`OPRED-REPR-LEM-005-state-coordinate-compression.tex`](OperatorReduction/OPRED-REPR-LEM-005-state-coordinate-compression.tex) opens with physical-state amplitudes, normalization and reconstruction, followed by the explicit retained-state frame definition. Formal scalar/index bookkeeping is placed in a technical appendix. It gives complete proofs for the earlier seventeen supporting results in the semantic `OperatorReduction/FiniteFrame.lean` and its `FrameRepresentation.lean` consumer, plus the existing BandGauge state-binding lemma. Native basis conversions preserve states and round-trip; intrinsic matrix elements do not require finite ambient dimension, while the original finite adjoint/coordinate APIs remain unchanged. It distinguishes the model's selected subspace and ordered states from a separately chosen coordinate matrix; ambient finite dimensionality is not needed for the semantic frame, while the stated finite matrix/adjoint operator bridge keeps it explicit. Native Mathlib operations and a local working-source bibliography supply provenance without a novelty, completed external reading, physical selection or runtime claim. Both owning modules have source-defined Mermaid schematics.

[`OPRED-FRAME-THM-001-retained-frame-gauge-uniqueness.tex`](OperatorReduction/OPRED-FRAME-THM-001-retained-frame-gauge-uniqueness.tex) gives the complete matrix-free right-action proof for the retained-frame gauge, including range preservation, action order, construction through the common declared subspace, existence and uniqueness without finite ambient dimension, and the finite representation identities $V\mapsto VG$ and $G=V^\dagger W$. It cites the dirty working-byte Definition 8.2 under `AUD-SRC-065`, uses Mathlib's native linear isometry equivalence and matrix APIs, and cross-references rather than duplicates `BG-ALIGNMENT-THM-004` projector invariance. It excludes unequal-range alignment, Bloch periodicity, sewing, Procrustes optimization, electromagnetic gauge theory, runtime authentication and scientific adequacy.

## Adopted scalar Bloch and tight-binding curvature companions

[`CM-BLOCH-SCALAR-THM-001-scalar-curvature.tex`](CondensedMatter/CM-BLOCH-SCALAR-THM-001-scalar-curvature.tex) proves the positive-phase, one-orbital finite-symbol first/second derivatives, zone-center weighted curvature, real projection versus exact Hermitian reality, and reciprocal-coordinate chain rules. [`CM-TB-DISP-THM-001-chain-curvature.tex`](CondensedMatter/CM-TB-DISP-THM-001-chain-curvature.tex) supplies the genuine existing-chain consumer: cosine symbol, quantized core eigenvalues, actual Alpha finite hopping action and physical-wavenumber curvature $2ta^2$. The scalar dossier is further extended—not duplicated—for the nested finite-support curvature bound, the actual KSD ordered-inventory/range-mask consumer, the real-projected error bound and the fixed 64-label/range-one specialization. It does not bound coefficients beyond the supplied finite model. Both contain complete claim-specific proofs, preserve supporting `LEM` presentation, use the pinned-source display bibliography and own source-defined Mermaid schematics. They do not replace adopted states/Hamiltonians or certify KSD rounded data, finite-range adequacy, actual execution or material effective mass.

## Checked binary64 dot-product companion

[`NUMERICS-DOT-CERT-LEM-004-checked-dot.tex`](Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex) gives complete proofs for the finite-word decoder binding, expression-to-Mathlib-dot identity, LeanCert acceptance soundness, positive-stride arithmetic guards and actual in-bounds word extraction. The two owning Lean modules contain source-defined Mermaid schematics. The local software bibliography records exact dependency revisions, not canonical reference identities. The result is an a posteriori bound on supplied binary64 words, not a native BLAS refinement, parser, physical-vector binding or scientific certificate.

## First-order Sobolev and Garrigue preparation companions

The following new companions contain complete proofs for the bounded first-order preparation slice:

- [`ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex`](Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex): global H¹ characterization, actual Bessel-norm smooth density, closed-graph L² realizations, continuous H¹ multiplication, fixed-cutoff support control and the adopted SpaceD binding.
- [`ANALYSIS-FORM-LEM-003-sobolev-form-closure.tex`](Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-FORM-LEM-003-sobolev-form-closure.tex): guarded nonnegative Fatou closure, extension from genuinely integrable compact smooth tests, and weighted squared-difference convergence.
- [`GARRIGUE2018-UCP-LEM-007-first-order-cutoff-form-preparation.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-007-first-order-cutoff-form-preparation.tex): actual uniformly scaled cutoffs with strict outer support, source potential-form guard/closure and difference-mass convergence for corrected Lemma 2.2(i), pp. 5–6.

The further [`ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex`](Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex)
companion now gives complete proofs of compact-product global L², ordinary-to-tempered derivative
reflection, local-to-global cutoff derivative testing and the needed weak-local-to-cutoff Bessel-H¹
direction, together with `GARRIGUE2018-UCP-LEM-008`. It needs no global L² or H² of the original
local function. The full local characterization and admissible weak energy testing remain separate.

The further [`ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex`](Mathematics/ForMathlib/MeasureTheory/Integral/ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex)
companion gives complete proofs of actual complex pairing integrability, the weighted
Cauchy–Schwarz bound, fixed-first-slot convergence from weighted squared differences, and the
unit-ball H¹ bindings `GARRIGUE2018-UCP-LEM-009/010`. It explicitly transports actual L²
representatives rather than identifying Bessel toLp with the original function.

The shared [local display bibliography](Mathematics/ForMathlib/Analysis/FunctionalSpaces/sobolev-first-order-sources.bib)
is not a canonical References identity registry. The further
[`GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex)
companion gives eight complete supporting derivations: actual weak products, integrable continuous
residuals, density-based fixed-cutoff extension, an auxiliary near-one cutoff, basis-only local
H¹ realizations, and the source η²ψ test with its weak gradient and integrable zero residual.
It uses the explicit first-order complex compact-test equation and no global L²/H¹ or H² premise
on the original function. Compatibility with alternate second-order ordinary real-test equations,
gradient flatness and UCP remain separate. The subsequent
[`GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex)
companion gives six complete supporting proofs: the ordinary Schwartz-square Laplacian and its
guarded integral, actual H¹ first-order Green, local cutoff Green/norm corrections, exact real
weak energy and fixed-form absorption, and Garrigue's radius-uniform local gradient-energy
estimate (a Caccioppoli estimate). Its direct source is corrected v7 Lemma 2.2(i), proof p. 6;
de Figueiredo–Gossez Lemma 1, equation (8), pp. 343–344 is a comparison. Actual B1 mass finiteness
is explicit at r = 1/2; the original function remains weak-local H¹. The exact energy needs no
signs on a,c, while the bound uses a < 1,c > 0 without a ≥ 0. This is not derivative flatness,
Proposition 2.1 or UCP. Source/API evidence is in `AUD-SRC-048`; targeted and bounded-render
evidence is separately recorded in `AUD-VAL-155`–`157`. The further
[`GARRIGUE2018-UCP-LEM-014-gradient-infinite-order-decay.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-014-gradient-infinite-order-decay.tex)
companion now proves the first-derivative infinite-order mass-decay conclusion for the stated
first-order weak equation. It uses the proved uniform estimate and input order k+2, without a
new predicate or an original global-L² premise. Its complete real-order/radius proof, source
comparison and remaining formulation limits are recorded in `AUD-SRC-049`; affected validation
and separate bounded rendering are in `AUD-VAL-158`–`160`. Proposition 2.1, Lemma 2.2(ii),
alternate equation-encoding compatibility, corrected Carleman and UCP remain open. The further
[`GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex)
companion supplies four complete proofs: smooth basis-derivative L² comparison, native critical
GNS with actual power integrability, guarded actual-H¹ Lq closure, and a local cutoff bound with
nonnegative kinetic correction A−L. The critical estimate explicitly requires n > 2; no global
H¹ or zero-trace premise is imposed on the original local function. These are prerequisites,
not Proposition 2.1 or a density-point conclusion. Source/API evidence and separate affected/render
validation are `AUD-SRC-050` and `AUD-VAL-161`–`163`.
The subsequent
[`GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex)
contains four complete proofs: exact signed-correction cancellation and uniform actual-cutoff
kinetic control; guarded finite-set square-mass Hölder; measurable a.e. zero-set removal; and
critical doubled-radius mass assembly for n > 2. It preserves fixed a < 1,c > 0, actual B1 mass,
strict support and the radius-1/2 endpoint, without a ≥ 0/L ≥ 0 or original global regularity.
The same actual energy-produced H¹ state is used for the proved global Sobolev estimate.
Ball-volume scaling, density-point selection, translation, dyadic iteration and full Proposition
2.1/UCP remain unproved. The prior critical-Sobolev companion changes only its scope appendix.
`AUD-SRC-051` and `AUD-VAL-164`–`166` separate source fit, kernel/audit evidence and bounded renders.
The subsequent
[`GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex)
supplies five complete proofs: critical Haar volume-factor cancellation, one fixed native
density point, uniform small complements, relative-volume mass comparison, and every positive
mass contraction at a supplied origin density point. The critical PDE estimate remains n > 2;
generic density includes zero dimension and sets of infinite measure. Only open/closed inclusion
is used; no boundary equality or pointwise zero is assumed. Actual selected-point PDE/form
transport and finite dyadic decay remain unproved. The preceding companion changes only its
scope appendix. Exact source/native fit is `AUD-SRC-052`, separate validation/rendering is
`AUD-VAL-167`–`169`, not a repository-wide build or full-corpus typesetting.
The next coherent centered batch has two complete companions:
[`ANALYSIS-DYADIC-LEM-001-centered-norm-mass.tex`](Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/ANALYSIS-DYADIC-LEM-001-centered-norm-mass.tex)
proves the five generic ingredients (finite real-order iteration, guarded norm-mass monotonicity/
decay, positive finite critical q and native weak-test restriction), and
[`GARRIGUE2018-UCP-THM-001-centered-positive-measure-reduction.tex`](Analysis/UniqueContinuation/GARRIGUE2018-UCP-THM-001-centered-positive-measure-reduction.tex)
proves all eight new source supporting lemmas and the principal selected scalar real-V, n>2
positive-measure implication. The point precedes all orders/scales. A larger original-coordinate
form window avoids PDE translation; actual centered terminal mass and the same energy/Sobolev
state are retained. The earlier origin-volume companion changes only its scope appendix.
`AUD-SRC-053` and `AUD-VAL-170`–`172` separate source fit, targeted kernel/audit/control evidence,
preservation and bounded renders. Generic norm mass supports spinors, not a proved Pauli/SOC
operator or matrix-potential recovery. Full printed dimensions/weak encodings, Carleman/UCP/HK
and scientific/publication acceptance remain separate; no full-corpus render is implied.

The authorized second-order batch adds five complete companions for all 31 new supporting
proofs and three native constructions:
[actual H² realizations/approximation/Green](Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex),
[same-state local H² cutoff and guarded trace](Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex),
[signed squared-Laplacian form extension](Mathematics/ForMathlib/Analysis/FunctionalSpaces/ANALYSIS-FORM-LEM-007-squared-laplacian-form-closure.tex),
[nine norm/L²/real-profile proofs](Mathematics/ForMathlib/Analysis/Normed/Group/ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex),
and [nine centered source proofs](Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex).
The last closes the selected ordinary weak-H² Lemma 2.2(ii) derivative-mass implication, with
a compact closed-ball window guard, original coordinates, all real orders and unit endpoint.
The source's “By i)” is replaced by proved local H² Green interpolation, not an assumed
unbounded form-order bridge. Its product/absorption mechanism uses proved coefficient eight,
not a certification of the p. 6 printed four; the exact scalar diagnostic is not a PDE
counterexample. All new results retain `LEM`/`lemma` presentation. No original global regularity,
outside measurability, pointwise zero, UCP/physical HK or Pauli/SOC conclusion is added.
`AUD-SRC-054` and `AUD-VAL-173`–`175` separate provenance, current-tree targeted/audit/control,
exact preservation and bounded visual evidence. The five dossiers render to 4/4/3/4/7 pages,
not a full-compendium PDF; all older mathematical companion bodies remain unchanged.
One noncanonical display bibliography entry is appended without canonical promotion.
Earlier prospective Lemma 2.2(ii) statements above describe their tranches, not the new endpoint.

The earlier weighted-equivalence and global/local H² companions retain their original mathematical
statements and proofs. The first three companions were rendered at the preceding checkpoint; the
new weak-local companion and updated remaining-work appendix of the source preparation companion
were rendered separately. The new pairing companion and subsequently updated source-preparation
scope appendix have their own bounded render evidence in `AUD-VAL-146`. The new admissible-test
companion and scope-only updates to the source-preparation/pairing companions have separate render
evidence in `AUD-VAL-152`. This is not a full-corpus render.

## Mathlib-shaped helper path alignment

`AUD-SRC-044` records the path-only alignment of the ball-mass, inverse-moment and finite-product
helpers to their intended Mathlib subject files. The original two weighted companions and the
historical HK1964 potential-uniqueness companion update source path text only; all mathematical
statements and proof exposition are preserved. Affected render evidence is recorded separately
in `AUD-VAL-149`; no new mathematics or full-corpus render is implied. Earlier audit receipts
retain their original paths/hashes at the recorded trees.

## Compendium assembly

A domain may assemble its selected dossiers into one formal proof compendium without changing their
declaration-level identity. Shared formatting lives in `proofs/dossier-preamble.tex`. Each migrated
dossier has:

- a stable standalone wrapper at its existing path;
- one reusable body under the domain's `fragments/` directory;
- an optional domain compendium that inputs those bodies in dependency order.

`proofs/DensityFunctionalTheory/compendium.tex` is the first such assembly. It combines the scalar
DFT, Kohn--Sham, and finite PAW dossiers while preserving independent compilation of every existing
dossier path. Body fragments are presentation components, not additional dossiers or declaration
IDs. Compile wrappers and compendia from the repository root so their shared input paths resolve.
The compendium is a formal audit document, not the scientific research manuscript owned by
`projectkoios-dft`.

The whole-repository compendium is assembled at PDF level so every existing standalone dossier can
participate without first being rewritten as a body fragment. Its source list is
`proofs/compendium-manifest.txt`, grouped by owning Lean module. Build it from the repository root
with:

```bash
python3 src/python/projectkoios/formal/documents/proofs/compendium.py \
  --output /tmp/projectkoios-formal-proof-compendium.pdf
```

The builder verifies that the manifest covers every standalone dossier, resolves each statement to
one owning Lean module, compiles each dossier in an isolated temporary directory, and joins the
resulting PDFs with domain, module, and statement-ID table-of-contents entries. Before each module's
dossiers, it inserts a module divider containing the Mermaid proof schematic extracted from the
owning `.lean` module's `## Proof schematic` docstring section. An explicitly labeled generated
dossier-inventory diagram is used while that source schematic is pending. Module groups must be
contiguous in the manifest. Generated PDFs, Mermaid renderings, and LaTeX state are not stored in the
repository. Use `--strict-warnings` when freezing a publication snapshot.

## File rule

Each dossier mirrors its Lean module path and uses one statement ID.

```text
ProjectKoios/BandGauge/Geometry/AdmissibleSets.lean
proofs/BandGauge/Geometry/BG-THM-002-common-witness.tex
```

- Use one dossier for one publication-facing declaration.
- Do not create dossiers for planning IDs, searches, or unsourced generalizations.
- Keep helper-lemma documentation in Lean unless a separate source claim warrants a dossier.
- Update the existing dossier when only the proof changes.
- Create a new declaration and ID when the proposition changes.
- Treat `template.tex` as a template, not a claim.

The directory tree is the dossier index. `docs/theorem-manifest.md` is the status index.

## Garrigue source-facing analytic slice

`Analysis/UniqueContinuation/GARRIGUE2018-UCP-LEM-002-weighted-finiteness-infinite-order.tex`
proves the corrected source's §2 Step 2 weighted-finiteness implication, with the full generic
inverse-moment comparison and actual complex L² specialization. It explicitly handles the null
origin and retains all nonnegative real orders. The local `.bib` contains noncanonical source and
pinned-library display metadata. Its statement/proof are unchanged; its scope appendix now points
to `GARRIGUE2018-UCP-LEM-004-weighted-finiteness-equivalence.tex`, which completes the reverse and
full opening equivalence by the source's Tonelli/radius method in reciprocal radius. That companion
proves finite-measure tails, actual density transport, the zero-order endpoint and source assembly.
Lemma 2.2, corrected Carleman, UCP and an HK endpoint remain unproved. Mathematical ownership is
the substantive `ProjectKoios/Analysis/UniqueContinuation/Garrigue.lean` module, not this index or
the API map.

## Sobolev/Laplacian and localization support

The three companions under `Mathematics/ForMathlib/Analysis/Distribution/` give complete
source-neutral proofs for `ANALYSIS-TEMPERED-LEM-003`, `ANALYSIS-SOBOLEV-LEM-004` and
`ANALYSIS-SOBOLEV-LEM-006`: weak Laplacian product expansion, global H² characterization by
an L² weak Laplacian, and nonsmooth Schwartz localization. They retain supporting `LEM` IDs,
include the Fourier normalization and all relevant function-space hypotheses, and identify
imported library results by exact declaration and immutable source revision. Their `.bib` is
non-authoritative library-source display metadata, not a reference identity registry.

The additional `ANALYSIS-LOCAL-LEM-017` companion gives complete ordinary-distribution product,
local L²/H² stability and guarded weak-equation proofs, including equation-driven local L² of the
potential product and global-to-weak-local H² transport. The shared `.bib` adds noncanonical
display metadata for the selected corrected Garrigue source, not canonical reference acceptance.
The converse compact-cutoff Bessel-H² characterization and physical-domain regularity remain open.

The [live assumption/library map](../docs/api-maps/garrigue-2018-scalar-ucp.md#8-implemented-foundation-and-intended-promotion-spaces)
records intended Mathlib and Physlib promotion spaces and the remaining analytic work. These
companions do not construct an operator, identify a physical Hamiltonian domain, establish local
Sobolev equivalence or prove UCP/HK. Rendering, kernel checking, human source certification and
upstream acceptance remain distinct. The rest of the dossier corpus is not re-rendered by these
bounded checks.

## Selected finite gauge and operator tranche

The publication-facing tranche below records selected structural results rather than every helper
in the owning modules.

| Family | Dossier IDs | Exact scope |
|---|---|---|
| Aligned operator differences | `BG-BLOCH-THM-021--023` | subtraction, unitary pullback, and reference-minus-pulled-back-candidate self-adjointness |
| Fixed-unitary Fourier algebra | `BG-FOURIER-THM-035`, `043`, `046`, `047` | Frobenius inner-product invariance and equivariance of coefficient extraction, truncated reconstruction, and the truncation residual |
| Finite rank-one resolvent algebra | `QM-RESOLVENT-THM-005`, `008`, `010`, `013` | determinant factorization, Sherman--Morrison inversion, the scalar singularity criterion, and the conditional defect equation |
| Finite gauge and projector loops | `SS-GAUGE-THM-008`, `011`, `020`, `023` | Bargmann-product and Wilson-determinant invariance, projector--Bargmann equality, and projector-loop phase invariance |

These dossiers add no theorem and bind no runtime field, matrix, mesh, frame, support, root,
certificate, or scientific model. In particular, fixed-unitary Fourier equivariance does not cover
momentum-dependent gauges, the resolvent equation does not itself prove a nonzero eigenvector, and
finite loop-phase invariance does not establish continuum topology.

## Selected scalar DFT foundations tranche

The first source-audited scalar density-functional tranche has dossiers for
`DFT-VARIATIONAL-THM-001`, `DFT-HK-THM-001`, and `DFT-CONSTRAINED-THM-001/002`. They cover the
strict variational density-separation contradiction, conditional scalar-potential recovery modulo
constants, the outer constrained-search lower bound, and equality at a supplied ground-state
density. Supporting definitions and lemmas remain fully recorded in Lean and the theorem manifest
without separate dossiers.

These are draft dossiers. The inspected Hohenberg--Kohn, Levy, and Lieb PDF bytes are identified by
SHA-256, while their References-owned canonical identities remain unresolved. The declarations and
initial dossier drafts were introduced at immutable Formal commit
`970fd14a87de34f1acdac05e2f7ea7980f46a9f2`. The declarations do not establish continuum
wavefunction spaces, particle-number or density representability, minimizer existence, degenerate
Hohenberg--Kohn theory, Kohn--Sham orbitals, PAW, runtime evidence, or scientific validation.

## Original HK1964 proof-method tranche

The two paper-folder companions under `DensityFunctionalTheory/HohenbergKohn1964/` cover
`DFT-HK1964-THM-001/002`: the original reductio with explicit operator/measure/nonvanishing
inputs, and the original associated-ground-state functional/minimum on nondegenerate
v-representable densities. They contain complete conditional mathematical proofs in actual
`amsthm` environments, distinguish supporting value/equality results from principal statements,
and use a shared non-authoritative `.bib` display projection with point-of-use source footnotes.

The [source-method map](../docs/api-maps/hohenberg-kohn-1964.md) records exact locators, reused APIs
and remaining physical obligations. No Coulomb realization, phase quotient, density/energy pairing
or unique-continuation result is silently attributed to the source or declared proved by these
companions. Both enter the whole-repository dossier manifest; the older eight-dossier DFT compendium
remains its explicitly bounded selection. These are not frozen publication snapshots or independent
expert acceptance, and no canonical References identity is promoted.

## Selected scalar Kohn--Sham functional tranche

The first scalar Kohn--Sham layer has a dossier for `DFT-KS-FUNCTIONAL-THM-001`, the exact
reconstruction of a supplied universal internal-energy functional from supplied noninteracting
kinetic and Hartree terms plus the exchange--correlation remainder. The finite orbital-density
definitions and their nonnegativity and occupation-weight identities remain fully recorded in Lean
and the theorem manifest without separate dossiers.

The dossier uses the inspected `Kohn1965.pdf` SHA-256 and exact Section II.A equation locators while
marking the References-owned canonical identity unresolved. The declarations and initial dossier
draft were introduced at immutable Formal commit
`f4630b815096586516d86e590d598aa4c451411d`. The theorem is exact remainder algebra: it does not
establish noninteracting representability, orbital existence, continuum normalization, functional
differentiability, an effective potential or eigenproblem, LDA, self-consistency, finite-basis
execution, PAW, or scientific validity.

## Selected finite-basis Kohn--Sham density bridge

The source-neutral finite-basis orbital expansion and its thin Kohn--Sham binding have a dossier for
`DFT-KS-BASIS-THM-001`. The theorem substitutes a supplied finite coefficient expansion into the
unit-occupation pointwise orbital-density sum. Supporting coefficient-linearity, weighted-density,
and nonnegativity declarations remain fully recorded in Lean and the theorem manifest without
separate dossiers.

The dossier cites `KohnSham1965` Section II.A, Eq. (2.9), only for the occupied-orbital density sum. It
does not attribute the finite basis expansion to that paper and does not claim basis completeness,
normalization, orthogonality, physical filling, an operator or overlap matrix, an eigenproblem,
discretization convergence, self-consistency, PAW, or scientific validity. The inspected PDF hash is
recorded while the References-owned canonical identity remains unresolved. The declarations and
initial dossier draft were introduced at immutable Formal commit
`b5f7f29507dba582f6dd69bddd6ad8d92f4d5bce`.

## Selected finite PAW transformation tranche

The first PAW layer has a dossier for `DFT-PAW-TRANSFORM-THM-001`, the equivalence between the
finite generalized pseudo-state eigenproblem and the standard reconstructed-state eigenproblem for
a supplied invertible transformation. Supporting overlap Hermiticity and positivity,
operator-Hermiticity transport, pairing transport, and the one-way eigenproblem result remain fully
recorded in Lean and the theorem manifest without separate dossiers.

The dossier uses the inspected `Blochl1994.pdf` and `Kresse1999.pdf` hashes and exact equation or
paragraph locators while marking both References-owned canonical identities unresolved. This layer
is supplied finite matrix algebra: it does not construct the projector/partial-wave transformation,
prove completeness, define augmentation or compensation data, derive density or total-energy
formulas, authenticate a dataset or implementation, or establish numerical or scientific validity.
The declarations and initial dossier draft were introduced at immutable Formal commit
`fa0394941cf9604fe5ee1824f2fd17e42cb3a826`.

## Selected finite-rank PAW projector tranche

The finite-rank projector specialization has a dossier for `DFT-PAW-PROJECTOR-THM-001`, the exact
reconstructed-state expansion obtained from the supplied all-electron partial waves, pseudo partial
waves, and projector vectors. The rank-one action identity, projector-duality consequence, and
zero-correction identity case remain recorded in Lean and the theorem manifest without separate
dossiers.

The dossier cites `Blochl1994` Section II.A, Eqs. (6)--(9). The explicit overlap expansion in Eq.
(30) is not derived because this tranche assumes projector duality only and does not yet supply a
resolution-of-identity or completeness contract. The inspected PDF hash is recorded while the
References-owned canonical identity remains unresolved. The declarations and initial dossier draft
were introduced at immutable Formal commit
`347f5c12c281ee8f57f9a8fc98b78ded40da2f18`.

## Selected integer lattice radius bridge

The exact squared-index/radius bridge has a selected dossier for
[`BG-FOURIER-SUPPORT-THM-016-fcc-shell-radius-inclusion.tex`](BandGauge/Fourier/BG-FOURIER-SUPPORT-THM-016-fcc-shell-radius-inclusion.tex).
It records the normalized FCC Euclidean realization, exact radius-squared identity, inversion and
triangle laws, the elementwise `R_A + 2 R_U` gauge--field--gauge bound, and the resulting complete-shell inclusion. The parallel square,
triangular, and simple-cubic results and the carrier-independent helpers remain fully recorded in
Lean and the theorem manifest without separate dossiers.

These are infinite integer-lattice statements. They do not identify finite Fourier characters with
centered representatives across modular seams, authenticate a runtime mesh or FFT convention, or
assign physical hopping-range or scientific meaning.

## Selected aligned-operator norm and stability tranche

The source-neutral aligned-difference extension has selected dossiers for
`BG-BLOCH-THM-024`, `027`, `029`, `031`, and `032`. They cover unitary-pullback action-norm
and exact operator-norm preservation, the aligned-difference operator-norm budget, the exact
same-alignment subtraction identity, and the resulting operator-norm stability bound. The intermediate pointwise inequalities
and pullback-linearity theorem remain fully recorded in Lean and the theorem manifest without
separate dossiers.

Each selected statement uses a supplied exact alignment; the stability result uses one common
alignment for both pairs of fields. They do not authenticate an alignment, compare different
gauges, bind runtime operators or binary64 values, estimate spectra, prove continuum adequacy,
or create a certificate.

## Selected finite aligned-operator budget tranche

The concrete compatibility adapter has selected dossiers for `BG-DECISION-THM-039`, `044`,
`047`, and `050`. They cover the finite maximum operator-norm interpretation, same-alignment
loss stability, construction of a conformant operator witness from an exact concrete budget, and
the resulting witness-compatibility bridge. Intermediate maximum-field and headroom results remain
fully recorded in Lean and the theorem manifest without separate dossiers.

These statements use exact supplied fields, inventories, budgets, channel predicates, and an
alignment carrier with an explicit pointwise-unitary projection. They do not parse or authenticate
runtime data, prove an optimizer exists, compare different gauges, create a certificate, establish
external inventory coverage, or confer scientific or publication status.

## Selected precise-channel and finite alignment-attainment tranche

The precise-channel and finite-family layer has selected dossiers for `BG-DECISION-THM-051`,
`056`, and `060`. They cover exact minimizer existence on a nonempty finite alignment family,
the resulting conditional equivalence between central and witness compatibility, and the tagged
adapter that identifies generic mandatory-channel acceptance with all exact upper-bounded error
channels and all nonnumeric structural requirements. The intermediate branch equations, infimum,
concrete-budget, operator-witness, and one-way compatibility bridges remain fully recorded in Lean
and the theorem manifest without separate dossiers.

Finiteness supplies mathematical attainment only. Error budgets and structural requirements are
separate exact inputs, mandatory-channel conformance is an explicit independent premise, and no
theorem authenticates runtime enumeration, optimizer behavior, external inventory coverage,
binary64 values, or a certificate.

## Selected four-stage residual-channel tranche

The source-neutral four-stage extension has selected dossiers for `BG-HILBERT-THM-022`,
`BG-HILBERT-THM-025`, and `BG-DECISION-THM-063`. They cover the exact interpolation--conversion--
deliberate-truncation field decomposition, the corresponding finite root-mean-square triangle
bound, and exact four-channel finite-maximum budget acceptance. Pointwise and finite-maximum intermediate bounds, complete four-channel
inventory, and budget-relaxation monotonicity remain fully recorded in Lean and the theorem
manifest.

The component fields add exactly, but their scalar norm summaries generally satisfy inequalities
only. The narrow adapter's empty structural inventory proves no structural coverage, and the four
named residual channels need not exhaust any consuming study's broader error ledger. The dossiers
authenticate no runtime stage, value, inventory, enclosure, or certificate.

## Selected four-stage budget-synthesis tranche

The budget-synthesis extension has selected dossiers for `BG-DECISION-THM-067` and
`BG-DECISION-THM-072`. They cover the conditional redundancy of the total channel when the total
upper budget dominates the sum of the three component upper budgets, and the resulting exact
component-level expansion of witness compatibility for one common candidate and alignment.
Intermediate component-to-total, four-channel acceptance, alignment-channel, conformant-witness,
and operator-witness results remain fully recorded in Lean and the theorem manifest.

Total headroom is an explicit exact premise, not runtime evidence. The result does not assert
scalar-error additivity, supply structural requirements, establish external inventory coverage,
authenticate a runtime optimizer or numerical value, create a certificate, or confer scientific or
publication status.

## Selected mandatory-channel composition tranche

The channel-composition extension has selected dossiers for `BG-DECISION-THM-077` and
`BG-DECISION-THM-086`. They cover exact same-witness acceptance of two disjointly tagged precise
error/structural datasets and the resulting four-stage witness-compatibility expansion with every
consumer-supplied extra channel retained. Inventory equations, separate error and structural
acceptance, intermediate alignment-channel and conformant-witness bridges, and extended
component acceptance remain fully recorded in Lean and the theorem manifest.

Disjoint composition prevents identifier collision but proves no external taxonomy completeness.
The narrow four-stage structural inventory remains empty; only supplied extra data can add
structural obligations. No theorem authenticates runtime inventory construction, candidate or
alignment selection, numerical values, enclosures, certificates, scientific adequacy, or
publication status.

## Higham's Hermitian positive semidefinite approximation

[`HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite.tex`](Papers/Higham1986/HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite.tex) retains the complete operator-norm proof by clipping the negative spectrum, identifies the polar midpoint with the positive part, establishes the factor-two comparison and the common eigenbasis. It cites Higham's Eqns. (2.6)–(2.11) and Lemma 2.4 with exact locators, without uniqueness or numerical-stability claims. The integration preserves the existing mathematical exposition; it does not claim a retrospective whole-corpus dossier migration.

## Rectangular polar decomposition

[`MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex`](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex) gives the complete spectral/orthonormal-extension proof of thin complex rectangular polar decomposition, the canonical Gram-matrix square-root identity, Higham's square-matrix spectral-set equality using native finite-prefix singular values, the finite nonsingular condition-number identity with positive denominator guards, the square normality/commutation equivalence including singular and empty matrices, unconditional positive-factor uniqueness, and the full-column-rank positive-definiteness and isometric-factor uniqueness clauses. It separates Higham's printed statement, the independent Lean proof, and the later real thin-SVD comparison in Golub--Van Loan's fourth edition. The extracted native Gram/singular-value bridge is now reused from the same-staging singular-value module without changing the public polar statements or proof bodies. It proves exact finite-dimensional algebra only, not a numerical SVD algorithm, floating rank policy, computed-factor certificate, scientific validation, novelty, or upstream Mathlib acceptance.

## Selected complex-unitary Procrustes tranche

[`MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex`](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROCRUSTES-THM-001-unitary-procrustes-endpoints.tex) gives the complete trace proof of the reusable two-sided squared endpoint theorem `MATH-MATRIX-PROCRUSTES-THM-001` in Mathlib-shaped matrix staging. It also contains complete multiplicity-sensitive Gram/trace proofs for `MATH-MATRIX-SINGULAR-LEM-001`–`003` and the exact endpoint-value identity `MATH-MATRIX-PROCRUSTES-LEM-009`, Higham's equation (2.5), including the right-action subtraction-sign convention and empty/singular cases. The same companion also proves `MATH-MATRIX-PROCRUSTES-THM-002`, Higham's Corollary 2.3: the full nearest/farthest-unitary Frobenius chain with exact unsquared endpoint distances, including the identity Gram trace and nonnegative-square-root steps. The established BandGauge declarations `BG-ALIGNMENT-THM-044` and `BG-ALIGNMENT-THM-101` adapt its lower and upper halves to `rightUnitaryProcrustesObjective`; the selected existing dossiers remain `BG-ALIGNMENT-THM-044` and the positive-definite uniqueness result `BG-ALIGNMENT-THM-045`. Generic Frobenius/trace identities, unitary entry bounds and positive-semidefinite trace inequalities are recorded in Lean and the source-mirrored manifest without separate dossiers.

The objective is explicitly `‖candidate * gauge - reference‖_F²`, with a right-acting complex unitary and cross matrix `candidateᴴ * reference`. Exact polar existence is abstractly constructed from the matrix theorem, but no result authenticates a runtime frame, orthonormality check, NumPy SVD, floating rank, tolerance, optimizer branch, null-space completion, serialization, enclosure or certificate. Positive-semidefinite rank-deficient factors prove both endpoint inequalities but do not imply uniqueness.

## SMV and Löwdin finite-frame companions

Ten additional complete companions cover the [three reusable projector lemmas](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-001-frame-spillage.tex), their [nonnegativity](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-002-frame-spillage-nonnegative.tex) and [zero/projector-equality](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-PROJECTOR-LEM-003-frame-spillage-zero-iff-projector-equality.tex) cases; [finite Ky Fan](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-001-ky-fan-maximum.tex); [Löwdin orthonormalization](Papers/Lowdin1950/LOWDIN1950-ORTHONORMALIZATION-LEM-003-symmetric-orthonormalization.tex); SMV's [weighted rewrite](Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-001-weighted-neighbor-spillage.tex), [gauge invariance](Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-002-finite-spread-gauge-invariance.tex), [conditional weighted nonnegativity](Papers/SouzaMarzariVanderbilt2001/SMV2001-SPREAD-LEM-003-finite-spread-nonnegative.tex), [common-window minimum](Papers/SouzaMarzariVanderbilt2001/SMV2001-DISENTANGLE-THM-001-leading-eigenspace-minimization.tex), and [projected-trial initialization](Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-LEM-004-lowdin-initial-frame.tex).

Source references preserve citekey plus exact `Eqn. (n)` numbering, with bibliography-backed point-of-use footnotes. The spectral/minimum/nonnegativity companions contain literal `amsthm` statement and proof environments, including the empty-rank case in the finite majorization argument. The original frozen-neighbor result remains a **common-window adaptation**. Two later companions prove [range-constrained Ky Fan](Mathematics/ForMathlib/Analysis/Matrix/MATH-MATRIX-SPECTRAL-THM-002-outer-range-ky-fan.tex) and the [current-window constrained spillage minimum](Papers/SouzaMarzariVanderbilt2001/SMV2001-OUTERWINDOW-THM-001-constrained-spillage.tex), with all supporting range/Gram and feasibility arguments. This supplies the finite equation (21) bridge only for the unmixed $\alpha=1$ specialization of [SouzaMarzariVanderbilt2001, Eqn. (20)]; it is not a mixing/convergence theorem. Its affected evidence is [`AUD-VAL-191`](../docs/audit/trusted-base-audit.md#aud-val-191). Reconstruction is reader-derived from [Lowdin1950NonOrthogonality, Eqn. (15)], not a second printed inverse identity. Definition-only declarations and routine supporting proofs remain source-manifest/Audit-covered without inventing duplicate dossiers. Integrated evidence is [`AUD-VAL-190`](../docs/audit/trusted-base-audit.md#aud-val-190), not independent expert, scientific or publication acceptance.

Four separate companions explain [mixed-input bounds](Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-001-mixed-input-bounds.tex), [one frozen current-window maximum](Papers/SouzaMarzariVanderbilt2001/SMV2001-MIXING-THM-002-frozen-mixed-window-score.tex), and the reader-derived [exact-root](Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-001-exact-root-residual.tex) and [approximate-root](Papers/SouzaMarzariVanderbilt2001/SMV2001-INITIALIZATION-THM-002-approximate-root-residual.tex) frame-error bounds. They preserve complete explanatory proofs and distinguish the source recurrence/construction from derived invariants and residual estimates. The approximate-root bound requires positive overlap independently; none proves coupled convergence or runtime authentication. [AUD-VAL-229](../docs/audit/trusted-base-audit.md#aud-val-229) owns the fresh bounded integration evidence.

## Finite Fourier gauge locality

The [variable-character companion](BandGauge/Fourier/BG-FOURIER-GAUGE-THM-029-variable-character-locality.tex) explains the preserved real-amplitude mixer and exact spectrum/support-locality separation. The [onsite relative-gauge companion](BandGauge/Fourier/BG-FOURIER-GAUGE-THM-031-onsite-relative-gauge.tex) proves the mean-square deviation identity, constancy equivalence and two-sided unitary cancellation behind the positive-tail criterion. Both use complete mathematical proofs, explicit phase/normalization and right-action conventions, reading aliases, canonical Mermaid and matching standalone maps. These are expositions of existing candidate propositions, not new Lean results or a physical/runtime acceptance claim. The bounded evidence and inherited lint limitation are in [AUD-VAL-230](../docs/audit/trusted-base-audit.md#aud-val-230).

## Selected finite-mesh Procrustes tranche

The finite-mesh extension has selected dossiers for `BG-ALIGNMENT-THM-052` and
`BG-ALIGNMENT-THM-058`. They cover global minimization of the summed objective from one supplied
exact local polar witness per mesh point and equality of an explicit exact known-inverse control
with the unique pointwise polar field under positive definiteness at every point. The pointwise
minimum, summed uniqueness, constant/identity comparisons, zero-objective control, and exact
matrix-unitary embedding into identity/global/complete alignment families remain fully recorded in
Lean and the theorem manifest without separate dossiers.

The summed objective uses equal finite weights and imposes no cross-point regularity. The known
inverse is a conditional control, not universal ground truth. No theorem constructs a polar
witness, authenticates a runtime mesh, verifies SVD/rank/tolerance behavior, selects a
rank-deficient completion, binds external arrays, or checks a certificate.

## Finite gauge-identity tranche

The typed gauge-identity extension has dossiers for `BG-ALIGNMENT-THM-059` through
`BG-ALIGNMENT-THM-061`. They record type-derived represented dimension, identity-metric preservation
by an ordinary unitary, and the exact right-frame-action compression law. Group family, dimension,
action side, inner-product convention, sample domain, and global-versus-pointwise family remain
separate. The metric-isometry predicate does not claim a metric-aware adjoint, objective, optimizer,
or runtime binding. A left-action label does not silently define a conformable operation on the
current column-frame carrier. `BG-ALIGNMENT-THM-062` through `BG-ALIGNMENT-THM-067` add the
identity and multiplication laws for a fixed metric plus identity, composition,
conjugate-transpose, and Hermiticity laws for right conjugation; they are recorded in Lean and the
theorem manifest without separate dossiers.

## Selected exact finite-rank gauge-construction tranche

The source-neutral exact construction has selected dossiers for:

- [`BG-ALIGNMENT-THM-069-unitary-spectrum.tex`](BandGauge/Alignment/BG-ALIGNMENT-THM-069-unitary-spectrum.tex); and
- [`BG-ALIGNMENT-THM-071-exact-gauge-construction.tex`](BandGauge/Alignment/BG-ALIGNMENT-THM-071-exact-gauge-construction.tex).

They cover complex-spectrum preservation under `H'=GᴴDG` and the combined preservation/recovery
contract for `F'=F₀G`, `H'=GᴴDG`. The direct frame and represented-operator recovery identities are
fully recorded as `BG-ALIGNMENT-LEM-001/002` without separate dossiers.

The owner crosswalk is provisional because the inspected Periodic2D/3D rank-N model files were
untracked in a dirty KSD worktree. These theorems do not authenticate NumPy arrays, floating-point
unitarity or orthonormality, eigenvalue order, eigensolvers, Procrustes recovery, meshes, Fourier
transforms, artifacts, material applicability, or scientific adequacy.

## Selected complete metric-shell tranche

The source-neutral metric-shell extension has selected dossiers for `BG-FOURIER-THM-100` and
`BG-FOURIER-THM-105`. They cover the exact characterization of every finite shell change by an
attained radius and the capped no-skipped-shell consequence. Shell membership, nesting, equal-
radius ties, conditional inversion and symmetry closure, strict support/cardinality growth, and
the square, triangular, simple-cubic, and normalized FCC integer-index algebra remain fully
recorded in Lean and the theorem manifest without separate dossiers.

The results are conditional on one declared finite inventory, exact radius, and cutoff cap. They
do not authenticate an external or serialized inventory, admit a runtime symmetry group, identify
metric radius with physical hopping range, verify calculated block counts, or establish Fourier
or continuum convergence, material adequacy, scientific acceptance, or a certificate.

## Selected rank-two unitary-conjugation tranche

The exact rank-two conjugation extension has selected dossiers for `BG-FOUNDATION-THM-024` and
`BG-FOUNDATION-THM-025`. They cover equality of both canonical bands under one exact supplied
complex-unitary conjugation witness and the pointwise field-level corollary on a supplied finite
index type. Spectrum, trace, determinant, scalar-coordinate, Pauli-radius, and separate lower/upper-band
lemmas remain fully recorded in Lean and the theorem manifest without separate dossiers.

The generic spectrum step specializes pinned Mathlib unitary spectrum invariance. The supplied
unitary and post-conjugation coordinate equality are exact hypotheses. No theorem constructs or
authenticates a runtime gauge, floating orthonormality, eigensolver, band tracker, momentum mesh,
external artifact, certificate, Fourier support, truncation error, or scientific adequacy.

## Selected finite-rank analytic-parent tranche

The exact finite-rank analytic-parent extension has selected dossiers for:

- [`BG-FOUNDATION-THM-035-finite-rank-external-gap.tex`](BandGauge/Foundations/BG-FOUNDATION-THM-035-finite-rank-external-gap.tex); and
- [`BG-FOUNDATION-THM-036-finite-rank-adjacent-gap.tex`](BandGauge/Foundations/BG-FOUNDATION-THM-036-finite-rank-adjacent-gap.tex).

They cover the explicit nonempty finite-bond analytic parent's `19/10` external-gap lower bound and
its `7/(10(r-1))` adjacent retained-energy lower bound. Bond-harmonic, structure-factor,
orbital-coordinate, component-energy, and factorization results remain fully recorded in Lean and
the theorem manifest without separate dossiers.

The KSD source locator is provisional: the inspected Periodic2D/3D rank-N model and baseline files
were untracked in a dirty owner worktree. The results validate exact formulas only and do not bind
Python/NumPy execution, binary64 trigonometry, sampled minima, eigensolvers, meshes, alignment,
artifacts, material models, or scientific adequacy.

## Selected projection-support counterexample tranche

The source-specific two-band projection tranche has dossiers for
`BG-PROJECTION-THM-001` through `BG-PROJECTION-THM-008`:

- [`BG-PROJECTION-THM-001-parent-square.tex`](BandGauge/Projection/BG-PROJECTION-THM-001-parent-square.tex);
- [`BG-PROJECTION-THM-002-laurent-square-root-obstruction.tex`](BandGauge/Projection/BG-PROJECTION-THM-002-laurent-square-root-obstruction.tex);
- [`BG-PROJECTION-THM-003-unit-circle-injectivity.tex`](BandGauge/Projection/BG-PROJECTION-THM-003-unit-circle-injectivity.tex);
- [`BG-PROJECTION-THM-004-dispersion-not-finite-fourier.tex`](BandGauge/Projection/BG-PROJECTION-THM-004-dispersion-not-finite-fourier.tex);
- [`BG-PROJECTION-THM-005-projector-specification.tex`](BandGauge/Projection/BG-PROJECTION-THM-005-projector-specification.tex);
- [`BG-PROJECTION-THM-006-projector-sandwich.tex`](BandGauge/Projection/BG-PROJECTION-THM-006-projector-sandwich.tex);
- [`BG-PROJECTION-THM-007-projected-operator-not-finite-fourier.tex`](BandGauge/Projection/BG-PROJECTION-THM-007-projected-operator-not-finite-fourier.tex); and
- [`BG-PROJECTION-THM-008-spectral-projection-destroys-finite-support.tex`](BandGauge/Projection/BG-PROJECTION-THM-008-spectral-projection-destroys-finite-support.tex).

They cover the exact Laurent parent/radicand algebra, odd extreme-support obstruction,
injective unit-circle evaluation, positive-dispersion non-finiteness, algebraic lower-band
projector and sandwich identities, and the final matrix-valued finite-support contradiction.
The result is one exact counterexample under `Δt ≠ 0`; it is not a universal projection,
decay-rate, runtime-evidence, material, novelty, release, or publication claim.

## Selected normalized product-torus tranche

The source-neutral normalized product-torus extension has selected dossiers for
`BG-FOURIER-THM-124` and `BG-FOURIER-THM-125`. They cover factorization of the normalized average
of an exponential of coordinatewise additive phases and the equal-phase cardinality-power law.
The explicit total-mass-one normalization, pointwise exponential identity, arbitrary separable-
field factorization, and `Fin 2` square and `Fin 3` cube corollaries remain fully recorded in Lean
and the theorem manifest without separate dossiers.

The carrier is explicitly a finite product of Mathlib unit additive circles and the measure is the
product of their standard Haar probability measures. These factorization theorems alone do not
evaluate a one-circle integral as a Bessel function or bind an external convention.

## Selected zeroth-Bessel tranche

The attributed source-neutral Bessel extension has selected dossiers for `BG-SPECIAL-THM-014` and
`BG-FOURIER-THM-129`. They cover the full-angle exponential-cosine integral in terms of Mathlib's
`Complex.besselJ` and its normalized period-one positive sine-phase consequence. Intermediate
cosine-moment, summability, coefficient, arbitrary-product, 2-D square, and 3-D cube/scaling results
remain fully recorded in Lean and the theorem manifest without separate dossiers.

The dossiers preserve immutable provenance to the Apache-2.0 `LeanCondensedMatter` proof while
making clear that the external package is not a dependency. Neither theorem binds an external
half-open coordinate or runtime phase convention, authenticates quadrature or a runtime mesh,
proves finite-to-continuum convergence, or certifies a KSD analytic comparator, material model,
certificate, or scientific conclusion.

## Selected multidimensional gauge--locality separation tranche

The source-neutral binary product-mesh extension has selected dossiers for
`BG-FOURIER-THM-156` and `BG-FOURIER-THM-159`. They cover strictly positive omitted
matrix-Frobenius power after zero-mode truncation for the explicit `Fin 2 → ZMod 2` and
`Fin 3 → ZMod 2` witnesses. Exact Hermiticity, pointwise spectrum and ordered-band equality,
full Fourier reconstruction, truncation noncommutation, and the dimension-parametric versions
remain fully recorded in Lean and the theorem manifest without separate dossiers.

These theorems establish an exact finite representation-locality separation only. They do not
bind a runtime mesh, gauge, frame, eigensolver, coefficient array, physical hopping range,
finite-to-continuum limit, material model, certificate, or scientific conclusion.

## Selected finite Fourier least-squares tranche

The source-neutral finite-abelian extension has selected dossiers for
`BG-FOURIER-FINITE-THM-004` and `BG-FOURIER-FINITE-THM-005`. They cover the exact reconstruction-
error decomposition and the resulting least-squares minimality and equality characterization of
support truncation. The supporting coefficient-space Pythagorean identity remains fully recorded
in Lean and the theorem manifest without a separate dossier.

These theorems concern exact equal-weight finite sums on a complete character inventory. The
`BG-FOURIER-LATTICE-THM-001–005` application layer derives arbitrary-rank periodic 1-D/2-D/3-D
matrix least-squares statements from the same proof. The separate direct onsite/nononsite power
partition is recorded by `BG-FOURIER-FINITE-THM-006` and its lattice specializations
`BG-FOURIER-LATTICE-THM-006–009`. These declarations are recorded in Lean, the theorem manifest,
and the source crosswalk without separate theorem dossiers. They do not authenticate a runtime
design, quotient periods, reciprocal basis, gauge, NumPy solve, numerical rank, conditioning,
binary64 coefficient summation or route, threshold, artifact, or scientific conclusion.

## Required contents

A dossier records:

1. statement ID, status, module, and declaration;
2. exact mathematical statement;
3. immutable source identity and locator;
4. assumptions, conventions, and source-to-Lean delta;
5. statement-specific prior art and contribution boundary;
6. proof structure and concise readable proof synopsis or explicit gap; extended publication exposition belongs in the relevant argument-centred proof companion;
7. Lean dependencies and realization summary;
8. trusted-base and `#print axioms` results;
9. AI, automation, toolchain, maintainer-context, and independent-review status;
10. numerical, certificate, and external-evidence boundaries;
11. unresolved questions; and
12. review history.

Headers record Eugene Joseph M. Ragasa as author, `Apache-2.0`, and the initial completion date. Exposition changes do not rewrite that date. Historical metadata requires an auditable backfill.

## Prior art

Use the relations defined in `docs/reference-crosswalk-policy.md`:

- `formalizes`
- `adapts`
- `depends-on`
- `compares-with`
- `background-only`

`projectkoios-references` owns canonical literature identity and bibliography metadata. Mark unresolved identity as unresolved; do not mint a local canonical identity or bibliography.

For witness/separation work, the metric facts, feasible-set language, witness/infeasibility distinction, and validated lower-bound methods carry no local priority claim. The stated contribution is their source-traceable integration into a threshold-defined joint spectral and restricted aligned-operator decision procedure. A bounded terminology search does not establish novelty or priority.

## Authority

Dossiers remain explanatory documents.

- Lean and `docs/theorem-manifest.md` determine formal proof status.
- Dossier compilation proves nothing.
- A proved proposition does not establish physical applicability, valid numerical evidence, novelty, complete citation coverage, or publication readiness.
- Current dossiers are drafts unless a separate release record states otherwise.

## Build

Compile outside the repository.

```console
out="$(mktemp -d /tmp/projectkoios-proof.XXXXXX)"
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$out" proofs/path/to/dossier.tex
rm -rf "$out"
```

Do not commit generated PDFs, logs, auxiliary files, or bibliography output.

## Same constructed finite well and full unitary reconstruction

The finite-well construction, full spectrum and retained reduction now share the `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/` owner; established declaration IDs and proofs are preserved. [FM-ISW-SPECTRAL-THM-001](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FM-ISW-SPECTRAL-THM-001-full-hamiltonian-reconstruction.tex) gives the complete actual parameter/position/operator and energy/normalization correspondences, native full square unitarity, diagonal action and reconstruction of the existing 1D parent. [FM-ISW-RECT-THM-001](FiniteMatrix/QuantumMechanics/InfiniteSquareWell/FM-ISW-RECT-THM-001-full-product-reconstruction.tex) gives the actual adopted-axis construction correspondence, complete product basis and full reconstruction of the same rectangular parent, without sorting tuples or excluding degeneracy.

The existing retained companion adds complete proofs that its J consists of the first three columns of that same full U and that compression uses the adopted actual parent. These are complementary layers, not competing models. [AUD-SRC-071](../docs/audit/source-library-provenance.md#aud-src-071) identifies the read-only dirty candidate limits and [AUD-VAL-198](../docs/audit/trusted-base-audit.md#aud-val-198) identifies fresh integrated validation and visual inspection. No continuum, runtime, independent/human, scientific or publication acceptance is inferred.
