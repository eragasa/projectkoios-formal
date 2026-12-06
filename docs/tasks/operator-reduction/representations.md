# Pre-DFT representation tracks

[Programme](index.md) · [Execution priorities](../index.md#current-priority) · [Benchmarks](benchmarks.md) · [Common protocol](protocol.md) · [HF endpoint](hartree-fock.md)

**Scheduling:** develop the representation required by the next selected benchmark, not two unbounded framework rewrites. The plane-wave/Bloch and localized-orbital tracks share reduction contracts but have different basis/metric/geometry obligations. Neither is a claim of a completed DFT implementation.

## Three representation levels must remain distinct

The shared structure is

$$
\mathcal H\ \xleftarrow{\ B_D\ }\ \mathbb C^D\ \xleftarrow{\ C_M\ }\ \mathbb C^M,
\qquad J=B_D C_M.
$$

Here $\mathcal H$ is the physical parent state space, $B_D$ synthesizes states in a finite computational basis of size $D$, and $C_M$ selects/represents the retained states of a reduced model of size $M$. Computational basis size, retained-state count and momentum/quadrature sample count are different parameters. Their approximation errors are not interchangeable.

A plane-wave cutoff or atomic-orbital basis defines the computational representation. Selecting retained orbitals/bands is another reduction. A continuum operator also requires admissible trial functions in its operator or explicitly declared form domain; a finite matrix identity does not supply that correspondence.

The existing [semantic frame](../../architecture/lean/ProjectKoios/OperatorReduction/FiniteFrame.md) describes an isometric synthesis of labelled retained states with an exact selected-subspace range. Its [representation consumer](../../architecture/lean/ProjectKoios/OperatorReduction/FrameRepresentation.md) separates intrinsic state matrix elements from a compatible finite ambient coordinate representation. Generic finite labels are not an unstated source enumeration or runtime order.

## Two computational basis tracks

“Localized-orbital DFT” and “plane-wave DFT” here mean different computational bases for orbitals, not orbital-based versus orbital-free DFT. Both tracks should feed the common state/subspace/operator comparison interfaces without being forced into the same raw-array convention.

### Localized atomic-orbital track

For basis functions $\chi_\mu$ and orbital coefficients $C_{\mu n}$,

$$
\psi_n=\sum_\mu C_{\mu n}\chi_\mu,\qquad
S_{\mu\nu}=\langle\chi_\mu,\chi_\nu\rangle.
$$

With admissible operator-domain functions, Hamiltonian matrix elements are $H_{\mu\nu}=\langle\chi_\mu,\widehat H\chi_\nu\rangle$. If a form formulation is used instead, its correspondence and assumptions must be explicit. Nonorthogonal trial-basis matrix elements must not be mistaken for ordinary operator-coordinate matrices.

The generalized finite orbital problem and normalization are

$$
HC=SC\varepsilon,\qquad C^\dagger SC=I.
$$

- [ ] Freeze the actual basis family, normalization, centers, spin convention, integration scheme and linear-dependence/conditioning policy. Oscillator or hydrogen reference functions alone do not implement Gaussian/Slater atomic-orbital integral machinery.
- [ ] Preserve the overlap metric. Raw atomic-orbital basis functions are generally not the orthonormal retained frame represented by `FiniteFrame`.
- [ ] Add a metric-aware representation bridge or explicitly tracked orthonormalization. An inverse-square-root construction requires the appropriate positive-definiteness/independence assumptions; do not hide nearly dependent directions.
- [ ] Bind physical retained-state normalization through $C_M^\dagger S C_M=I$, rather than incorrectly assuming $C_M^\dagger C_M=I$ in the original orbital coordinates.
- [ ] Specify one- and two-electron matrix elements, occupations and density conventions before an HF application. Do not introduce another state/Hamiltonian framework merely to name these inputs.

### Plane-wave / Bloch-cell track

At fixed quasimomentum, a proposed normalized cell basis is

$$
\phi_{\mathbf G\mathbf k}(\mathbf r)
=|\Omega|^{-1/2}e^{i(\mathbf k+\mathbf G)\cdot\mathbf r}.
$$

The cell, reciprocal vectors and Bloch boundary convention must make this the intended orthonormal family. Then the computational overlap is the identity, and the isometric-frame structure applies naturally. This is not by itself a proved continuum-domain or runtime-array binding.

- [ ] Freeze direct/reciprocal geometry, cell normalization, positive/negative Fourier phases, units, kinetic cutoff, finite reciprocal inventory and its dependence on $\mathbf k$.
- [ ] Keep cutoff convergence, momentum sampling and retained-band reduction separate. Pointwise orthonormality does not establish a smooth or periodically sewn frame family.
- [ ] Test diagonal kinetic energy and nontrivial local-potential Fourier coupling; the free-particle case alone does not exercise the latter.
- [ ] Specify density representation, Fourier/quadrature/FFT correspondence and sampling weights when actual calculations are selected; no runtime backend is adopted by this plan.
- [ ] Later physical PW-DFT use still needs electrostatics, ion/pseudopotential/PAW choices and any augmentation/overlap terms appropriate to that model. Ordinary box/Bloch examples do not establish these.

A full periodic HF implementation is not a gate on this track. Bloch-cell models can establish the representation and local-operator handling independently of the atomic/molecular HF example.

### Shared density bookkeeping

For a declared occupation convention, represented orbitals give $\rho(\mathbf r)=\sum_n f_n|\psi_n(\mathbf r)|^2$, with spin and momentum weights added explicitly when required. In nonorthogonal orbital coordinates, if $P=C f C^\dagger$ denotes the coefficient density matrix, particle count uses $\operatorname{Tr}(PS)$, not an unqualified $\operatorname{Tr}(P)$. Do not call a spin-summed or fractionally occupied coefficient matrix an orthogonal projector without checking its metric and occupation convention.
