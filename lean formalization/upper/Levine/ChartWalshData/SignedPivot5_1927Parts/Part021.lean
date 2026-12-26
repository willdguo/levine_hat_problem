import Levine.ChartWalshData.SignedPivot5_1927Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1927

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x73, 0xe8], 3, ![
    ⟨extendPacket1 0x3, extendPacket1 0x3333⟩,
    ⟨extendPacket1 0x18c, extendPacket1 0x57d8⟩,
    ⟨extendPacket1 0x1c5, extendPacket1 0x7c1d⟩], [
    ⟨8, [
      ⟨extendPacket1 0x18f, extendPacket1 0x3, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x49, extendPacket1 0x6, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0x7, extendPacket1 0x8c4⟩], [
      ⟨0, 1, extendPacket1 0x4c19⟩,
      ⟨0, 2, extendPacket1 0x6d5d⟩,
      ⟨1, 2, extendPacket1 0x1d3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1927
