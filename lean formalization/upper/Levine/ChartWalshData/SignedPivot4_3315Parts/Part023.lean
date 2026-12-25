import Levine.ChartWalshData.SignedPivot4_3315Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_3315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket2 0x62, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7e08⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x604⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x60⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x610⟩,
    ⟨extendPacket2 0xd1, extendPacket2 0x1241⟩], [
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x3, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x19, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x1a, extendPacket2 0x2828⟩], [
      ⟨0, 1, extendPacket2 0x2a9f⟩,
      ⟨0, 3, extendPacket2 0x208a⟩,
      ⟨0, 4, extendPacket2 0x20eb⟩,
      ⟨0, 6, extendPacket2 0x2fc⟩,
      ⟨1, 3, extendPacket2 0x388b⟩,
      ⟨1, 4, extendPacket2 0x2afe⟩,
      ⟨1, 6, extendPacket2 0x660⟩,
      ⟨3, 6, extendPacket2 0x1688⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3315
