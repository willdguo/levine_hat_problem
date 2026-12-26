import Levine.ChartWalshData.SignedPivot5_787Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_787

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0x1ed01ed00380000], 3, ![
    ⟨extendPacket3 0x2000200010001, extendPacket3 0x6666666655555555⟩,
    ⟨extendPacket3 0x5000500020002, extendPacket3 0x2d2d2d2d66666666⟩,
    ⟨extendPacket3 0x9000900040004, extendPacket3 0x2ad52ad578787878⟩], [
    ⟨16, [
      ⟨extendPacket3 0x7000700040004, extendPacket3 0x3000300040004, extendPacket3 0x4b004b0060606060⟩,
      ⟨extendPacket3 0xb000b00050005, extendPacket3 0x5000500050005, extendPacket3 0x4c804c8021212121⟩,
      ⟨extendPacket3 0xc000c00070007, extendPacket3 0x6000600070007, extendPacket3 0x618061841414141⟩,
      ⟨extendPacket3 0xe000e00040004, extendPacket3 0x7000700040004, extendPacket3 0x198019800000000⟩], [
      ⟨0, 1, extendPacket3 0x56d856d831c931c9⟩,
      ⟨0, 2, extendPacket3 0x4318431844224422⟩,
      ⟨1, 2, extendPacket3 0x5bc25bc254815481⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2000200020002, extendPacket3 0x1000100020002, extendPacket3 0x660066006062222⟩,
      ⟨extendPacket3 0x5000500030003, extendPacket3 0x2000200030003, extendPacket3 0xc210c2112122222⟩,
      ⟨extendPacket3 0x9000900060002, extendPacket3 0x4000400060002, extendPacket3 0xa410a4114140000⟩], [
      ⟨0, 1, extendPacket3 0x3ea03ea07a827a82⟩,
      ⟨0, 2, extendPacket3 0x2b602b6070164422⟩,
      ⟨1, 2, extendPacket3 0x6a216a2154815481⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_787
