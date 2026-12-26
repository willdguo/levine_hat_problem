import Levine.ChartWalshData.SignedPivot4_688Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_688

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0xb7, 0x2b], 3, ![
    ⟨extendPacket5 0x3, extendPacket5 0x3333⟩,
    ⟨extendPacket5 0x14, extendPacket5 0x787c⟩,
    ⟨extendPacket5 0x21, extendPacket5 0x5505⟩], [
    ⟨8, [
      ⟨extendPacket5 0x3, extendPacket5 0x1, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x2, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x5, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x35, extendPacket5 0x6, extendPacket5 0x2d00⟩], [
      ⟨0, 1, extendPacket5 0x5481⟩,
      ⟨0, 2, extendPacket5 0x730⟩,
      ⟨1, 2, extendPacket5 0x4db1⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x17, extendPacket5 0x3, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x4, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x36, extendPacket5 0x7, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x5481⟩,
      ⟨0, 2, extendPacket5 0x730⟩,
      ⟨1, 2, extendPacket5 0x4db1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_688
