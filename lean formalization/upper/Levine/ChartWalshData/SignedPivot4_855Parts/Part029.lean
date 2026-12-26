import Levine.ChartWalshData.SignedPivot4_855Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0xfd], 3, ![
    ⟨extendPacket3 0x5, extendPacket3 0x2d2d⟩,
    ⟨extendPacket3 0x46, extendPacket3 0x1f2e⟩,
    ⟨extendPacket3 0xf9, extendPacket3 0x4781⟩], [
    ⟨8, [
      ⟨extendPacket3 0x5, extendPacket3 0x1, extendPacket3 0x528⟩,
      ⟨extendPacket3 0xbf, extendPacket3 0x6, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0xba, extendPacket3 0x7, extendPacket3 0x5500⟩], [
      ⟨0, 1, extendPacket3 0x54f9⟩,
      ⟨0, 2, extendPacket3 0x4408⟩,
      ⟨1, 2, extendPacket3 0x2121⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
