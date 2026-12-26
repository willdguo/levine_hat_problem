import Levine.ChartWalshData.SignedPivot4_1117Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x82, 0xf8], 3, ![
    ⟨extendPacket1 0x1, extendPacket1 0x5555⟩,
    ⟨extendPacket1 0x8b, extendPacket1 0x45a3⟩,
    ⟨extendPacket1 0x29, extendPacket1 0x2a85⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1, extendPacket1 0x1, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x8b, extendPacket1 0x2, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x8a, extendPacket1 0x3, extendPacket1 0x10c2⟩], [
      ⟨0, 1, extendPacket1 0x1646⟩,
      ⟨0, 2, extendPacket1 0x1a9⟩,
      ⟨1, 2, extendPacket1 0x11d⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x29, extendPacket1 0x4, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x5, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0xa2, extendPacket1 0x6, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xa3, extendPacket1 0x7, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x5002⟩,
      ⟨0, 2, extendPacket1 0x923⟩,
      ⟨1, 2, extendPacket1 0x11d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1117
