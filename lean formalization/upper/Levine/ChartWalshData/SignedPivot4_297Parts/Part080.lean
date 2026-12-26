import Levine.ChartWalshData.SignedPivot4_297Parts.Part079

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x41], 7, ![
    ⟨extendPacket10 0x92, extendPacket10 0x7e02⟩,
    ⟨extendPacket10 0xa4, extendPacket10 0x6008⟩,
    ⟨extendPacket10 0x8, extendPacket10 0x7f80⟩,
    ⟨extendPacket10 0x10, extendPacket10 0x4⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x10⟩,
    ⟨extendPacket10 0x71, extendPacket10 0x5001⟩,
    ⟨extendPacket10 0x80, extendPacket10 0x1860⟩], [
    ⟨8, [
      ⟨extendPacket10 0x8, extendPacket10 0x4, extendPacket10 0x4b00⟩,
      ⟨extendPacket10 0xdd, extendPacket10 0x26, extendPacket10 0x4b00⟩], [
      ⟨0, 1, extendPacket10 0x1801⟩,
      ⟨0, 5, extendPacket10 0x2828⟩,
      ⟨1, 2, extendPacket10 0x302⟩,
      ⟨1, 5, extendPacket10 0x70a2⟩,
      ⟨2, 5, extendPacket10 0x302⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
