import Levine.ChartWalshData.SignedPivot5_641Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_641

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x1eb], 3, ![
    ⟨extendPacket3 0x3, extendPacket3 0x3333⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩,
    ⟨extendPacket3 0x9, extendPacket3 0x2ad5⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x2, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x5, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x6, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x7, extendPacket3 0x2112⟩], [
      ⟨0, 1, extendPacket3 0x1bb2⟩,
      ⟨0, 2, extendPacket3 0x6c20⟩,
      ⟨1, 2, extendPacket3 0x4338⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3, extendPacket3 0x1, extendPacket3 0x2112⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x3, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x4, extendPacket3 0x2211⟩], [
      ⟨0, 1, extendPacket3 0xf92⟩,
      ⟨0, 2, extendPacket3 0x2e29⟩,
      ⟨1, 2, extendPacket3 0x131⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_641
