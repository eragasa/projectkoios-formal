# Löwdin source equations and finite-coordinate adaptation

These mathematical transcriptions preserve source numbering and distinguish printed claims from reader-derived consequences. Display key `Lowdin1950NonOrthogonality` is dossier-local bibliography metadata, not an accepted cross-repository citekey. The inspected local AIP scan has SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`. Printed pp. 365 and 367 are physical PDF pp. 2 and 4; rights are unassessed, and no PDF/transcript bytes are copied into this repository.

## Overlap correction

[Lowdin1950NonOrthogonality, Eqn. (1)], printed p. 365 / PDF p. 2:

$$
S_{\mu\nu}=\int\phi_\mu^*\phi_\nu\,d\tau-\delta_{\mu\nu}.
$$

The source permits real or complex atomic orbitals and starts with individual normalization, hence $S_{\mu\mu}=0$. The finite column-frame adaptation is $S=F^\dagger F-I$, with no physical orbital realization or individual normalization built into the total definition. Thus $I+S=F^\dagger F$ is the full Gram matrix. This $S$ must not be identified with the full projected Gram matrix named $S$ in [SouzaMarzariVanderbilt2001, Eqn. (23)].

## Construction and orthonormality

[Lowdin1950NonOrthogonality, Eqn. (15)], printed p. 367 / PDF p. 4:

$$
\boldsymbol\varphi=\boldsymbol\phi\,(I+S)^{-1/2}.
$$

This equation prints only the forward construction. The integrated definition uses the equivalent right action on column matrices, $F(\sqrt{I+S})^{-1}$. Exact identities require positive definiteness of the Gram matrix; total matrix inversion is not a rank-deficient pseudoinverse convention.

[Lowdin1950NonOrthogonality, Eqn. (16)], same page:

$$
\varphi_\mu=\phi_\mu-\frac12\sum_\alpha\phi_\alpha S_{\alpha\mu}+\frac38\sum_{\alpha,\beta}\phi_\alpha S_{\alpha\beta}S_{\beta\mu}-\cdots.
$$

This is the source's component binomial series. Its convergence and truncation error are not current Lean results; continuous functional calculus and invertibility prove the finite orthonormality identity without that series.

[Lowdin1950NonOrthogonality, Eqn. (17)], same page:

$$
\int\varphi_\mu^*\varphi_\nu\,d\tau=\delta_{\mu\nu}.
$$

The formal conclusion is $Q^\dagger Q=I$ for $Q=F(\sqrt{F^\dagger F})^{-1}$ under positive-definite Gram data. The reconstruction $Q\sqrt{F^\dagger F}=F$ is a **reader-derived consequence** of [Lowdin1950NonOrthogonality, Eqn. (15)] under those hypotheses. It is not a second identity printed in Eqn. (15). No direct attribution to a later uninspected equation is needed for that local algebraic proof.

## Subsequent use: context, not additional formal coverage

[Lowdin1950NonOrthogonality, Eqn. (18)], printed p. 367 / PDF p. 4:

$$
\boldsymbol\psi=\boldsymbol\phi\,\mathbf x=\boldsymbol\phi(I+S)^{-1/2}\mathbf C=\boldsymbol\varphi\,\mathbf C.
$$

[Lowdin1950NonOrthogonality, Eqn. (19)], same page:

$$
\psi_j=\sum_{\mu=1}^{n}\varphi_\mu C_{\mu j}.
$$

[Lowdin1950NonOrthogonality, Eqn. (20)], same page:

$$
H'_{\mu\nu}=\int\varphi_\mu^*H_{\mathrm{op}}\varphi_\nu\,d\tau.
$$

[Lowdin1950NonOrthogonality, Eqn. (21)], same page, repeats the component series for the orthonormalized functions:

$$
\varphi_\mu=\phi_\mu-\frac12\sum_\alpha\phi_\alpha S_{\alpha\mu}+\frac38\sum_{\alpha,\beta}\phi_\alpha S_{\alpha\beta}S_{\beta\mu}-\cdots.
$$

These passages explain why the orthonormalized functions are useful for molecular-orbital coefficients and Hamiltonian matrix elements. They are not separately formalized here. No molecular or crystal calculation, power-series convergence, nearest-frame variational theorem, numerical inverse-square-root certification or scientific-validity claim follows from the finite Gram identities.
