import Levine.ChartWalshData.SignedPivot4_1117Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_1117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xb2, 0xf8], 3, ![
    ⟨extendPacket2 0x1, extendPacket2 0x5555⟩,
    ⟨extendPacket2 0x2a, extendPacket2 0x19b6⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7aa0⟩], [
    ⟨8, [
      ⟨extendPacket2 0x1, extendPacket2 0x1, extendPacket2 0x4444⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x3, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x5, extendPacket2 0x8c4⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x116c⟩,
      ⟨1, 2, extendPacket2 0x5989⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1117
