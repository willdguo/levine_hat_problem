import Levine.ChartWalshData.SignedPivot5_665Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x1bb], 3, ![
    ⟨extendPacket3 0x3, extendPacket3 0x3333⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩,
    ⟨extendPacket3 0x9, extendPacket3 0x2ad5⟩], [
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x3, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x5, extendPacket3 0x8c4⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x6, extendPacket3 0x408c⟩], [
      ⟨0, 1, extendPacket3 0x4a1c⟩,
      ⟨0, 2, extendPacket3 0xcbc⟩,
      ⟨1, 2, extendPacket3 0x4bfc⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x2, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x4, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x7, extendPacket3 0x6018⟩], [
      ⟨0, 1, extendPacket3 0x4a1c⟩,
      ⟨0, 2, extendPacket3 0x2828⟩,
      ⟨1, 2, extendPacket3 0x6f68⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_665
