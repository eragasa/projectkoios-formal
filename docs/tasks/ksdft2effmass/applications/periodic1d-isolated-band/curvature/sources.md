# Periodic 1D scalar-band Fourier curvature — source review

Research prerequisite for [the periodic 1D scalar-curvature tranche](index.md), before promoting a model/curvature proof or adding a numerical dependency. **Status: bounded primary-source research and candidate crosswalk only.** No new Lean declaration, runtime result, scientific validation or canonical literature identity is established here.

## 1. Which model are we actually formalizing?

Two related constructions must remain separate:

- **Scalar band-energy interpolation:** start from sampled values of one selected dispersion, construct Fourier coefficients, and evaluate/differentiate the resulting finite trigonometric polynomial. This is the immediate `periodic1d/isolated_band` / `ScalarHoppingBandShapeAnalyzer1D` consumer.
- **Localized-basis Hamiltonian interpolation:** start from declared Bloch/Wannier subspaces and Hamiltonian matrix elements, Fourier-interpolate a matrix, then diagonalize it. This is the broader Wannier/tight-binding lineage; scalar energies alone do not construct its orbitals, gauge, density or operator matrix elements.

The current KSD monograph already makes this distinction in `chapters/isolated-band-fourier-reduction.tex`, the paragraphs before “The complete centered reciprocal mesh,” and supplies the finite-polynomial curvature formula in “Band-shape and structural diagnostics,” labels `eq:training-isolated-reduced-curvature` and `eq:training-isolated-physical-curvature`. Those are owner statements to reconcile, not independent literature proof. The inspected bytes match KSD commit `4835e7bf9161729cc8f0537bcc13db083896a6ae`, branch `work/monograph-current-library-capabilities`; dirty siblings, ignored state and execution are not validated.

The broader silicon pilot's orthogonal $sp^3s^*$ reduction is a different model from the scalar 1D training slice. Its existing Slater–Koster/Vogl citations must be reviewed when that multiorbital model is selected; they do not silently turn the scalar example into a silicon Hamiltonian.

## 2. Located citation chain

These are display citations, not Formal-owned reference IDs. Canonical References identities have not been resolved for this note; no accepted crosswalk is claimed under the [reference crosswalk policy](../../../../../reference-crosswalk-policy.md).

The operator-selected working citekeys are `SlaterKoster1954`, `MadsenSingh2006`, `Yates2007` and `Marzari2012`, with exact capitalization. They identify the selected working papers below; this assignment does not promote canonical References identities or rewrite existing owner keys.

