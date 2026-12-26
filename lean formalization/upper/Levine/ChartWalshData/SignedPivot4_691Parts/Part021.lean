import Levine.ChartWalshData.SignedPivot4_691Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_691

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xe7, 0xa8], 3, ![
    ⟨extendPacket1 0x13, extendPacket1 0x3337⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x3f38⟩,
    ⟨extendPacket1 0xde, extendPacket1 0x268a⟩], [
    ⟨8, [
      ⟨extendPacket1 0x13, extendPacket1 0x1, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x3a, extendPacket1 0x6, extendPacket1 0x1122⟩], [
      ⟨0, 1, extendPacket1 0x13a0⟩,
      ⟨0, 2, extendPacket1 0x1b42⟩,
      ⟨1, 2, extendPacket1 0x223⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_691
