module

/-
Derived from SciLean, https://github.com/lecopivo/SciLean.
Upstream commit: 95f8119a2884e9c41f82136523bd5568ea7075c5
Upstream path: SciLean/FFI/FloatArray.lean
Licensed under Apache-2.0; see ../../LICENSE.
Modified for Project Koios: Ported module/public visibility to Lean 4.36. Added provenance and scope comments; declarations unchanged. These are opaque external conversions, not proved byte-preserving maps.
-/

@[expose] public section

@[extern "scilean_float_array_to_byte_array"]
opaque FloatArray.toByteArray (x : FloatArray) : ByteArray

@[extern "scilean_byte_array_to_float_array"]
opaque ByteArray.toFloatArray (x : ByteArray) (h : x.size % 8 = 0) : FloatArray
