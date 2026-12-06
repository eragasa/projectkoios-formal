module

import ProjectKoios.Numerics.Blas.DotProduct
meta import Lean

/-! Synthetic word-level checker and arithmetic-view controls. No source parser,
external numerical process, native FFI call or compiled proof-by-evaluation is used. -/

open ProjectKoios.Numerics.Certificates.DotProduct
open ProjectKoios.Numerics.Blas.DotProduct

namespace CheckedDotTests

example : True := by
  fail_if_success have _inst : CommRing Float := inferInstance
  fail_if_success have _inst : Field Float := inferInstance
  trivial

def basic : Request where
  x := [0x3ff0000000000000, 0x4000000000000000]
  y := [0x4008000000000000, 0x4010000000000000]
  count := 2
  offsetX := 0
  strideX := 1
  offsetY := 0
  strideY := 1
  result := 0x4026000000000000
  tolerance := 0

example : basic.check = true := by decide +kernel
example : { basic with result := 0 }.check = false := by decide +kernel
example : { basic with result := 0x4028000000000000 }.check = false := by decide +kernel
example : { basic with result := 0x4024000000000000 }.check = false := by decide +kernel
example : { basic with result := 0x7ff0000000000000 }.check = false := by decide +kernel
example : { basic with result := 0x7ff8000000000000 }.check = false := by decide +kernel
example : { basic with tolerance := -1 }.check = false := by decide +kernel
example : { basic with x := [2^64, 0] }.check = false := by decide +kernel
example : { basic with result := 2^64 + 0x4026000000000000 }.check = false := by decide +kernel
example : { basic with x := [0x7ff8000000000000, 0] }.check = false := by decide +kernel
example : { basic with x := [0xfff0000000000000, 0] }.check = false := by decide +kernel
example : { basic with strideX := 0 }.check = false := by decide +kernel
example : { basic with strideY := 2^31 }.check = false := by decide +kernel
example : { basic with offsetX := 2^64 }.check = false := by decide +kernel
example : { basic with offsetY := 1 }.check = false := by decide +kernel
example : { basic with x := [] }.check = false := by decide +kernel
example : { basic with count := 2^31 }.check = false := by decide +kernel
example : boundsCheck (2^61) 0 0 1 = false := by decide +kernel

def strided : Request := { basic with
  x := [0x7ff8000000000000, 0x3ff0000000000000, 0, 0x4000000000000000]
  y := [0, 0x4008000000000000, 0, 0x4010000000000000]
  offsetX := 1, strideX := 2, offsetY := 1, strideY := 2 }

example : strided.check = true := by decide +kernel
example : { strided with strideX := 3 }.check = false := by decide +kernel
example : { strided with offsetX := 0 }.check = false := by decide +kernel

def empty : Request := { basic with x := [], y := [], count := 0, result := 0 }
example : empty.check = true := by decide +kernel
example : { empty with result := 0x8000000000000000 }.check = true := by decide +kernel
example : { empty with offsetX := 1 }.check = false := by decide +kernel
example : { empty with result := 0x3ff0000000000000 }.check = false := by decide +kernel

def subnormal : Request := { basic with
  x := [1], y := [0x3ff0000000000000], count := 1, result := 1 }
example : subnormal.check = true := by decide +kernel
example : { subnormal with result := 0 }.check = false := by decide +kernel
example : { subnormal with y := [1], result := 0 }.check = false := by decide +kernel
example : { subnormal with y := [1], result := 0, tolerance := 1/(2^2148 : ℚ) }.check = true := by
  decide +kernel

def cancellation : Request := { basic with
  x := [0x4340000000000000, 0x3ff0000000000000, 0xc340000000000000]
  y := [0x3ff0000000000000, 0x3ff0000000000000, 0x3ff0000000000000]
  count := 3, result := 0x3ff0000000000000 }
example : cancellation.check = true := by decide +kernel
example : { cancellation with result := 0 }.check = false := by decide +kernel
example : { cancellation with result := 0, tolerance := 1 }.check = true := by decide +kernel

-- A concrete mathematical guarantee is obtained only from the checked certificate.
example : |realValue basic.result - dotProduct
    (fun i : Fin basic.count => realValue (basic.x.getD (basic.offsetX + i.val*basic.strideX) 0))
    (fun i : Fin basic.count => realValue (basic.y.getD (basic.offsetY + i.val*basic.strideY) 0))| ≤
      (basic.tolerance : ℝ) :=
  basic.check_sound (by decide +kernel)

open Lean in
run_cmd do
  let env ← getEnv
  let prefixes : Array Name := #[`FloatLib, `LeanCert, `ProjectKoios.Numerics]
  let standard : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]
  for m in env.header.moduleNames do
    if (`SciLean).isPrefixOf m || (`LeanBLAS).isPrefixOf m ||
        (`LeanCert.CertifiedBounds.Li2).isPrefixOf m ||
        m.toString.endsWith "NativeFPU.Unchecked" ||
        (`LeanCert.Tactic.Verification).isPrefixOf m then
      throwError "excluded proof/execution cone imported: {m}"
  let mut rows : Array Json := #[]
  for (name, _) in env.constants do
    if let some index := env.getModuleIdxFor? name then
      let owner := env.header.moduleNames[index.toNat]!
      if prefixes.any (·.isPrefixOf owner) then
        let axioms ← collectAxioms name
        for ax in axioms do
          unless standard.contains ax do throwError "unexpected axiom {ax} in {name}"
        let impl := Compiler.getImplementedBy? env name
        if let some implementation := impl then
          unless name.toString.endsWith ".ctorIdx" &&
              implementation.toString == name.toString ++ "._impl" do
            throwError "unqualified implementation replacement {name} -> {implementation}"
        rows := rows.push <| Json.mkObj [
          ("name", toJson name.toString), ("module", toJson owner.toString),
          ("axioms", toJson (axioms.map Name.toString)),
          ("compiler_equality", toJson (Compiler.hasCSimpAttribute env name)),
          ("implemented_by", toJson (impl.map Name.toString))]
  if rows.isEmpty then throwError "empty numerical proof audit"
  logInfo m!"CHECKED_DOT_AUDIT {Json.compress <| Json.mkObj [
    ("modules", toJson ((env.header.moduleNames.filter fun m =>
      prefixes.any (·.isPrefixOf m)).map Name.toString)), ("rows", toJson rows)]}"

end CheckedDotTests
