import Levine.ChartWalshData.SignedPivot5_2474Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_2474

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x1fd], 8, ![
    ⟨extendPacket3 0x1b2, extendPacket3 0x1a02⟩,
    ⟨extendPacket3 0x1f1, extendPacket3 0x2801⟩,
    ⟨extendPacket3 0x84, extendPacket3 0x5c48⟩,
    ⟨extendPacket3 0x110, extendPacket3 0x5804⟩,
    ⟨extendPacket3 0x120, extendPacket3 0x5850⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x2460⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x2500⟩,
    ⟨extendPacket3 0x1c8, extendPacket3 0x280⟩], [
    ⟨16, [
      ⟨extendPacket3 0x43, extendPacket3 0x3, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x26, extendPacket3 0xd, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x1c1, extendPacket3 0x1a, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x81f⟩,
      ⟨0, 2, extendPacket3 0x1066⟩,
      ⟨0, 3, extendPacket3 0x101e⟩,
      ⟨0, 5, extendPacket3 0x2159⟩,
      ⟨1, 3, extendPacket3 0x313f⟩,
      ⟨1, 4, extendPacket3 0x2121⟩,
      ⟨2, 3, extendPacket3 0x867⟩,
      ⟨3, 4, extendPacket3 0x867⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2474
