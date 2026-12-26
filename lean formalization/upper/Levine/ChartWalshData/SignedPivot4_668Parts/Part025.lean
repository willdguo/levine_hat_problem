import Levine.ChartWalshData.SignedPivot4_668Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_668

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0xf8], 3, ![
    ⟨extendPacket2 0xf7, extendPacket2 0x622f⟩,
    ⟨extendPacket2 0xbe, extendPacket2 0x49da⟩,
    ⟨extendPacket2 0xd8, extendPacket2 0x56b4⟩], [
    ⟨8, [
      ⟨extendPacket2 0x49, extendPacket2 0x3, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x5, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x66, extendPacket2 0x6, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x6883⟩,
      ⟨0, 2, extendPacket2 0x71c5⟩,
      ⟨1, 2, extendPacket2 0x7800⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_668
