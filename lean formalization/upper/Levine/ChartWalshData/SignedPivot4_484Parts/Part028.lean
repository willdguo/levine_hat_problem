import Levine.ChartWalshData.SignedPivot4_484Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot4_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x33, 0x6c], 3, ![
    ⟨extendPacket3 0x3, extendPacket3 0x3333⟩,
    ⟨extendPacket3 0xc7, extendPacket3 0x4d1b⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x6006⟩], [
    ⟨16, [
      ⟨extendPacket3 0x25, extendPacket3 0x6, extendPacket3 0xc0c⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x7, extendPacket3 0xc0c⟩], [
      ⟨0, 1, extendPacket3 0x2cca⟩,
      ⟨0, 2, extendPacket3 0x56⟩,
      ⟨1, 2, extendPacket3 0x20f2⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3, extendPacket3 0x1, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0xc7, extendPacket3 0x2, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xc4, extendPacket3 0x3, extendPacket3 0x7800⟩], [
      ⟨0, 1, extendPacket3 0x1801⟩,
      ⟨0, 2, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x3003⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484
