module

/-
Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
Upstream path: LeanBLAS/FFI/CBLASLevelOneFloat64.lean
Licensed under Apache-2.0; see ../../LICENSE.
Modified for Project Koios: Ported module/public visibility to Lean 4.36. Retained only the first operation (dot, matrix-vector or matrix-matrix product), with its original signature and symbol. Omitted other operations and unused instances/options; added explicit namespace closure. Raw arguments do not enforce native bounds, ABI limits or error bounds.
-/

public import LeanBLAS.FFI.FloatArray

@[expose] public section

namespace BLAS.CBLAS

/-! Lean bindings to BLAS
-/


/-- ddot

summary: computes the dot product of two vectors

inputs:
- N: the number of elements in the vectors
- X: the first vector
- offX: starting offset of elements of X
- incX: the increment for the elements of X
- Y: the second vector
- incY: the increment for the elements of Y
- offY: starting offset of elements of Y

outputs:
- the dot product of X and Y

-/
@[extern "leanblas_cblas_ddot"]
opaque ddot (N : USize) (X : @& Float64Array) (offX incX : USize) (Y : @& Float64Array) (offY incY : USize) : Float


end BLAS.CBLAS