| Work | Exact inspected source window | Role and limitation |
|---|---|---|
| `SlaterKoster1954` — J. C. Slater and G. F. Koster, *Simplified LCAO Method for the Periodic Potential Problem*, Physical Review 94, 1498–1524 (1954), [DOI `10.1103/PhysRev.94.1498`][slater] | Institutional scan, printed pp. 1498–1501 / PDF pp. 1–4; §I and opening §II, especially (1)–(2) on p. 1501; visually inspected | Historical localized-orbital/Bloch-sum Hamiltonian lineage: translation phases multiply intersite matrix elements. The inspected text orthogonalizes the basis and then discusses fitting/neglecting integrals. It supplies neither a certified finite-range error bound nor the later $sp^3s^*$ silicon model. |
| W. E. Pickett, H. Krakauer and P. B. Allen, *Smooth Fourier interpolation of periodic functions*, Physical Review B 38, 2721–2726 (1988), [DOI `10.1103/PhysRevB.38.2721`][pickett] | Publisher abstract and metadata; identified as Yates et al. reference 9 and Madsen–Singh reference 3 | Prior scalar Shankland–Koelling–Wood interpolation lineage, including second-derivative applications. Full article equations are not yet read; do not cite them as reviewed. |
| `MadsenSingh2006` — G. K. H. Madsen and D. J. Singh, *BoltzTraP. A code for calculating band-structure dependent quantities*, Computer Physics Communications 175, 67–71 (2006), [DOI `10.1016/j.cpc.2006.03.007`][madsen] | `cond-mat/0602203v1`, self-numbered/PDF pp. 3–5 and reference list p. 11; §2.1 (1)–(5), §3.1 (7)–(8); inverse-mass page visually checked | Direct scalar precursor: Fourier/star-function energy interpolation and analytical derivatives, with inverse mass defined by the energy Hessian divided by $\hbar^2$. Its roughness-minimizing fit uses more basis functions than energy samples; that is not KSD's complete centered DFT algorithm. |
| `Yates2007` — J. R. Yates, X. Wang, D. Vanderbilt and I. Souza, *Spectral and Fermi surface properties from Wannier interpolation*, Physical Review B 75, 195121 (2007), [DOI `10.1103/PhysRevB.75.195121`][yates] | `cond-mat/0702554v1`, self-numbered/PDF pp. 1–5 and references p. 11; §II.B.1 (13)–(15), §II.C (21)–(30); pp. 3 and 5 visually checked | Closest explicit source for the Fourier Hamiltonian, lattice-vector derivative factors, inverse mass and the scalar-versus-matrix distinction. The nondegenerate-band formula has extra interband terms; matrix-entry Hessians are not automatically band Hessians. |
| `Marzari2012` — N. Marzari, A. A. Mostofi, J. R. Yates, I. Souza and D. Vanderbilt, *Maximally localized Wannier functions: Theory and applications*, Reviews of Modern Physics 84, 1419–1475 (2012), [DOI `10.1103/RevModPhys.84.1419`][marzari] | `1112.5411v2`, self-numbered/PDF pp. 35–37; §VI and §VI.A (97)–(102), with p. 36 visually checked | Organizing review: Bloch sums, Fourier Hamiltonian, diagonalization and finite-grid inverse transform. It distinguishes empirical fitted matrix elements from first-principles matrix elements and limits exact band reproduction after disentanglement to the inner window. |
| M. Graf and P. Vogl, *Electromagnetic fields and dielectric response in empirical tight-binding theory*, Physical Review B 51, 4940 (1995), [DOI `10.1103/PhysRevB.51.4940`][graf] | Publisher abstract; identified by Yates et al. §II.C.3 / reference 17 as a predecessor for the tight-binding effective-mass expression | Prior mass-tensor lineage. Full derivation is not yet reviewed; this is a follow-up source, not authority for an assumed endpoint. |
| J. M. Luttinger and W. Kohn, *Motion of Electrons and Holes in Perturbed Periodic Fields*, Physical Review 97, 869–883 (1955), [DOI `10.1103/PhysRev.97.869`][luttinger] | Publisher abstract and metadata only; body requires authorized access/supplied material | Historical effective-mass/envelope theory, explicitly including off-center minima and degeneracy/coupled equations. Needed for a later continuum interpretation, not a substitute for the finite Fourier identity. No login or access-control bypass was attempted. |

The owner bibliography already includes Wannier (1937), Kohn (1959), Slater–Koster (1954), Vogl–Hjalmarson–Dow (1983), Souza–Marzari–Vanderbilt and Marzari et al. (2012). This pass does not establish that those original papers have all been read. In particular, the scalar Fourier-interpolation branch should not be described as a completed Wannier construction merely because those references occur nearby.

The scalar predecessors are not a guessed historical chain: Madsen–Singh p. 11 cites Euwema et al. (1969), Koelling–Wood (1986) and Pickett et al. (1988) as references 1–3; its §2.1 attributes the roughness choice specifically to Pickett et al. Yates et al. p. 2 separately contrasts energy-only interpolation with the overlap-informed Wannier route. These are located backward citations, not a claim to have established historical priority or reviewed every predecessor.

## 3. Statement-level mapping for the proposed finite slice

| Proposed object/statement | Source support | Adaptation or open obligation |
|---|---|---|
| $H(k)=\sum_R e^{ik\cdot R}H_R$ | Slater–Koster p. 1501 (2); Yates (13)–(15); Marzari (98), (101) | Fix the actual orbital/gauge convention, finite support, coefficient construction and lattice representatives. The scalar sampled-energy model is not automatically an operator reconstruction. |
| First/second Fourier derivatives | Yates (29)–(30) | Specialize to one scalar channel and the actual 1D reduced coordinate; retain all signs and $2\pi$ factors. Finite sums do not require an infinite-series interchange theorem. |
| Inverse band mass from the energy Hessian | Madsen–Singh (8); Yates (24) | Physical wave-vector coordinates and energy/length/$\hbar$ scales are required. A chosen extremum, nonzero curvature and conditioning remain separate when a scalar mass is inverted or interpreted. |
| Matrix Hamiltonian to a band Hessian | Yates (25), (28), §II.C.2–3 | Include interband/eigenvector-response terms and the nondegeneracy/window assumptions. Do not use the scalar formula for a generic matrix or degenerate/SOC manifold. |
| Derivative-weighted omitted-hopping bound | Elementary finite-sum consequence of the derivative factors in Yates (30) | The exact proposed bound below was not located as a theorem in the inspected windows. Present it as a disclosed local derivation/adaptation, not as a quotation or already-proved result of one paper. |

