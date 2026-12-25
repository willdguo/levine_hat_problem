import Levine.ChartWalshData.SignedPivot5_211Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_211

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [], 3, ![
    ⟨extendPacket3 0x1, extendPacket3 0x5555⟩,
    ⟨extendPacket3 0x2, extendPacket3 0x6666⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩], [
    ⟨16, [
      ⟨extendPacket3 0x3, extendPacket3 0x3, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x4, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x6, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x7a82⟩,
      ⟨0, 2, extendPacket3 0x4422⟩,
      ⟨1, 2, extendPacket3 0x7e2b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5, extendPacket3 0x5, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x7, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x5921⟩,
      ⟨0, 2, extendPacket3 0x4422⟩,
      ⟨1, 2, extendPacket3 0x5d88⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_211
