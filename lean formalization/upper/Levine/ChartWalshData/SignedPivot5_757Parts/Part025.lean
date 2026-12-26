import Levine.ChartWalshData.SignedPivot5_757Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x164, 0x58], 7, ![
    ⟨extendPacket2 0x71, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x9a, extendPacket2 0x1f82⟩,
    ⟨extendPacket2 0x18, extendPacket2 0x7f84⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x7e08⟩,
    ⟨extendPacket2 0x1a0, extendPacket2 0x7610⟩,
    ⟨extendPacket2 0x148, extendPacket2 0xea0⟩,
    ⟨extendPacket2 0x1c8, extendPacket2 0x8c0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0x4, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0xb, extendPacket2 0x3480⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x34da⟩,
      ⟨0, 3, extendPacket2 0x1420⟩,
      ⟨1, 2, extendPacket2 0x2d8⟩,
      ⟨1, 3, extendPacket2 0x22c4⟩,
      ⟨2, 3, extendPacket2 0x2222⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_757
