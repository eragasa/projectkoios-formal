# Numerics reading plan and seed bibliography

Supports the [numerics implementation/formalization task](../index.md), including the actual `projectkoios-optimization` quadrature and ordered/batched reduction contracts inspected there. This is targeted source reading for error, stability, data locality and parallel execution—not a new catalog, whole-library transcription project or completed proof review.

## 1. Seed bibliography and verification status

The initial four books were supplied twice and deduplicated. Four further arithmetic/verification works were then supplied. [references.bib](references.bib) now contains **eight unique entries**, retaining all working keys:

| Working key | Edition | Initial role |
|---|---|---|
| `Higham2002` | Accuracy and Stability of Numerical Algorithms, 2nd | Rounding models, forward/backward error, conditioning, summation and product error analysis |
| `GolubVanLoan2013` | Matrix Computations, 4th | Structure, locality, vectorization/parallel matrix operations and numerical linear algebra |
| `MullerEtAl2018` | Handbook of Floating-Point Arithmetic, 2nd | IEEE arithmetic, FMA, enhanced reductions, compiler behavior and verification |
| `QuarteroniSaccoSaleri2007` | Numerical Mathematics, 2nd | Quadrature, discretization, stability/convergence and analytical error bounds |
| `BoldoMelquiond2011` | Flocq, ARITH 2011 | Format/rounding specifications and the architecture of a floating-point proof library |
| `BoldoMelquiond2017` | Computer Arithmetic and Formal Proofs, 2017 | Formal specification, error-free transformations, automation and compilation |
| `DaumasMelquiond2010` | Rounded-operator certification, TOMS 37(1), article 2 | Gappa-style bound generation and explicit proof-checking boundaries |
| `RumpOgitaOishi2008` | Accurate summation Part I, SISC 31(1) | Error-free transforms and faithful summation with explicit arithmetic assumptions |

- [x] Deduplicate the initial entries, add the four arithmetic works and preserve all working keys.
- [x] Check author/publisher metadata against the sources below. This is not a full-book reading or source-statement verification. Numeric edition fields are used for biblatex presentation.
- [ ] Reconcile the seed with References-owned records before canonical adoption or projection; this local `.bib` is a non-authoritative task display/reading seed, not a second catalog.
- [ ] Inventory already supplied/admitted editions, source files and existing notes before seeking another copy. Pin actual edition/printing, exact bytes and printed/PDF locators when consumed.
- [ ] Check applicable author/publisher errata against the actual printing, keeping source text and proposed corrections distinct.

### Verified metadata correction and date distinctions

