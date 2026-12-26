import Levine.ChartWalshData.SignedPivot5_1203Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot5_1203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 9 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 9 0 [0x11e], 3, ![
    ⟨extendPacket5 0x1, extendPacket5 0x5555⟩,
    ⟨extendPacket5 0x104, extendPacket5 0x5a78⟩,
    ⟨extendPacket5 0x4a, extendPacket5 0x19b6⟩], [
    ⟨16, [
      ⟨extendPacket5 0x105, extendPacket5 0x3, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x4, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x5, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x1d03⟩,
      ⟨0, 2, extendPacket5 0x5f87⟩,
      ⟨1, 2, extendPacket5 0x7005⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1, extendPacket5 0x1, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x14e, extendPacket5 0x6, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x14f, extendPacket5 0x7, extendPacket5 0x140a⟩], [
      ⟨0, 1, extendPacket5 0x658e⟩,
      ⟨0, 2, extendPacket5 0x502⟩,
      ⟨1, 2, extendPacket5 0x7005⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1203
