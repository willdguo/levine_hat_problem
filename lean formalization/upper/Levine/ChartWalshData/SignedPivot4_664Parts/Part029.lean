import Levine.ChartWalshData.SignedPivot4_664Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x84, 0xf9], 3, ![
    ⟨extendPacket3 0x2, extendPacket3 0x6666⟩,
    ⟨extendPacket3 0xde, extendPacket3 0x46ba⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6716⟩], [
    ⟨8, [
      ⟨extendPacket3 0x2, extendPacket3 0x1, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x4, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0xb14⟩,
      ⟨0, 2, extendPacket3 0x623e⟩,
      ⟨1, 2, extendPacket3 0x265⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_664
