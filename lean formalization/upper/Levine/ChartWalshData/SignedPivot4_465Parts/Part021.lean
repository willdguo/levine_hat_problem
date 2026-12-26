import Levine.ChartWalshData.SignedPivot4_465Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x81, 0xd4], 3, ![
    ⟨extendPacket1 0x2, extendPacket1 0x6666⟩,
    ⟨extendPacket1 0x46, extendPacket1 0x1f4e⟩,
    ⟨extendPacket1 0xfd, extendPacket1 0x7789⟩], [
    ⟨8, [
      ⟨extendPacket1 0x2, extendPacket1 0x1, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xff, extendPacket1 0x5, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x3280⟩,
      ⟨0, 2, extendPacket1 0x1272⟩,
      ⟨1, 2, extendPacket1 0x2234⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_465
