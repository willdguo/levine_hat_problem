import Levine.ChartWalshData.SignedPivot5_2182Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_2182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x31, 0x86], 3, ![
    ⟨extendPacket1 0x6, extendPacket1 0x1e1e⟩,
    ⟨extendPacket1 0x1b4, extendPacket1 0xa0c⟩,
    ⟨extendPacket1 0xca, extendPacket1 0xce6⟩], [
    ⟨8, [
      ⟨extendPacket1 0x6, extendPacket1 0x1, extendPacket1 0x618⟩,
      ⟨extendPacket1 0xcc, extendPacket1 0x5, extendPacket1 0x2d0⟩,
      ⟨extendPacket1 0x17e, extendPacket1 0x6, extendPacket1 0x4c8⟩], [
      ⟨0, 1, extendPacket1 0x2c8b⟩,
      ⟨0, 2, extendPacket1 0xed1⟩,
      ⟨1, 2, extendPacket1 0x8da⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2182
