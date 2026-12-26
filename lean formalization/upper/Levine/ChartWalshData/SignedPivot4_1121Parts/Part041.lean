import Levine.ChartWalshData.SignedPivot4_1121Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x31, 0x1e], 3, ![
    ⟨extendPacket6 0x6, extendPacket6 0x1e1e⟩,
    ⟨extendPacket6 0x13, extendPacket6 0x3337⟩,
    ⟨extendPacket6 0x21, extendPacket6 0x5505⟩], [
    ⟨8, [
      ⟨extendPacket6 0x15, extendPacket6 0x3, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x4, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x34, extendPacket6 0x7, extendPacket6 0x5028⟩], [
      ⟨0, 1, extendPacket6 0x5500⟩,
      ⟨0, 2, extendPacket6 0x6468⟩,
      ⟨1, 2, extendPacket6 0x4120⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
