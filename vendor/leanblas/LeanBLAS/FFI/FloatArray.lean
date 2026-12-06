module

/-
Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
Upstream path: LeanBLAS/FFI/FloatArray.lean
Licensed under Apache-2.0; see ../../LICENSE.
Modified for Project Koios: Ported module/public visibility to Lean 4.36. Retained only the existing binary64 carrier, its size, conversions and literal macro; omitted unused scalar formats and the linter option. Added scope documentation; retained API bodies unchanged.
-/

@[expose] public section

namespace BLAS

/-- A byte-backed binary64 buffer with byte length divisible by eight.
This invariant alone does not establish native layout or conversion correctness. -/
structure Float64Array where
  data : ByteArray
  h_size : data.size % 8 = 0

instance : Inhabited Float64Array := ⟨.emptyWithCapacity 0, by decide⟩

/-- The number of binary64 slots represented by the byte-length invariant. -/
def Float64Array.size (a : Float64Array) := a.data.size / 8

/-- External conversion to the byte-backed BLAS carrier; preservation is not assumed. -/
@[extern "leanblas_float_array_to_byte_array"]
opaque _root_.FloatArray.toFloat64Array (a : FloatArray) : Float64Array

/-- External conversion from the BLAS carrier; preservation is not assumed. -/
@[extern "leanblas_byte_array_to_float_array"]
opaque Float64Array.toFloatArray (a : Float64Array) : FloatArray

macro "#f64[" xs:term,* "]" : term => `((FloatArray.mk #[$xs,*]).toFloat64Array)

end BLAS
