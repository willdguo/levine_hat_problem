import Levine.ChartWalshData.SignedPivot4_532Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xf4, 0xda], 6, ![
    ⟨extendPacket3 0x51, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0xf2, extendPacket3 0x7242⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x1144⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7848⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x7ae0⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x1410⟩], [
    ⟨16, [
      ⟨extendPacket3 0x33, extendPacket3 0x7, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x17, extendPacket3 0xf, extendPacket3 0x303⟩], [
      ⟨0, 2, extendPacket3 0x507a⟩,
      ⟨0, 3, extendPacket3 0x1051⟩,
      ⟨1, 2, extendPacket3 0x7050⟩,
      ⟨1, 3, extendPacket3 0x1273⟩,
      ⟨2, 3, extendPacket3 0x2140⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_532
