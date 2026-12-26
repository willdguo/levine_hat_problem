import Levine.ChartWalshData.SignedPivot4_839Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x41, 0x18], 3, ![
    ⟨extendPacket2 0x2, extendPacket2 0x6666⟩,
    ⟨extendPacket2 0xc7, extendPacket2 0x2a4b⟩,
    ⟨extendPacket2 0xdd, extendPacket2 0x33a9⟩], [
    ⟨8, [
      ⟨extendPacket2 0x2, extendPacket2 0x1, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0xc7, extendPacket2 0x2, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xdd, extendPacket2 0x4, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x7, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x58d9⟩,
      ⟨0, 2, extendPacket2 0x5029⟩,
      ⟨1, 2, extendPacket2 0x7a05⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc5, extendPacket2 0x3, extendPacket2 0xc21⟩,
      ⟨extendPacket2 0xdf, extendPacket2 0x5, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x6, extendPacket2 0x1860⟩], [
      ⟨0, 1, extendPacket2 0x3ed9⟩,
      ⟨0, 2, extendPacket2 0x3629⟩,
      ⟨1, 2, extendPacket2 0x7a05⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_839
