import Levine.ChartWalshData.SignedPivot4_633Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_633

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x81, 0xb4], 3, ![
    ⟨extendPacket1 0x9b, extendPacket1 0x5eb7⟩,
    ⟨extendPacket1 0xe9, extendPacket1 0x39a5⟩,
    ⟨extendPacket1 0x2c, extendPacket1 0x7a8⟩], [
    ⟨8, [
      ⟨extendPacket1 0x9b, extendPacket1 0x1, extendPacket1 0x4092⟩,
      ⟨extendPacket1 0x5e, extendPacket1 0x7, extendPacket1 0x4092⟩], [
      ⟨0, 1, extendPacket1 0x425a⟩,
      ⟨0, 2, extendPacket1 0x6053⟩,
      ⟨1, 2, extendPacket1 0x283⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_633
