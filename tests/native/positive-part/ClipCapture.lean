import ClipForeign
import ClipSnapshot

open ClipPilot

private def requireSome (value : Option α) (message : String) : IO α :=
  match value with
  | some value => pure value
  | none => throw (IO.userError message)

private def capture (dir : System.FilePath) (name : String) (input : ByteArray) :
    IO (Snapshot × ByteArray × ByteArray) := do
  let original ← requireSome (parse input) "invalid synthetic input layout"
  let inputPath := dir / s!"{name}-input.bin"
  IO.FS.writeBinFile inputPath original.bytes
  let (returned, auxiliary) ← nativeClip original.bytes
  unless original.bytes == (← IO.FS.readBinFile inputPath) do
    throw (IO.userError "original input bytes changed during foreign call")
  IO.FS.writeBinFile (dir / s!"{name}-returned.bin") returned
  IO.FS.writeBinFile (dir / s!"{name}-auxiliary.bin") auxiliary
  return (original, returned, auxiliary)

def main (args : List String) : IO Unit := do
  let [dir] := args | throw (IO.userError "expected the private receipt directory")
  let dir := System.FilePath.mk dir
  let (input, returned, auxiliary) ← capture dir "diagonal" diagonalInput
  let accepted ← requireSome (verify input returned diagonalWitness)
    "diagonal foreign result failed exact checker"
  unless accepted.bytes == returned do
    throw (IO.userError "success did not deliver the checked output bytes")
  IO.FS.writeBinFile (dir / "diagonal-delivered.bin") accepted.bytes
  let generated ← requireSome (packetDelivery input.bytes returned auxiliary 0)
    "automatic weighted Gram check failed for the diagonal capture"
  IO.FS.writeBinFile (dir / "diagonal-generated.bin") generated
  -- Corrupt the lowest byte of the last real word (4 becomes the next binary64 number).
  let corrupt := returned.set! 51 (returned.get! 51 + 1)
  let wrongLayout := returned.set! 0 2
  unless (verify input corrupt diagonalWitness).isNone do
    throw (IO.userError "one-word corruption passed verification")
  unless (verify input wrongLayout diagonalWitness).isNone do
    throw (IO.userError "conflicting layout passed verification")
  unless (packetDelivery input.bytes corrupt auxiliary 0).isNone &&
      (packetDelivery input.bytes wrongLayout auxiliary 0).isNone do
    throw (IO.userError "automatic packet delivery accepted a negative control")
  IO.FS.writeBinFile (dir / "diagonal-corrupt.bin") corrupt
  IO.FS.writeBinFile (dir / "diagonal-wrong-layout.bin") wrongLayout
  let (coupled, coupledReturned, coupledAuxiliary) ← capture dir "coupled" coupledInput
  let exactAccepted := (verify coupled coupledReturned coupledWitness).isSome
  let rounded := verify coupled coupledReturned roundedCoupledWitness
  if let some delivered := rounded then
    IO.FS.writeBinFile (dir / "coupled-delivered.bin") delivered.bytes
  IO.FS.writeFile (dir / "coupled-exact-status") (toString exactAccepted)
  IO.FS.writeFile (dir / "coupled-rounded-status") (toString rounded.isSome)
  IO.println "diagonal delivered checked bytes; corrupt word and layout rejected"
  IO.println s!"coupled accepted with exact fixture witness: {exactAccepted}"
  IO.println s!"coupled accepted with rounded fixture witness: {rounded.isSome}"
  let automatic := packetDelivery coupled.bytes coupledReturned coupledAuxiliary (1 / 2^99)
  if let some delivered := automatic then
    IO.FS.writeBinFile (dir / "coupled-generated.bin") delivered
  IO.FS.writeFile (dir / "coupled-generated-status") (toString automatic.isSome)
  IO.println s!"coupled accepted with generated witnesses from both foreign outputs: {automatic.isSome}"
