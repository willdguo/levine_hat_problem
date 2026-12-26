import Levine.ChartWalshData.SignedPivot5_989Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_989

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0xd2], 3, ![
    ⟨extendPacket3 0x1, extendPacket3 0x5555⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x2, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x7f80⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x7, extendPacket3 0x5280⟩], [
      ⟨0, 1, extendPacket3 0x3480⟩,
      ⟨0, 2, extendPacket3 0x37e2⟩,
      ⟨1, 2, extendPacket3 0x3ec4⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5, extendPacket3 0x3, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x6, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x3480⟩,
      ⟨0, 2, extendPacket3 0x37e2⟩,
      ⟨1, 2, extendPacket3 0x3ec4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_989
