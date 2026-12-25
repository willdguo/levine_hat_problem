import Levine.ChartWalshData.SignedPivot4_260Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_260

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0x59], 3, ![
    ⟨extendPacket2 0x4, extendPacket2 0x7878⟩,
    ⟨extendPacket2 0x43, extendPacket2 0x3073⟩,
    ⟨extendPacket2 0x82, extendPacket2 0x7e06⟩], [
    ⟨8, [
      ⟨extendPacket2 0x4, extendPacket2 0x1, extendPacket2 0x3030⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x2, extendPacket2 0x3030⟩], [
      ⟨0, 1, extendPacket2 0x61b6⟩,
      ⟨0, 2, extendPacket2 0x10a3⟩,
      ⟨1, 2, extendPacket2 0x5028⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_260