For a fixed finite set of integer representatives $F$, the proposed complex scalar model is

$$
E_F(\kappa)=\sum_{m\in F}t_m e^{2\pi i m\kappa}.
$$

The intended finite differentiation identity at the analyzer's zone center is

$$
E_F''(0)=-(2\pi)^2\sum_{m\in F}m^2t_m.
$$

The candidate finite-tail estimate for $S\subseteq F$ is

$$
\sup_{\kappa\in\mathbb R}|E_F''(\kappa)-E_S''(\kappa)|
\le (2\pi)^2\sum_{m\in F\setminus S}m^2|t_m|.
$$

Its proposed proof route is finite termwise differentiation followed by the triangle inequality and unit modulus of the phase. This is a research derivation to review/formalize, **not a new accepted theorem or a bound against an unknown physical band**. The two interpolants must use the same actual coefficients and integer representatives. Replacing them by noisy fitted coefficients needs its own error budget; comparison to the parent band additionally needs interpolation/aliasing/subspace error control.

The displayed model may be complex-valued. A real-valued band requires appropriate conjugate pairing, such as symmetric support with $t_{-m}=\overline{t_m}$, or an explicitly selected real-part model. Those hypotheses are not supplied by an arbitrary finite quotient representation. The code's imaginary-tolerance diagnostic is not an exact Hermiticity proof.

For a one-dimensional physical wave vector $k=G\kappa$, $G\ne0$, the coordinate bridge is $d^2E/dk^2=G^{-2}d^2E/d\kappa^2$. With $G=2\pi/a$, this carries the lattice length as well as the phase factor. The analyzer at $\kappa=0$ is not automatically a mass calculation at silicon's selected off-center conduction valley.

## 4. Source warnings that change the proof plan

- **Representatives are part of the off-grid model.** Yates p. 3, immediately around (15), explains that supercell-equivalent representatives agree on the original mesh but differ off it, and discusses Wigner–Seitz choices and boundary weights. Freeze the centered/Nyquist/weight convention before differentiation; finite-mesh agreement alone does not determine curvature.
- **Scalar Fourier fitting is not the same algorithm as Wannier interpolation.** Madsen–Singh uses symmetry stars and a roughness-minimizing constrained fit; the selected KSD route uses a complete centered transform and explicit truncation. Cite shared model structure while recording the algorithm delta.
- **A finite tail and an infinite tail are different obligations.** Infinite-series differentiation needs suitable weighted summability or another justified regularity argument. Neither an unweighted coefficient-power residual nor a numerical energy-convergence plot supplies that hypothesis.
- **Locality is not exact finite range.** Decay can motivate a cutoff, but a quantitative discarded-tail estimate must still be derived for the actual coefficients/model.
- **A local quadratic/effective-mass interpretation is not full continuum reduction.** Keep the parent operator, band/gap/domain assumptions, envelope scaling and perturbation regime explicit; a $C^2$ hypothesis alone does not give a cubic Taylor remainder or a material-validity theorem.

## 5. Version and fidelity notes

Yates' inspected `cond-mat/0702554v1` PDF carries the arXiv submission stamp of 23 February 2007 but an internal date of 29 September 2018. Its journal work remains the 2007 article identified by DOI; this note binds the actual read bytes and does not invent a new scientific revision or equate preprint and publisher pagination. The selected equations were checked directly on the rendered pages.

An additional locality lead, He and Vanderbilt, *Exponential Decay Properties of Wannier Functions and Related Quantities*, Physical Review Letters 86, 5341–5344 (2001), [DOI `10.1103/PhysRevLett.86.5341`][he], was inspected in `cond-mat/0102016v1`, pp. 1 and 3. **That version is internally inconsistent:** p. 1 assigns the energy-matrix-element prefactor exponent $1/2$, while p. 3, after (11) and in its summary, gives $3/2$. Both pages were visually checked. Preserve the printed discrepancy; reconcile against an identified final version before adopting an exponent. No locality theorem or decay constant is adopted here, and this gap is not a prerequisite for the finite-sum identity.

