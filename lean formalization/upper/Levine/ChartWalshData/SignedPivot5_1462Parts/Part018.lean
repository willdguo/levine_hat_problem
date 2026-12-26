import Levine.ChartWalshData.SignedPivot5_1462Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot5_1462

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x193], 3, ![
    ⟨extendPacket1 0x3, extendPacket1 0x3333⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x5, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x7, extendPacket1 0x1980⟩], [
      ⟨0, 1, extendPacket1 0x6bc1⟩,
      ⟨0, 2, extendPacket1 0x3480⟩,
      ⟨1, 2, extendPacket1 0x3007⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3, extendPacket1 0x1, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x7f80⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x3, extendPacket1 0x4c80⟩], [
      ⟨0, 1, extendPacket1 0x6bc1⟩,
      ⟨0, 2, extendPacket1 0x3480⟩,
      ⟨1, 2, extendPacket1 0x3007⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1462
