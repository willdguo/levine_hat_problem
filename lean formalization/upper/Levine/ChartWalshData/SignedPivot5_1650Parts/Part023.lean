import Levine.ChartWalshData.SignedPivot5_1650Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_1650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x195], 8, ![
    ⟨extendPacket2 0xb2, extendPacket2 0x6202⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x110, extendPacket2 0x6a04⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x110⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x140⟩,
    ⟨extendPacket2 0xe4, extendPacket2 0x7d08⟩,
    ⟨extendPacket2 0x1c0, extendPacket2 0x6f20⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x2, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x8b, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x51, extendPacket2 0x22, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x1c2, extendPacket2 0x29, extendPacket2 0x942⟩], [
      ⟨0, 1, extendPacket2 0x40af⟩,
      ⟨0, 2, extendPacket2 0xa0a⟩,
      ⟨0, 3, extendPacket2 0xa0a⟩,
      ⟨0, 5, extendPacket2 0x35f⟩,
      ⟨1, 2, extendPacket2 0x4803⟩,
      ⟨1, 5, extendPacket2 0x15d9⟩,
      ⟨2, 3, extendPacket2 0xa0a⟩,
      ⟨2, 5, extendPacket2 0xa0a⟩,
      ⟨3, 5, extendPacket2 0x1f9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1650
