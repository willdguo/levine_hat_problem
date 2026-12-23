import Levine.ChartWalshData.SignedPivot3_1013Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x460051, 0x190014], 5, ![
    ⟨extendPacket1 0x620022, extendPacket1 0x69026306⟩,
    ⟨extendPacket1 0x110008, extendPacket1 0x55417f80⟩,
    ⟨extendPacket1 0x180041, extendPacket1 0x7f945f51⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x5600560⟩,
    ⟨extendPacket1 0x7c0074, extendPacket1 0x8887708⟩], [
    ⟨16, [
      ⟨extendPacket1 0x180008, extendPacket1 0x40002, extendPacket1 0x61806600⟩,
      ⟨extendPacket1 0x1e0002, extendPacket1 0x110009, extendPacket1 0x61806600⟩], [
      ⟨0, 1, extendPacket1 0x6321⟩,
      ⟨0, 2, extendPacket1 0x692804c8⟩,
      ⟨0, 3, extendPacket1 0x6340⟩,
      ⟨0, 4, extendPacket1 0x69a40000⟩,
      ⟨1, 3, extendPacket1 0x502⟩,
      ⟨2, 4, extendPacket1 0x8820000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1013
