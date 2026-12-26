import Levine.ChartWalshData.SignedPivot4_688Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_688

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x1d], 3, ![
    ⟨extendPacket8 0x2, extendPacket8 0x6666⟩,
    ⟨extendPacket8 0x5, extendPacket8 0x2d2d⟩,
    ⟨extendPacket8 0x9, extendPacket8 0x2ad5⟩], [
    ⟨16, [
      ⟨extendPacket8 0x5, extendPacket8 0x2, extendPacket8 0x2424⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x4, extendPacket8 0x2244⟩,
      ⟨extendPacket8 0xc, extendPacket8 0x6, extendPacket8 0x660⟩], [
      ⟨0, 1, extendPacket8 0x3051⟩,
      ⟨0, 2, extendPacket8 0x2121⟩,
      ⟨1, 2, extendPacket8 0x1606⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x3, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x5, extendPacket8 0x4803⟩], [
      ⟨0, 1, extendPacket8 0x5a86⟩,
      ⟨0, 2, extendPacket8 0x4c0e⟩,
      ⟨1, 2, extendPacket8 0xe07⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2, extendPacket8 0x1, extendPacket8 0x6006⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x7, extendPacket8 0x6006⟩], [
      ⟨0, 1, extendPacket8 0x7a82⟩,
      ⟨0, 2, extendPacket8 0x6c0a⟩,
      ⟨1, 2, extendPacket8 0x1606⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_688