## 6. Research and proof gates

- [x] Identify the actual scalar consumer and its existing owner exposition, without modifying the owner repository.
- [x] Locate primary Fourier/derivative/mass equations and inspect the crucial formulas visually, not only through extraction/search snippets.
- [x] Trace prior scalar-interpolation and tight-binding/effective-mass references, distinguishing body reading from abstract/metadata-only leads.
- [ ] Complete original-source reading for the predecessor actually used by each later claim: Pickett/Koelling–Wood for scalar interpolation, Graf–Vogl for multiband TB response, Luttinger–Kohn for continuum envelopes, and Vogl et al. for the selected silicon orbital model.
- [ ] Resolve canonical References identity/version records when an accepted crosswalk is required; then bind exact source windows, relation, formal statement revision and assumption delta. Do not use a display DOI/citekey as that identity.
- [ ] Freeze the finite model, support/representatives, real/complex convention and derivative coordinate before selecting production declarations. Keep this ahead of proof promotion, not behind a library adoption.
- [ ] Review the proposed weighted finite-tail derivation as local mathematics; do not attribute an unlocated error theorem to a background paper.
- [ ] Select existing Lean APIs and the bounded proof batch only after that statement-level reconciliation. No package pin, theorem-manifest entry, owner runtime or scientific-validation status changes in this research pass.

## 7. Inspected artifact identities and limits

| Artifact | Pages / bytes | SHA-256 | Reading limit |
|---|---|---|---|
| [Yates `cond-mat/0702554v1` PDF][yates-pdf] | 12 / 620820 | `784dcccaa5bd2c0b6cf49b5911c0d0add6a18c402a769d314d6d3d9d7ca297c9` | Text pp. 1–5, 11; visual pp. 3, 5 |
| [Madsen–Singh `cond-mat/0602203v1` PDF][madsen-pdf] | 12 / 193244 | `031c982b5dc4f21572ce72730c776524027a3961d293a6d8222e8920b669f123` | Text pp. 3–5, 11; visual p. 5 |
| [Marzari `1112.5411v2` PDF][marzari-pdf] | 64 / 3419869 | `8ef16a7c5bf3a08834776def798d34dc315b6aaaddea27cc37d2bf5937058d98` | Text pp. 35–37; visual p. 36 |
| [Slater–Koster institutional scan][slater-pdf] | 27 / 5766776 | `7fa5faa3078a29dcdd16078b6a52355c9cab92a7d033098f846a3ce88729973a` | Visual printed pp. 1498–1501 / PDF pp. 1–4; no accepted OCR |
| [He–Vanderbilt `cond-mat/0102016v1` PDF][he-pdf] | 4 / 172833 | `652e2c42874697010b8c971241ed9135f3e677265ec9e85097ebbf28c2d9f839` | Text and visual pp. 1, 3; discrepancy unresolved |

PDF page numbers above refer to those exact artifacts, not inferred journal pages. Crossref metadata was checked for seven DOI records; abstract-only predecessors remain abstract-only. These observations are not full transcriptions, complete paper-proof reviews, canonical promotion or human/scientific acceptance. Full source bytes and generated reading images are not copied into this repository.

[slater]: https://doi.org/10.1103/PhysRev.94.1498
[pickett]: https://doi.org/10.1103/PhysRevB.38.2721
[madsen]: https://doi.org/10.1016/j.cpc.2006.03.007
[yates]: https://doi.org/10.1103/PhysRevB.75.195121
[marzari]: https://doi.org/10.1103/RevModPhys.84.1419
[graf]: https://doi.org/10.1103/PhysRevB.51.4940
[luttinger]: https://doi.org/10.1103/PhysRev.97.869
[he]: https://doi.org/10.1103/PhysRevLett.86.5341
[yates-pdf]: https://arxiv.org/pdf/cond-mat/0702554v1
[madsen-pdf]: https://arxiv.org/pdf/cond-mat/0602203v1
[marzari-pdf]: https://arxiv.org/pdf/1112.5411v2
[slater-pdf]: https://users.wfu.edu/natalie/s15phy752/lecturenote/SlaterKoster.PhysRev.94.1498.pdf
[he-pdf]: https://arxiv.org/pdf/cond-mat/0102016v1
