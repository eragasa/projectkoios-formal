# Rectangular finite Dirichlet extension

This is a derived finite Cartesian extension of the same adopted infinite-square-well model, not an oblique lattice or another physical well. [`RectangularProblem.lean`](RectangularProblem.lean) owns construction; [`RectangularSpectrum.lean`](RectangularSpectrum.lean) owns full spectral analysis. Existing `PIABND-RECT-*` names, IDs, statements and proof bodies are preserved across this split.

The parameterized grid is $\prod_a\operatorname{Fin}(N_a)$. Its relative point has component $L_a(j_a+1)/(N_a+1)$, while an adopted well's actual point adds its lower wall. The adopted grid carries only counts: mass and endpoints remain in the existing Physlib well. Every adopted axis is an existing one-dimensional `DirichletGrid`; the parent action is proved equal to the sum of their actual Hamiltonian actions through coordinate updates, with no modulo wrap.

The spectral family is the actual product of normalized finite sine coefficients. Finite distributivity factors its counting inner products; native orthonormality and cardinality prove full span. Actual parent eigen-equations use the exact additive finite sine-dispersion energies, not continuum squared-quantum-number levels. Canonical basis representation gives a square unitary $U$ and the named full reconstruction of the same constructed parent.

```mermaid
flowchart TD
    data["Adopted well and interior counts"]
    axes["Existing actual one-dimensional axis Hamiltonians"]
    parent["Independent coordinate-update sum H"]
    basis["Actual complete normalized product basis"]
    reconstruction["Same parent matrix H = U diag(E) U†"]
    data --> axes
    axes --> parent
    basis --> reconstruction
    parent --> reconstruction
```

Product labels need not be energy ordered and degeneracy does not obstruct orthogonality or full reconstruction. Higher-dimensional retained-cutoff selection is not implemented. The algebraic core includes empty/zero cases; adopted grids have positive counts and inherit positive widths/mass. A zero-dimensional inventory is a type-level algebraic case, not a physical endorsement.

Generic product geometry remains at [`Mathematics/Analysis/InnerProductSpace/PiL2.lean`](../../../Mathematics/Analysis/InnerProductSpace/PiL2.lean). Sources and validation remain separately recorded in `AUD-SRC-070/071` and `AUD-VAL-197/198`. See the [declaration manifest](../../../../docs/theorem-manifest.md#adopted-finite-well-construction-full-decomposition-and-retained-binding), [construction/spectral controls](../../../../tests/lean/InfiniteSquareWellSpectral.lean), and [preserved product controls](../../../../tests/lean/PiabNdRectangular.lean). These finite exact results provide no continuum tensor-product transport, oblique metric operator, runtime flattening/ordering authentication or scientific certificate.
