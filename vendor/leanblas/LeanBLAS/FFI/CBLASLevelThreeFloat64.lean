module

/-
Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
Upstream path: LeanBLAS/FFI/CBLASLevelThreeFloat64.lean
Licensed under Apache-2.0; see ../../LICENSE.
Modified for Project Koios: Ported module/public visibility to Lean 4.36. Retained only the first operation (dot, matrix-vector or matrix-matrix product), with its original signature and symbol. Omitted other operations and unused instances/options; added explicit namespace closure. Raw arguments do not enforce native bounds, ABI limits or error bounds.
-/

public import LeanBLAS.FFI.FloatArray

@[expose] public section

namespace BLAS.CBLAS

/-- dgemm
inputs: alpha, A, B, beta, C
outputs: C with the matrix-matrix product
-/
@[extern "leanblas_cblas_dgemm"]
opaque dgemm (order : UInt8) (transA : UInt8) (transB : UInt8) (M : USize) (N : USize) (K : USize) (alpha : Float)
    (A : @& BLAS.Float64Array) (offA : USize) (lda : USize)
    (B : @& BLAS.Float64Array) (offB : USize) (ldb : USize) (beta : Float)
    (C : BLAS.Float64Array) (offC : USize) (ldc : USize) : BLAS.Float64Array


end BLAS.CBLAS
