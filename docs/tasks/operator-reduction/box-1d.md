# First 1D Dirichlet box: mathematical contract and proof list

[Programme](index.md) · [Common protocol](protocol.md#first-contract-to-freeze) · [Benchmarks](benchmarks.md) · [Source observation](../../audit/source-owner-repositories.md#aud-src-066)

**Scope:** one source-qualified exact mathematical case, with eight interior coordinates and three retained states. The common-candidate comparison and observable are proposed extensions, not tests already performed by the source calculation. This is a model/proof contract, not a frozen numerical run, scientific acceptance or execution authorization; linked Lean results have only their separately manifested status. Only the [declaration manifest](../../theorem-manifest.md) assigns formal status.

## 1. TeX sources and adaptations

Owner: `ksdft2effmass`, branch `docs/composite-band-exposition`, commit `31b2f6fefff0bdff3fb16fecc181aafdf0918411`. Although the repository is dirty, the five selected source files match that commit byte-for-byte. Exact hashes and access limits are in `AUD-SRC-066`. This internal source inspection does not establish accepted reading of the monograph's external references.

| Owner-relative source | Exact locator | Use |
|---|---|---|
| `docs/publications/research-monograph/appendices/D-particle-in-a-box-residuals.tex` | `app:particle-box`, lines 35–156 | continuum domain, finite matrix, energies and dispersion |
| Same appendix | lines 158–304 | spectral retention and three inequivalent residuals |
| Same appendix | lines 306–370 | decomposition ambiguity and restricted model classes |
| `docs/publications/research-monograph/chapters/quantum-states-and-operators.tex` | lines 305–453 and 619–800 | physical model, operator signs, finite sine modes and sampling normalization |
| `calculations/piab1d/protocol.md` | continuum/finite realization and identifiability sections | current case and interpretation limits |
| `calculations/piab1d/run_01_calculation.py` | configuration and `decomposition_shift` | dimensions, units, illustrative shift and thermal parameter |
| `calculations/piab1d/README.md` | successor ownership and evidence boundary | PhysKit model/solver ownership and unsealed development execution |

The maintained calculation is `calculations/piab1d/`, not `calculations/research-monograph/particle-in-box/`. Its script imports the model and solver from PhysKit. Neither the retired local Python model paths nor the retained execution are a Formal runtime refinement.

## 2. Physical reference and finite parent

The physical model is a spinless particle on $\Omega=(0,L)$, with $L,m,\hbar>0$, state space $\mathcal H=L^2((0,L);\mathbb C)$ and

$$
H_{\mathrm{box}}=-\frac{\hbar^2}{2m}\frac{d^2}{dx^2},
\qquad
\mathcal D(H_{\mathrm{box}})=H^2(0,L)\cap H_0^1(0,L).
$$

Boundary values mean Sobolev traces, not evaluation of arbitrary $L^2$ representatives. The interior potential is zero; confinement belongs to the domain. The source gives

$$
\psi_n(x)=\sqrt{2/L}\sin(n\pi x/L),
\qquad E_n=\frac{\hbar^2\pi^2n^2}{2mL^2},\quad n\ge1.
$$

These continuum domain, spectral and completeness statements remain analytic inputs/open realization obligations here. Pinned Physlib supplies square-well parameters, a restricted measure and a Hilbert-space carrier, but its Hamiltonian/ESA/system entries are informal. Its closed-box carrier also needs an explicit measure/carrier identification with the open-interval model.

Use the source's nondimensional convention $L=m=\hbar=1$ for numerical coordinates, not for SI values of the physical quantities. The physical length and energy scales are $L$ and $E_0=\hbar^2/(mL^2)$. Bars are suppressed on the dimensionless finite matrices and position coordinates below: physical energy matrices are $E_0$ times the displayed matrices, physical position-squared observables are $L^2$ times their displayed matrices, and the physical shift is $E_0S$. Spatial dimension is one, ambient coordinate count is $D=8$, retained rank is $M=3$, and the dimensionless spacing is $h=1/(D+1)=1/9$. The exact finite parent on $\mathbb C^8$ is

$$
H_D=\frac1{2h^2}\operatorname{tridiag}(-1,2,-1),
\qquad x_j=jh,\quad 1\le j\le D.
$$

Endpoints are not independent coordinates. Reference modes and energies are

$$
v_n(j)=\sqrt{\frac2{D+1}}\sin\frac{jn\pi}{D+1},
\qquad
\varepsilon_{n,D}=2(D+1)^2\sin^2\frac{n\pi}{2(D+1)},
\quad 1\le n\le D.
$$

**Native sign:** `Piab1d.dirichletHamiltonian D h kineticScale` multiplies the negative-diagonal second-derivative stencil. This case requires `kineticScale = -1/2`, not `+1/2`. `PIAB1D-SPECTRUM-THM-016` gives the scaled cosine vector equation with nonzero spacing; it does not prove nonzero, ordered, unit-normalized or complete eigenvectors for arbitrary natural indices.

### Checked finite units boundary

The model-specific [units module](../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/Units.lean) constructs $E_0=a^2/(mL^2)$ from Physlib dimension-tagged length, mass and action and gives coherent energy/Hamiltonian quantities across unit choices. `PIAB1D-UNITS-LEM-004` identifies its finite matrix with the existing scalar API at spacing $L/(D+1)$ and kinetic coefficient $-a^2/(2m)$ under positive length and mass. `LEM-003/005` prove energy-unit covariance in a fixed dimensionless coefficient basis. These are supporting finite model bindings; the factory leaves action free, while the later explicit adopted-model specialization identifies the existing SI scalar action without authenticating runtime words. Continuum/sampling/physical-amplitude normalization obligations below remain. Provenance and affected validation are `AUD-SRC-067` and `AUD-VAL-194`.

### Same construction, full spectrum and retained reduction

The [bounded consolidation](../../audit/finite-well-consolidation.md) attaches the existing finite construction, actual normalized complete spectrum and proper retained reduction to the same adopted well. Explicit width/mass/existing-SI-action, offset and operator/energy correspondences identify the prior quantity factory with the actual constructed parent. Named full square reconstructions now use that parent in 1D and on rectangular product grids, with no energy-sorting or degeneracy-cut inference. The original eight-node J is proved to be exactly the first three columns of that same full U, and its compression uses the same actual H. These declarations are assigned status only in the [root manifest](../../theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding), with source/integrated evidence `AUD-SRC-071`/`AUD-VAL-198`; this does not close the residual, continuum, sampling, runtime or scientific-acceptance obligations below.

## 3. Retained states and physical correspondence

Let $J=[v_1\ v_2\ v_3]:\mathbb C^3\to\mathbb C^8$, $P=JJ^\dagger$, $Q=I-P$, and $A=J^\dagger H_DJ$. The intended reference identity is $A=\operatorname{diag}(\varepsilon_{1,D},\varepsilon_{2,D},\varepsilon_{3,D})$. The [finite sine-basis module](../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/SineBasis.lean) now proves the prescribed normalized family's orthonormality and full span in the complex coefficient space (`PIAB1D-SINE-THM-001`) and constructs the native basis from those proofs. The [concrete retained control](../../../ProjectKoios/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RetainedControl.lean) now constructs the actual first-three-state complex span, its native basis and exact-range semantic frame, and binds the prescribed matrix columns and synthesis. `PIAB1D-RETAINED-LEM-009`–`018` prove Hermitian idempotence, exact projector range, parent commutation, diagonal coordinate compression, ambient reconstruction and matching intrinsic state/operator pairings. The typed energy readouts include $E_0$; numerical $E_0=1$ is needed to recover the displayed nondimensional convention, using the existing half-angle energy identity. `THM-001` packages the concrete invariant-mode projector facts, not an assumed isometry field or a native spectral-measure identification at zero scale. Runtime column/state identity remains separate.

Spectral retention is an oracle/control for subspace selection. Restricted fitting below is not unrestricted exact recovery, but this case alone does not establish a new selection algorithm or novelty. Later methods work must also exercise a trial-space/selection rule not supplied the exact retained eigenbasis as its answer.

Euclidean amplitudes $v_j$ and dimensionless nodal amplitudes $u_j=v_j/\sqrt h$ differ: $u^\dagger(hI)u=v^\dagger v$. To relate these to the earlier physical wavefunction, define $\bar\psi_n(\xi)=\sqrt L\,\psi_n(L\xi)$. The intended pointwise sine identity is $v_n(j)=\sqrt h\,\bar\psi_n(x_j)$, equivalently $v_n(j)=\sqrt{Lh}\,\psi_n(Lx_j)$ for physical spacing $Lh$. Physical nodal amplitudes therefore divide $v_j$ by $\sqrt{Lh}$, not $\sqrt h$. These explicit smooth-function identities and their measure/carrier bindings remain sampling proof obligations, not interpolation-error estimates or sampling of arbitrary $L^2$ equivalence classes.

An oracle lift can send full finite sine modes to the corresponding continuum sines. Its isometry, range and inclusion in $\mathcal D(H_{\mathrm{box}})$ require proofs before any unbounded-operator intertwining statement. The existing `operatorMatrixElements` accepts a total algebraic linear map and supplies no partial-domain bridge. No raw finite/continuum operator subtraction or global operator-norm convergence is used.

## 4. Restricted output and common-candidate rule

Use the following **exact rational adaptation** of the source-authored decimal shift:

$$
S=\begin{pmatrix}
1/2&1&2/5\\
1&-1/4&-3/4\\
2/5&-3/4&3/4
\end{pmatrix},
\qquad T_0=A-S,
\qquad K(c)=T_0+cI_3,\quad c\in\mathbb R.
$$

This is an illustrative alternative-reference fit: $T_0$ is not declared to be the physical kinetic operator, nor $cI$ the physical box potential. The physical decomposition remains $A=A+0$. Python's binary64 `0.4` is not exactly $2/5$; the rational adaptation is not stored-word authentication. The source's `0.1` thermal parameter has the same distinction.

Fix the primary output before comparison: scalar least-squares fitting predicts $c_F=\operatorname{Tr}(S)/3=1/3$. The existing theorem proves the diagonal loss statement; the full-Frobenius split and concrete substitution remain obligations. Source diagonal, real-symmetric tridiagonal and unrestricted classes are subsequent controls, not parallel studies. Diagonality here is in retained sine coordinates, not physical position-space locality.

For predeclared positive numerical thresholds $\epsilon_E,\epsilon_H$ in the chosen $E_0$ energy coordinates, compare the same output $K(c_F)$ against the same $A$ using

$$
\delta_E(c)=\max_{1\le n\le3}|\lambda_n(K(c))-\varepsilon_{n,D}|,
\qquad
\delta_H(c)=\frac{\|K(c)-A\|_F}{\sqrt3}.
$$

The displayed discrepancies and thresholds are dimensionless numerical coordinates; their physical energy magnitudes and bounds are obtained by multiplying by $E_0$. A physical tolerance specified in another unit context must first be converted consistently and divided by $E_0$; no such tolerance-conversion theorem or runtime binding is claimed here. Eigenvalues increase with their index. The second quantity is normalized Frobenius magnitude, not operator norm; an action bound needs the explicit factor-$\sqrt3$ Frobenius/operator comparison. The energy zero is fixed; no nuisance energy shift is fitted after choosing $c$. Retained coordinates are identified by $J$, with no independent per-channel unitary optimization. Passive relabeling must conjugate $A$, $K$ and the observable together and transport the candidate class, rather than redefining that class in the new basis.

The test is the conjunction of spectral, aligned-matrix and observable inequalities for this one $c_F$. Failure of that output does not prove class infeasibility. The separate feasibility question is whether one common $c$ satisfies all inequalities, not whether three independently chosen witnesses do. Numerical tolerance values remain execution-owned inputs to be frozen before a run; none is inferred from old verifier tolerances or scientific acceptance.

## 5. Observable and retention channel

Choose position squared, $X_D^2=\operatorname{diag}(x_j^2)$, with $O=J^\dagger X_D^2J$. For dimensionless energies use $b=1/10$, corresponding to physical inverse temperature $b/E_0$, and define

$$
\rho_b(B)=\frac{e^{-bB}}{\operatorname{Tr}(e^{-bB})},
\qquad
\delta_O(c)=\left|\operatorname{Tr}\!\left(O[\rho_b(K(c))-\rho_b(A)]\right)\right|.
$$

This conditional finite canonical observable is proposed here, not reported as already calculated in Appendix D. Hermiticity, exponential positivity and a nonzero partition trace require justification. Canonical normalization avoids selecting eigenvectors at degeneracy. A scalar shift cancels from the normalized density, so changing $c$ alone cannot repair a state/observable mismatch caused by $T_0$.

Require $\delta_O(c_F)\le\epsilon_O$ for a predeclared positive numerical threshold in the chosen $L^2$ coordinates, alongside the two energy tests. Both the displayed observable and its discrepancy are dimensionless; their physical length-squared values and bound multiply by $L^2$. Binding a supplied physical tolerance to this coordinate threshold remains separate proof/runtime work. The full-parent observable has a separate omitted-population channel

$$
p_{\mathrm{tail}}=\frac{\sum_{n=M+1}^{D}e^{-b\varepsilon_{n,D}}}{\sum_{n=1}^{D}e^{-b\varepsilon_{n,D}}}.
$$

Deriving its observable bound needs the actual spectral retention and $0\le X_D^2\le I$ in the displayed dimensionless coordinates, equivalently $0\le X_{\mathrm{phys},D}^2\le L^2I$ for the physical position-squared operator; the numerical tail selector does not supply an exact certificate. Continuum thermal tails and observable identification are separate. The fixed source rank $M=3$ is not automatically its independently computed tail-based rank recommendation.

## 6. Controls and separate errors

- **Positive oracle:** $K=A$ or unrestricted shift fitting makes retained spectral/matrix/conditional-observable discrepancies zero. Retention and continuum errors remain. This is a control, not novelty or kinetic/potential identification.
- **Nontrivial output:** scalar $K(c_F)$ excludes the source shift's off-diagonal entries. Prove full Frobenius optimality; do not infer spectral or observable optimality from it.
- **Spectral blindness:** interchange distinct represented reference modes while holding the physical frame and observable fixed. Prove unchanged eigenvalue multiset and nonzero aligned-matrix discrepancy. This is not simultaneous passive relabeling.
- **Boundary:** compare Dirichlet with declared cyclic closure on the same eight coordinates, with corner coefficient $-1/(2h^2)$. The two-corner difference is not an interior continuum potential.
- **Negative input controls:** reject unrestricted natural indices as nonzero modes, missing quadrature normalization, a positive native kinetic prefactor, and unproved rational-to-stored-word identification.

Keep continuum realization, grid dispersion, retained population/subspace loss, restricted-class fitting, alignment mistakes, observable identification, eigensolver error, quadrature/interpolation and arithmetic/data authentication separate. An exact finite parent is not a discretization certificate; an algebraic eigen-equation is not eigensolver verification.

## 7. Things to prove directly from the TeX

Row numbers are local task labels, not declaration IDs or another status registry. Existing IDs and presentation kinds remain unchanged. “Reuse” identifies a checked proposition whose hypotheses still need concrete discharge.

| Order | Obligation and source locator | Reuse and exact remaining gap |
|---|---|---|
| 1 | Positive matrix/native signed-stencil binding; appendix 80–156, chapter 663–788 | `PIAB1D-UNITS-LEM-004` now binds the dimensional finite matrix to the old spacing/sign convention; `LEM-003/005` establish its unit covariance. Reuse `PIAB1D-FD-THM-002` and `PIAB1D-SPECTRUM-THM-016` for the complex/vector forms. Concrete source entries, physical-constant/runtime identification and row 2 remain separate; no replacement matrix carrier |
| 2 | Sine formula, admissible nonzero modes, unit normalization, orthogonality, completeness and increasing finite energies; chapter 738–797 | `MATH-TRIG-FINITE-LEM-001/002` supply the actual normalization sum; `PIAB1D-SINE-THM-001` and `DEF-003` prove/package the prescribed complex orthonormal basis. `LEM-001/005` bind the unchanged old $2i$ convention to the extra $\sqrt{2/(D+1)}$ factor; `LEM-004/017/018` give explicit order and unit-aware eigen-equations. The separate native decreasing eigenvalue-list adapter remains open; no runtime sorting is authenticated |
| 3 | Concrete $J$, retained range, $P^2=P$ and $PH_D=H_DP$; appendix 158–223 | `PIAB1D-RETAINED-DEF-001`–`008` construct actual states/span/native basis/frame/coordinates; `LEM-009`–`018` derive exact-range projection, commutation and retained/embedded/intrinsic energy representations. `THM-001` is the concrete commuting orthogonal-projector result. Positive-scale source ordering, numerical $E_0=1$ specialization and runtime correspondence must not be conflated; runtime-column authentication remains open |
| 4 | Three concrete residuals; appendix 225–304 | `QM-COMPRESSION-THM-001/002`, with idempotence/commutation for the unmatched identity; `PIAB1D-BOUNDARY-THM-001` for the declared closure, with dimension/scale binding |
| 5 | Nonzero shift and decomposition ambiguity; appendix 306–341 | `QM-IDENTIFIABILITY-THM-001/002` are real-matrix algebra. Bind this rational input and explicitly justify any complexification |
| 6 | Full scalar Frobenius split and $c_F=1/3$; appendix 342–370 | `QM-MODEL-FIT-THM-005` proves diagonal loss only; the off-diagonal constant described in its docstring is not a full-matrix conclusion in its type |
| 7 | Diagonal/tridiagonal/unrestricted controls; appendix 342–370 | `QM-MODEL-FIT-THM-003/004/006` prove coordinate-support fitting; still check symmetry and the source class, without assigning position-space locality |
| 8 | One-candidate spectral/matrix/observable acceptance and simultaneous covariance | Proposed extension, not printed Appendix D conclusions. Reuse comparison/gauge laws at their actual real/complex scope; never combine independently selected witnesses |
| 9 | Canonical-density/position-squared comparison and omitted-population bound | Proposed observable extension: prove partition-trace positivity, normalization and the tail bridge, not acceptance of a runtime probability record |
| 10 | Continuum normalization, domain, complete spectral realization and oracle lift; appendix 35–78, chapter 305–453 and 619–661 | Open realization here; pinned square-well Hamiltonian/ESA/system entries are informal. No assumed endpoint package closes this row |
| 11 | Sampling normalization on its actual function/measure domain; chapter 789–797 | Smooth selected sine samples are not arbitrary $L^2$ sampling or a general interpolation/quadrature theorem |
| 12 | Exact energy-error bound and fixed-mode convergence; appendix 120–156 | The [private draft](../ksdft2effmass/calculations/box.md) uses native `Real.abs_sub_sin_le` and `Real.sin_sq_le_sq`; it is not a production result. Mode-dependent constants do not yield uniform convergence over proportional indices |
| 13 | Parameters, decimals, ordering, solver residuals and outputs | Separate runtime/refinement boundary. The maintained execution is unsealed development evidence; Formal runtime scientific-certificate count remains zero |

Rows 1–7 form the bounded finite source-control path. Row 2's explicit finite basis and energy-family facts are now implemented, with the native decreasing-list adapter still open; row 3's actual finite retained-state construction is now implemented, while runtime identity remains open. Row 4's concrete residual/boundary instantiations and real/complex API correspondence are the next finite source-control obligations. The continuum rows do not block that explicitly finite control, but they block calling it a verified continuum realization. Rows 8–9 add the proposed common-candidate observable test. Higher dimensions, Bloch cells, oscillator, hydrogen, HF, new runtime machinery and global queue changes are outside this slice.
