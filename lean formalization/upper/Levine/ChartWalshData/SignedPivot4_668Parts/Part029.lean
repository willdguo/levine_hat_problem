import Levine.ChartWalshData.SignedPivot4_668Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_668

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x26, 0xd9], 3, ![
    ⟨extendPacket3 0x6, extendPacket3 0x1e1e⟩,
    ⟨extendPacket3 0x11, extendPacket3 0x5551⟩,
    ⟨extendPacket3 0x22, extendPacket3 0x6636⟩], [
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x3, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x4, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x5, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0x6e88⟩,
      ⟨0, 2, extendPacket3 0x7faa⟩,
      ⟨1, 2, extendPacket3 0x140a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6, extendPacket3 0x1, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x2, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x35, extendPacket3 0x7, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x598d⟩,
      ⟨0, 2, extendPacket3 0x5899⟩,
      ⟨1, 2, extendPacket3 0x119d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_668
