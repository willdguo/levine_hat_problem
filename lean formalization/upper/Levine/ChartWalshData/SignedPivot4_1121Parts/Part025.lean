import Levine.ChartWalshData.SignedPivot4_1121Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xd6, 0xa9], 3, ![
    ⟨extendPacket2 0x6, extendPacket2 0x1e1e⟩,
    ⟨extendPacket2 0x9, extendPacket2 0x2ad5⟩,
    ⟨extendPacket2 0x12, extendPacket2 0x6662⟩], [
    ⟨16, [
      ⟨extendPacket2 0x14, extendPacket2 0x5, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x6, extendPacket2 0x4830⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x7, extendPacket2 0x5028⟩], [
      ⟨0, 1, extendPacket2 0x3b3a⟩,
      ⟨0, 2, extendPacket2 0x62a4⟩,
      ⟨1, 2, extendPacket2 0x30e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9, extendPacket2 0x2, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x3, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x4, extendPacket2 0x2442⟩], [
      ⟨0, 1, extendPacket2 0x6e1⟩,
      ⟨0, 2, extendPacket2 0x7d2⟩,
      ⟨1, 2, extendPacket2 0x225a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
