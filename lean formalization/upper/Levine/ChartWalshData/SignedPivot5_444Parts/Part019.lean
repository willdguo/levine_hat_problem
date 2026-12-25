import Levine.ChartWalshData.SignedPivot5_444Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0xa6, 0x1ba], 7, ![
    ⟨extendPacket1 0x1f1, extendPacket1 0x1201⟩,
    ⟨extendPacket1 0xda, extendPacket1 0x1f82⟩,
    ⟨extendPacket1 0x18, extendPacket1 0x7f84⟩,
    ⟨extendPacket1 0x6c, extendPacket1 0x788⟩,
    ⟨extendPacket1 0x108, extendPacket1 0x3ea0⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x610⟩,
    ⟨extendPacket1 0x148, extendPacket1 0x3ec0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0x4, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x13, extendPacket1 0x3300⟩], [
      ⟨0, 1, extendPacket1 0x13f8⟩,
      ⟨0, 2, extendPacket1 0x3292⟩,
      ⟨0, 4, extendPacket1 0x1218⟩,
      ⟨1, 2, extendPacket1 0x1e0⟩,
      ⟨1, 4, extendPacket1 0x2184⟩,
      ⟨2, 4, extendPacket1 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_444
