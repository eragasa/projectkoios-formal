import ClipSnapshot

open ClipPilot

private def deliverFixture (dir : System.FilePath) (name : String) (budgetSq : ℚ) :
    IO Bool := do
  let input ← IO.FS.readBinFile (dir / s!"{name}-input.bin")
  let candidate ← IO.FS.readBinFile (dir / s!"{name}-candidate.bin")
  let auxiliary ← IO.FS.readBinFile (dir / s!"{name}-auxiliary.bin")
  let delivered := packetDelivery input candidate auxiliary budgetSq
  if let some bytes := delivered then
    unless bytes == candidate do
      throw (IO.userError "delivery changed the captured candidate")
    IO.FS.writeBinFile (dir / s!"{name}-delivered.bin") bytes
  IO.FS.writeFile (dir / s!"{name}-status") (toString delivered.isSome)
  return delivered.isSome

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "expected the private owner receipt directory")
  let dir := System.FilePath.mk path
  unless (← deliverFixture dir "diagonal" 0) do
    throw (IO.userError "the diagonal candidate did not meet its zero budget")
  let coupled ← deliverFixture dir "coupled" (1 / 2^96)
  let input ← IO.FS.readBinFile (dir / "diagonal-input.bin")
  let auxiliary ← IO.FS.readBinFile (dir / "diagonal-auxiliary.bin")
  let altered ← IO.FS.readBinFile (dir / "diagonal-altered.bin")
  let layout ← IO.FS.readBinFile (dir / "diagonal-layout.bin")
  unless (packetDelivery input altered auxiliary 0).isNone &&
      (packetDelivery input layout auxiliary 0).isNone do
    throw (IO.userError "an owner-packet negative control passed")
  IO.println s!"owner diagonal candidate accepted; altered word and wrong layout rejected"
  IO.println s!"owner coupled candidate accepted at squared budget 2^-96: {coupled}"
