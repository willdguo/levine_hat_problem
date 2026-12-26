import Levine.ChartWalshData.SignedPivot5_1236Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot5_1236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 9 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 9 0 [0x1aa], 3, ![
    ⟨extendPacket5 0x1, extendPacket5 0x5555⟩,
    ⟨extendPacket5 0x106, extendPacket5 0x3c0e⟩,
    ⟨extendPacket5 0x4a, extendPacket5 0x19b6⟩], [
    ⟨16, [
      ⟨extendPacket5 0x4a, extendPacket5 0x4, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x5, extendPacket5 0x8a2⟩], [
      ⟨0, 1, extendPacket5 0x1322⟩,
      ⟨0, 2, extendPacket5 0x1ea8⟩,
      ⟨1, 2, extendPacket5 0x5500⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x106, extendPacket5 0x2, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x107, extendPacket5 0x3, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x14c, extendPacket5 0x6, extendPacket5 0x528⟩,
      ⟨extendPacket5 0x14d, extendPacket5 0x7, extendPacket5 0x5028⟩], [
      ⟨0, 1, extendPacket5 0x1322⟩,
      ⟨0, 2, extendPacket5 0x4320⟩,
      ⟨1, 2, extendPacket5 0x5500⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1236
