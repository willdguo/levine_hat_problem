import Levine.ChartWalshData.SignedPivot5_2620Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_2620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x21, 0x56, 0xc8], 6, ![
    ⟨extendPacket1 0x19a, extendPacket1 0x6ac2⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x7a84⟩,
    ⟨extendPacket1 0x79, extendPacket1 0x2f81⟩,
    ⟨extendPacket1 0x14c, extendPacket1 0x60c8⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x6e90⟩,
    ⟨extendPacket1 0x188, extendPacket1 0xca0⟩], [
    ⟨8, [
      ⟨extendPacket1 0x12, extendPacket1 0x21, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0x23, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x58, extendPacket1 0x2, extendPacket1 0x2a80⟩], [
      ⟨0, 1, extendPacket1 0x2242⟩,
      ⟨0, 2, extendPacket1 0x4c4⟩,
      ⟨0, 5, extendPacket1 0x2c19⟩,
      ⟨1, 3, extendPacket1 0x2e2⟩,
      ⟨1, 5, extendPacket1 0x2a8⟩,
      ⟨2, 3, extendPacket1 0x2e2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2620
