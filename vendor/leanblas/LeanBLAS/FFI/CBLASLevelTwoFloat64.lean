module

/-
Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
Upstream path: LeanBLAS/FFI/CBLASLevelTwoFloat64.lean
Licensed under Apache-2.0; see ../../LICENSE.
Modified for Project Koios: Ported module/public visibility to Lean 4.36. Retained only the first operation (dot, matrix-vector or matrix-matrix product), with its original signature and symbol. Omitted other operations and unused instances/options; added explicit namespace closure. Raw arguments do not enforce native bounds, ABI limits or error bounds.
-/

public import LeanBLAS.FFI.FloatArray

@[expose] public section

namespace BLAS.CBLAS


/-- dgemv

summary: computes the product of a matrix and a vector

inputes:
- M: the number of rows in the matrix
- N: the number of columns in the matrix
- alpha: the scalar
- A: the matrix
- offA: starting offset of elements of A
- lda: the leading dimension of A
- X: the vector
- offX: starting offset of elements of X
- incX: the increment for the elements of X
- beta: the scalar
- Y: the vector
- offY: starting offset of elements of Y
- incY: the increment for the elements of Y

outputs: Y with the product of A and X

C interface
```
void cblas_dgemv(const enum CBLAS_ORDER Order, const enum C, const int M, const int N,
                 const double alpha, const double *A, const int lda, const double *X,
                 const int incX, const double beta, double *Y, const int incY);
```
-/
@[extern "leanblas_cblas_dgemv"]
opaque dgemv (order : UInt8) (transA : UInt8) (M : USize) (N : USize) (alpha : Float)
    (A : @& Float64Array) (offA : USize) (lda : USize)
    (X : @& Float64Array) (offX incX : USize) (beta : Float)
    (Y : Float64Array) (offY incY : USize) : Float64Array



end BLAS.CBLAS
