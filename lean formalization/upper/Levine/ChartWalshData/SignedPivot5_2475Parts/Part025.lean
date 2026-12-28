import Levine.ChartWalshData.SignedPivot5_2475Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_2475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x96, 0xeb], 7, ![
    ⟨extendPacket2 0xb9, extendPacket2 0xc81⟩,
    ⟨extendPacket2 0x7a, extendPacket2 0x1882⟩,
    ⟨extendPacket2 0x98, extendPacket2 0x5984⟩,
    ⟨extendPacket2 0x148, extendPacket2 0x2e90⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x5020⟩,
    ⟨extendPacket2 0x1a4, extendPacket2 0xe08⟩,
    ⟨extendPacket2 0x160, extendPacket2 0x5140⟩], [
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0x5, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x1c3, extendPacket2 0x13, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x1e2, extendPacket2 0x16, extendPacket2 0x1122⟩], [
      ⟨0, 1, extendPacket2 0x48e⟩,
      ⟨0, 2, extendPacket2 0x5ca⟩,
      ⟨0, 4, extendPacket2 0x14e8⟩,
      ⟨1, 2, extendPacket2 0x1d3⟩,
      ⟨1, 4, extendPacket2 0x5095⟩,
      ⟨2, 4, extendPacket2 0x4120⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2475
