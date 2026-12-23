import Levine.ChartWalshData.SignedPivot4_463Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x98], 7, ![
    ⟨extendPacket2 0xd1, extendPacket2 0x7001⟩,
    ⟨extendPacket2 0xf2, extendPacket2 0x4302⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7848⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x2404⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x150⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x160⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x5b80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x23, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x4, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x7, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x6134⟩,
      ⟨0, 2, extendPacket2 0x700f⟩,
      ⟨0, 4, extendPacket2 0x1ca⟩,
      ⟨1, 2, extendPacket2 0x507a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x41, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x1a, extendPacket2 0x4444⟩], [
      ⟨0, 1, extendPacket2 0x51b0⟩,
      ⟨0, 3, extendPacket2 0x404⟩,
      ⟨0, 4, extendPacket2 0x71c5⟩,
      ⟨1, 2, extendPacket2 0x10f1⟩,
      ⟨1, 3, extendPacket2 0x404⟩,
      ⟨3, 4, extendPacket2 0x200d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x25, extendPacket2 0x1d, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x29, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x51b0⟩,
      ⟨0, 2, extendPacket2 0x40f3⟩,
      ⟨0, 4, extendPacket2 0x4141⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨1, 2, extendPacket2 0x51b0⟩,
      ⟨1, 4, extendPacket2 0x4141⟩,
      ⟨1, 5, extendPacket2 0x4141⟩,
      ⟨2, 3, extendPacket2 0x404⟩,
      ⟨3, 4, extendPacket2 0x404⟩,
      ⟨3, 5, extendPacket2 0x404⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_463
