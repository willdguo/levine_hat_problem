import Levine.ChartWalshData.SignedPivot4_303Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0x39], 3, ![
    ⟨extendPacket9 0x2, extendPacket9 0x6666⟩,
    ⟨extendPacket9 0x9, extendPacket9 0x2ad5⟩,
    ⟨extendPacket9 0x11, extendPacket9 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket9 0x18, extendPacket9 0x6, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x1a, extendPacket9 0x7, extendPacket9 0x1980⟩], [
      ⟨0, 1, extendPacket9 0x1cc9⟩,
      ⟨0, 2, extendPacket9 0x13c1⟩,
      ⟨1, 2, extendPacket9 0x64a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x3, extendPacket9 0x4411⟩,
      ⟨extendPacket9 0x11, extendPacket9 0x4, extendPacket9 0x4411⟩], [
      ⟨0, 1, extendPacket9 0x4141⟩,
      ⟨0, 2, extendPacket9 0x66d4⟩,
      ⟨1, 2, extendPacket9 0x265f⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2, extendPacket9 0x1, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x5, extendPacket9 0x2222⟩], [
      ⟨0, 1, extendPacket9 0x1441⟩,
      ⟨0, 2, extendPacket9 0x20eb⟩,
      ⟨1, 2, extendPacket9 0x64a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303
