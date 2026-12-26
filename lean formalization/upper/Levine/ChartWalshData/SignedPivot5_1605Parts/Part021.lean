import Levine.ChartWalshData.SignedPivot5_1605Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x53], 3, ![
    ⟨extendPacket1 0xb6, extendPacket1 0x1a6a⟩,
    ⟨extendPacket1 0xe1, extendPacket1 0x5035⟩,
    ⟨extendPacket1 0xa3, extendPacket1 0x3743⟩], [
    ⟨8, [
      ⟨extendPacket1 0x57, extendPacket1 0x3, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x5, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x6, extendPacket1 0x2222⟩], [
      ⟨0, 1, extendPacket1 0x2e29⟩,
      ⟨0, 2, extendPacket1 0x6a0b⟩,
      ⟨1, 2, extendPacket1 0x2208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1605
