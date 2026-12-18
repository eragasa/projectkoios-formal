namespace ClipPilot

-- The capture runner alone imports the foreign symbol. The proof and replay do not import it.
@[extern "koios_test_clip_2"]
opaque nativeClip (_input : @& ByteArray) : IO (ByteArray × ByteArray) :=
  throw (IO.userError "native clipping test library not loaded")

end ClipPilot