**`GolubVanLoan2013`:** Hopkins Press gives [DOI `10.56021/9781421407944`](https://www.press.jhu.edu/books/title/10678/matrix-computations), not the supplied SIAM-prefix DOI `10.1137/1.9781421407944`. The seed uses the publisher DOI and retains the key, 2013 year, fourth edition, authors and ISBN. The publisher lists 15 February 2013.

**`Higham2002`:** [the author's book page](https://nhigham.com/accuracy-and-stability-of-numerical-algorithms/) and [Crossref's DOI metadata](https://api.crossref.org/works/10.1137%2F1.9780898718027) confirm the 2002 second edition and print/electronic ISBN distinction. Later digital publication dates do not change the book year. The SIAM book page denied automated access; no access control was bypassed.

**`MullerEtAl2018`:** [Springer's record](https://link.springer.com/book/10.1007/978-3-319-76526-6) confirms the nine authors, second edition, Birkhäuser Cham, 2018, hardcover ISBN 978-3-319-76525-9 and the supplied eBook DOI. Different format ISBNs/dates do not identify the same source bytes.

**`QuarteroniSaccoSaleri2007`:** [Springer's record](https://link.springer.com/book/10.1007/b98885) confirms the second edition, series/volume, authors, DOI and hardcover ISBN. Retain the 2007 edition/copyright year; the record also lists a 19 October 2006 hardcover release and 2010 dates for other formats. Do not turn those format dates into unreviewed edition changes.

## 2. First reading tranche — quadrature plus reduction error

Read these strands together so SIMD/parallel semantics are considered from the start, rather than after an exact-real quadrature theorem has been implemented.

### Higham2002 — arithmetic model and accumulation

- [ ] Read the floating-point model and basic error-analysis material, then the summation treatment. Publisher chapter labels identify Chapter 2, *Floating Point Arithmetic*, Chapter 3, *Basics*, and Chapter 4, *Summation*. Verify exact theorem/algorithm/page locators in the supplied edition.
- [ ] Record rounding assumptions, exceptional/subnormal cases, admissible product/sum models and the hypotheses behind any gamma-style error factors; do not assume them for arbitrary hardware.
- [ ] Separate sequential, pairwise/tree and compensated reductions, including absolute error and cancellation/conditioning. Map each result to an actual declared reduction schedule.
- [ ] Connect the analysis to the owner's ordered scalar contract versus backend-owned batched reduction; do not claim a general theorem certifies an opaque BLAS implementation.
- [ ] Identify the sample/product/summation lemmas needed for the total quadrature error budget.

Source aids: [SIAM book record](https://epubs.siam.org/doi/book/10.1137/1.9780898718027), [Chapter 4 record](https://epubs.siam.org/doi/10.1137/1.9780898718027.ch4), [author errata](https://nhigham.com/errata-for-accuracy-and-stability-of-numerical-algorithms-second-edition/). Metadata or a contents record is not proof that the chapter was read.

### QuarteroniSaccoSaleri2007 — analytical quadrature

- [ ] Locate and read the one-dimensional composite trapezoidal rule and its analytical error argument; record exact section/theorem/pages rather than guessing from another edition.
- [ ] Record smoothness, domain, derivative bounds, panel/node count, endpoint treatment and the precise error constant. Keep this discretization error separate from machine arithmetic.
- [ ] Crosswalk the result to pinned Mathlib's existing `trapezoidal_integral` and `trapezoidal_error_le_of_c2`, including its within-derivative bound and oriented-interval scope.
- [ ] Bind owner `point_count = m` to `m - 1` panels and distinguish the full endpoint-inclusive rule from its explicitly homogeneous-Dirichlet restriction.
- [ ] Identify only genuinely missing analytical lemmas; do not reproduce an existing Mathlib theorem or expand this first tranche into ODE/PDE solver development.

### MullerEtAl2018 — actual machine and compiler behavior

The publisher contents identify *Enhanced Floating-Point Sums, Dot Products, and Polynomial Values* (pp. 163–192), *Languages and Compilers* (pp. 193–230), *Interval Arithmetic* (pp. 453–477) and *Verifying Floating-Point Algorithms* (pp. 479–511). These are reading targets, not completed chapter reviews.

- [ ] Pin formats, rounding modes, subnormal handling, FMA versus separate operations and the actual arithmetic model required by the selected backend.
- [ ] Read the relevant enhanced-reduction and compiler sections; identify when vectorization, reassociation, contraction or fast-math changes the specified numerical operation.
- [ ] Distinguish reproducibility, correct rounding, faithful rounding and a supplied error bound; none is inferred merely from finite outputs or binary64 storage.
- [ ] Read interval/verification material needed for a bounded certificate/refinement proposal; assess any Lean floating-point library separately at an immutable compatible revision.

### GolubVanLoan2013 — layout, batching and parallel structure

The publisher contents identify §§1.2–1.3 (*Structure and Efficiency*, *Block Matrices and Algorithms*), §1.5 (*Vectorization and Locality*) and §1.6 (*Parallel Matrix Multiplication*). These are the first performance-oriented reading targets.

- [ ] Read those sections and extract explicit work, memory/locality and parallelism assumptions; distinguish a cost model from a measured speedup.
- [ ] Connect them to the owner's immutable contiguous arrays, diagonal mass storage, `numpy.matmul` batching and separable `einsum` contractions without silently changing APIs.
- [ ] Specify which claims require actual layout, processor/thread, cache or communication models; do not infer SIMD instructions or BLAS reduction topology from Python syntax.
- [ ] Queue the relevant conditioning, least-squares and spectral chapters for later owner capabilities, after locating exact statements. Do not broaden the initial quadrature tranche into a new linear-algebra backend or touch the protected Pareto block.

## 3. Floating-point verification strand

Use the [floating-point/TwoSum task and template review](../floating-point.md) alongside the first tranche, not as a claim that a Coq library or numerical tool has already been integrated into Lean.

- [x] Check the three added paper DOI records against Crossref and the 2017 book against [Elsevier's publisher record](https://shop.elsevier.com/books/computer-arithmetic-and-formal-proofs/boldo/978-1-78548-112-3). The paper metadata are [Flocq](https://api.crossref.org/works/10.1109%2FARITH.2011.40), [Gappa](https://api.crossref.org/works/10.1145%2F1644001.1644003) and [accurate summation](https://api.crossref.org/works/10.1137%2F050645671). TOMS uses article 2 and article-qualified pages; retain `2:1--2:20`, rather than confusing Crossref's flattened `1--20` with the issue's ordinary page range.
- [ ] **BoldoMelquiond2011:** read the library's separation of formats, real interpretation, rounding and arithmetic correctness. Select exact source declarations/revision before using its proofs; Coq/Rocq proofs do not become Lean theorems by citation or transcription.
- [ ] **BoldoMelquiond2017:** start with the publisher-listed Chapters 1 and 3 (arithmetic and format/operator formalization), 4 (automation), 5 (error-free computations), then 7 (compilation). These are contents-level targets; exact propositions/pages and full chapter reading remain open.
- [ ] **DaumasMelquiond2010:** read how rounded expressions and bound proofs are represented. Use [Gappa's documentation](https://gappa.gitlabpages.inria.fr/gappa/) to identify the generator, proof artifact, checker and arithmetic assumptions separately. A printed bound or a proof accepted by another prover is not automatically checked by Lean; any bridge needs its own explicit soundness/trusted-base boundary.
- [x] **RumpOgitaOishi2008:** inspect the opening of §2, Algorithm 2.1 and equation (2.5) in the [public author-hosted copy](https://www.tuhh.de/ti3/paper/rump/RuOgOi07I.pdf), physical/self-numbered pp. 4–5. This 33-page copy has SHA-256 `db0d0800c1e48af5fd4f3dd45258d36fead7187fdd95d50a9b4a0175a0e9fb60`; it is not identified as byte-equivalent to the journal's pp. 189–224. Those two pages were text-read and visually inspected; this is not a review of the full paper or summation proofs.
- [ ] Complete the selected error-free/summation proof reading and reconcile exact publication locators. Preserve representable inputs, one binary working precision, nearest-even rounding, no overflow and the source's allowance for underflow/subnormals. Do not silently strengthen this to a no-underflow model or weaken it to arbitrary `fl : ℝ → ℝ`.
- [ ] Review existing Lean candidates and their source/licence/toolchain fit before creating another format library; use the [five-library reuse evaluation](../library-evaluation.md) alongside the floating-point task. Prioritize FloatLib and selected kernel-only LeanCert APIs without treating their metadata match as a completed compatibility or proof audit.

## 4. Deliverables and handoff into Formal

- [ ] For each consumed statement, record work/edition/printing, page/theorem/algorithm locator, assumptions, constants, exceptional cases and any erratum or adaptation.
- [ ] Maintain distinct source-supported notes for analytical error, representation/evaluation error, reduction schedule and cost/performance assumptions; link them to concrete owner APIs.
- [ ] Reuse References/Ingestion evidence and guarded Obsidian projection into `projectkoios-notes`. Full transcription requires supplied or permitted material; otherwise use paraphrased notes, short attributed excerpts and explicit access/coverage gaps. No full book text belongs here.
- [ ] Feed the identified artifacts into Formal's existing reading consumer, keeping automated extraction, manual transcription, translation if needed, reading notes and proof status distinct.
- [ ] Select a bounded proof batch from the [main checklist](../index.md), with real owner-facing use, source/library fit, complete proofs and affected-target validation.
- [ ] Keep bibliography verification, source fidelity, kernel checking, numerical tests, benchmarks and human/scientific acceptance separate. This reading plan performs no canonical promotion, owner mutation, dependency adoption, purchase, publication or protected Git action.
