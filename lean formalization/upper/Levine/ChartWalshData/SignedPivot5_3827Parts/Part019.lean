import Levine.ChartWalshData.SignedPivot5_3827Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x42, 0x98], 7, ![
    ⟨extendPacket1 0x1b1, extendPacket1 0x501⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x6b28⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x4304⟩,
    ⟨extendPacket1 0x190, extendPacket1 0x5010⟩,
    ⟨extendPacket1 0x162, extendPacket1 0x2022⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x6c80⟩,
    ⟨extendPacket1 0x120, extendPacket1 0x4340⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1b4, extendPacket1 0x6, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x7, extendPacket1 0x924⟩,
      ⟨extendPacket1 0x1d6, extendPacket1 0x12, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x1d3, extendPacket1 0x15, extendPacket1 0x6006⟩], [
      ⟨0, 1, extendPacket1 0x6a92⟩,
      ⟨0, 2, extendPacket1 0x780⟩,
      ⟨0, 4, extendPacket1 0x2a⟩,
      ⟨1, 2, extendPacket1 0x487e⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨2, 4, extendPacket1 0x167⟩,
      ⟨2, 5, extendPacket1 0xc09⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3827
