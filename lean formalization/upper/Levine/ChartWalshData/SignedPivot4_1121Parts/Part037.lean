import Levine.ChartWalshData.SignedPivot4_1121Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x73, 0x5c], 3, ![
    ⟨extendPacket5 0x3, extendPacket5 0x3333⟩,
    ⟨extendPacket5 0x15, extendPacket5 0x2d29⟩,
    ⟨extendPacket5 0x21, extendPacket5 0x5505⟩], [
    ⟨16, [
      ⟨extendPacket5 0x15, extendPacket5 0x2, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x3, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x5, extendPacket5 0x2222⟩], [
      ⟨0, 1, extendPacket5 0x3f6e⟩,
      ⟨0, 2, extendPacket5 0x2f42⟩,
      ⟨1, 2, extendPacket5 0x1122⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3, extendPacket5 0x1, extendPacket5 0x1122⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x6, extendPacket5 0x5028⟩,
      ⟨extendPacket5 0x37, extendPacket5 0x7, extendPacket5 0x410a⟩], [
      ⟨0, 1, extendPacket5 0x402e⟩,
      ⟨0, 2, extendPacket5 0x5002⟩,
      ⟨1, 2, extendPacket5 0x1122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
