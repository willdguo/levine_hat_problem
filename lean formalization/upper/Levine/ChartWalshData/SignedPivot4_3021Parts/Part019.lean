import Levine.ChartWalshData.SignedPivot4_3021Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3021

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x70061, 0x58003e], 6, ![
    ⟨extendPacket1 0xa50062, extendPacket1 0x4496502⟩,
    ⟨extendPacket1 0xd6007c, extendPacket1 0x340a0488⟩,
    ⟨extendPacket1 0x800080, extendPacket1 0x29042904⟩,
    ⟨extendPacket1 0x2000d9, extendPacket1 0x6000c1⟩,
    ⟨extendPacket1 0x500098, extendPacket1 0x3105690⟩,
    ⟨extendPacket1 0xc800e8, extendPacket1 0x558055e0⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd6001e, extendPacket1 0x20003, extendPacket1 0x140a410a⟩,
      ⟨extendPacket1 0x250025, extendPacket1 0x5000e, extendPacket1 0x2d000909⟩,
      ⟨extendPacket1 0xc80047, extendPacket1 0x20000f, extendPacket1 0x55004803⟩,
      ⟨extendPacket1 0x1e001e, extendPacket1 0x220003, extendPacket1 0x208a0000⟩,
      ⟨extendPacket1 0x48001e, extendPacket1 0x240003, extendPacket1 0x4c800000⟩], [
      ⟨0, 1, extendPacket1 0xb9⟩,
      ⟨0, 2, extendPacket1 0x2c8a4d2a⟩,
      ⟨0, 3, extendPacket1 0x4597⟩,
      ⟨0, 5, extendPacket1 0x51c0000⟩,
      ⟨1, 2, extendPacket1 0x2199043a⟩,
      ⟨1, 3, extendPacket1 0x43a⟩,
      ⟨1, 5, extendPacket1 0x35930000⟩,
      ⟨2, 5, extendPacket1 0x4d930000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3021
