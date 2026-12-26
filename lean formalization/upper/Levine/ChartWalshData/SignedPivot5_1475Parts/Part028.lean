import Levine.ChartWalshData.SignedPivot5_1475Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot5_1475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x193], 3, ![
    ⟨extendPacket3 0x3, extendPacket3 0x3333⟩,
    ⟨extendPacket3 0x106, extendPacket3 0x3c5e⟩,
    ⟨extendPacket3 0xfb, extendPacket3 0x55c7⟩], [
    ⟨8, [
      ⟨extendPacket3 0x3, extendPacket3 0x1, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0xfb, extendPacket3 0x4, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0xf8, extendPacket3 0x5, extendPacket3 0x6060⟩], [
      ⟨0, 1, extendPacket3 0x483⟩,
      ⟨0, 2, extendPacket3 0x657b⟩,
      ⟨1, 2, extendPacket3 0x33⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1475
