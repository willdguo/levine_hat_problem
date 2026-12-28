import Levine.ChartWalshData.SignedPivot4_1888Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_1888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0x63], 3, ![
    ⟨extendPacket9 0x3, extendPacket9 0x3333⟩,
    ⟨extendPacket9 0x4, extendPacket9 0x7878⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket9 0x3, extendPacket9 0x1, extendPacket9 0x330⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x3, extendPacket9 0x348⟩,
      ⟨extendPacket9 0xc, extendPacket9 0x6, extendPacket9 0x78⟩], [
      ⟨0, 1, extendPacket9 0x1af8⟩,
      ⟨0, 2, extendPacket9 0x1828⟩,
      ⟨1, 2, extendPacket9 0x115a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x5, extendPacket9 0x483⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x7, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x6283⟩,
      ⟨0, 2, extendPacket9 0x6060⟩,
      ⟨1, 2, extendPacket9 0x26a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x4, extendPacket9 0x2, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x7800⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0x1828⟩,
      ⟨1, 2, extendPacket9 0x6921⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1888
