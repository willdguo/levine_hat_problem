import Levine.ChartWalshData.SignedPivot5_1475Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot5_1475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0xde00de00db0093], 3, ![
    ⟨extendPacket1 0x1000100030003, extendPacket1 0x5555555533333333⟩,
    ⟨extendPacket1 0x6000600410186, extendPacket1 0x1e1e1e1e5415245e⟩,
    ⟨extendPacket1 0xa000a008101c9, extendPacket1 0x19e619e64d5511d5⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6000600420003, extendPacket1 0x2000200030001, extendPacket1 0x1e001e0060062222⟩,
      ⟨extendPacket1 0x700070081004f, extendPacket1 0x3000300040006, extendPacket1 0x480348034444208a⟩,
      ⟨extendPacket1 0xb000b0082004c, extendPacket1 0x5000500050007, extendPacket1 0x44224422244202a8⟩,
      ⟨extendPacket1 0xc000c00420003, extendPacket1 0x6000600030001, extendPacket1 0x2a802a800000000⟩,
      ⟨extendPacket1 0xd000d00420003, extendPacket1 0x7000700030001, extendPacket1 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket1 0x6548654861cb223b⟩,
      ⟨0, 2, extendPacket1 0x58b958b9344f26b8⟩,
      ⟨1, 2, extendPacket1 0x4773477351070033⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1475
