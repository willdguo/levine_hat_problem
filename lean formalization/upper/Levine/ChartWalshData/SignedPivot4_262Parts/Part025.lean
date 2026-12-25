import Levine.ChartWalshData.SignedPivot4_262Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_262

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x45], 3, ![
    ⟨extendPacket2 0x2, extendPacket2 0x6666⟩,
    ⟨extendPacket2 0x5, extendPacket2 0x2d2d⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x1, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x2, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x7f80⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x7, extendPacket2 0x3480⟩], [
      ⟨0, 1, extendPacket2 0x3a00⟩,
      ⟨0, 2, extendPacket2 0x7aa1⟩,
      ⟨1, 2, extendPacket2 0x3ba2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x3, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x5, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x6, extendPacket2 0x5280⟩], [
      ⟨0, 1, extendPacket2 0x3a00⟩,
      ⟨0, 2, extendPacket2 0x7aa1⟩,
      ⟨1, 2, extendPacket2 0x3ba2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_262
