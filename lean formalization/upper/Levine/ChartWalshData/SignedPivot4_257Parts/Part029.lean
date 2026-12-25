import Levine.ChartWalshData.SignedPivot4_257Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_257

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x4d], 3, ![
    ⟨extendPacket3 0x2, extendPacket3 0x6666⟩,
    ⟨extendPacket3 0x5, extendPacket3 0x2d2d⟩,
    ⟨extendPacket3 0x9, extendPacket3 0x2ad5⟩], [
    ⟨16, [
      ⟨extendPacket3 0xb, extendPacket3 0x5, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x6, extendPacket3 0x528⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x7, extendPacket3 0x410a⟩], [
      ⟨0, 1, extendPacket3 0x7faa⟩,
      ⟨0, 2, extendPacket3 0x2828⟩,
      ⟨1, 2, extendPacket3 0x6220⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x3, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x4, extendPacket3 0xa41⟩], [
      ⟨0, 1, extendPacket3 0x30c1⟩,
      ⟨0, 2, extendPacket3 0x3a68⟩,
      ⟨1, 2, extendPacket3 0x2a23⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_257
