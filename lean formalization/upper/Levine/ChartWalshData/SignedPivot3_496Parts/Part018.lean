import Levine.ChartWalshData.SignedPivot3_496Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot3_496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x45, 0x28], 5, ![
    ⟨extendPacket1 0x3a, extendPacket1 0x18b2⟩,
    ⟨extendPacket1 0x41, extendPacket1 0x6331⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x14⟩,
    ⟨extendPacket1 0x28, extendPacket1 0x7ec0⟩,
    ⟨extendPacket1 0x54, extendPacket1 0x4e08⟩], [
    ⟨16, [
      ⟨extendPacket1 0x41, extendPacket1 0x2, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x5, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x8, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x12, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x13, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x3a23⟩,
      ⟨0, 2, extendPacket1 0x8ab⟩,
      ⟨0, 3, extendPacket1 0x1080⟩,
      ⟨0, 4, extendPacket1 0x1a56⟩,
      ⟨1, 3, extendPacket1 0x2208⟩,
      ⟨1, 4, extendPacket1 0x717⟩,
      ⟨3, 4, extendPacket1 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_496
