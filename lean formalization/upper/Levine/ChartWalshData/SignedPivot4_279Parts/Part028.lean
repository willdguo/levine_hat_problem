import Levine.ChartWalshData.SignedPivot4_279Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x12, 0x24], 6, ![
    ⟨extendPacket3 0x41, extendPacket3 0x5615⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x3880⟩,
    ⟨extendPacket3 0x92, extendPacket3 0x2222⟩,
    ⟨extendPacket3 0xa4, extendPacket3 0x3c28⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x4440⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x7, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0xb, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x36, extendPacket3 0xc, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x2802⟩,
      ⟨0, 2, extendPacket3 0x332a⟩,
      ⟨0, 3, extendPacket3 0x2a⟩,
      ⟨1, 2, extendPacket3 0x138a⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨2, 3, extendPacket3 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
