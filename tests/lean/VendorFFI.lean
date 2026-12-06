module

import SciLean.FFI.FloatArray
import LeanBLAS.FFI.CBLASLevelOneFloat64
import LeanBLAS.FFI.CBLASLevelTwoFloat64
import LeanBLAS.FFI.CBLASLevelThreeFloat64
import Mathlib.Algebra.Field.Defs
meta import Lean

/-! Bounded vendored-interface tests. No external function is evaluated, no native
library is loaded, and no mathematical claim about a backend result is assumed.
The opaque value symbols are reported explicitly rather than described as proved
implementation refinements. These tests do not create production declarations. -/

#check FloatArray.toByteArray
#check ByteArray.toFloatArray
#check FloatArray.toFloat64Array
#check BLAS.Float64Array.toFloatArray
#check BLAS.CBLAS.ddot
#check BLAS.CBLAS.dgemv
#check BLAS.CBLAS.dgemm
#check #f64[1, 2, 3]

example : (default : BLAS.Float64Array).size = 0 := by decide +kernel

example : True := by
  fail_if_success have _inst : CommRing Float := inferInstance
  fail_if_success have _inst : Field Float := inferInstance
  -- Opaque conversion declarations provide no reduction proof of preservation.
  fail_if_success have _h : FloatArray.empty.toFloat64Array.size = 0 := by rfl
  trivial

example (_x _y : BLAS.Float64Array) : True := by
  -- Even the empty dot product is not a specified logical operation here.
  fail_if_success have _h : BLAS.CBLAS.ddot 0 _x 0 1 _y 0 1 = (0 : Float) := by rfl
  trivial

open Lean Meta in
run_cmd do
  let env ← getEnv
  let modules : Array Name := #[
    `SciLean.FFI.FloatArray,
    `LeanBLAS.FFI.FloatArray,
    `LeanBLAS.FFI.CBLASLevelOneFloat64,
    `LeanBLAS.FFI.CBLASLevelTwoFloat64,
    `LeanBLAS.FFI.CBLASLevelThreeFloat64]
  let interfaces : Array Name := #[
    ``FloatArray.toByteArray, ``ByteArray.toFloatArray,
    ``FloatArray.toFloat64Array, ``BLAS.Float64Array.toFloatArray,
    ``BLAS.CBLAS.ddot, ``BLAS.CBLAS.dgemv, ``BLAS.CBLAS.dgemm]
  let standard : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]
  let loaded := env.header.moduleNames.filter fun n =>
    (`SciLean).isPrefixOf n || (`LeanBLAS).isPrefixOf n
  unless loaded.size == modules.size && modules.all loaded.contains do
    throwError "unexpected vendored import cone: {loaded}"
  for name in interfaces do
    let some info := env.find? name | throwError "missing external interface {name}"
    if ← Lean.Elab.Command.liftTermElabM (isProp info.type) then
      throwError "external interface unexpectedly asserts a proposition: {name}"
  let mut count := 0
  let mut rows : Array Json := #[]
  for (name, _) in env.constants do
    if let some index := env.getModuleIdxFor? name then
      let owner := env.header.moduleNames[index.toNat]!
      if modules.contains owner then
        count := count + 1
        let axioms ← collectAxioms name
        for ax in axioms do
          unless standard.contains ax do
            throwError "unexpected axiom {ax} in {name}"
        rows := rows.push <| Json.mkObj [
          ("declaration", toJson name.toString),
          ("module", toJson owner.toString),
          ("axioms", toJson (axioms.map Name.toString))]
  if count == 0 then throwError "empty vendor audit"
  logInfo m!"VENDOR_FFI_AUDIT {Json.compress <| Json.mkObj [
    ("modules", toJson (loaded.map Name.toString)),
    ("opaque_value_interfaces", toJson (interfaces.map Name.toString)),
    ("declarations", toJson count), ("rows", toJson rows)]}"
