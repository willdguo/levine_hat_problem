import Levine.ChartWalshData.SignedPivot4_257Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_257

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xc6], 7, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x4241⟩,
    ⟨extendPacket2 0x92, extendPacket2 0x7222⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6880⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x10⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x6c28⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x27, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x4c, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x52a0⟩,
      ⟨0, 2, extendPacket2 0x4b00⟩,
      ⟨0, 5, extendPacket2 0x522⟩,
      ⟨1, 2, extendPacket2 0x6ba0⟩,
      ⟨1, 3, extendPacket2 0x32a1⟩,
      ⟨1, 5, extendPacket2 0x1f81⟩,
      ⟨1, 6, extendPacket2 0x32a1⟩,
      ⟨2, 3, extendPacket2 0x2802⟩,
      ⟨2, 5, extendPacket2 0x20a0⟩,
      ⟨2, 6, extendPacket2 0x2802⟩,
      ⟨3, 5, extendPacket2 0x522⟩,
      ⟨5, 6, extendPacket2 0x621⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x36, extendPacket2 0x22, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x44, extendPacket2 0x1e00⟩], [
      ⟨1, 2, extendPacket2 0x3a29⟩,
      ⟨1, 5, extendPacket2 0x3480⟩,
      ⟨1, 6, extendPacket2 0x32a1⟩,
      ⟨2, 5, extendPacket2 0x2d20⟩,
      ⟨2, 6, extendPacket2 0x2802⟩,
      ⟨5, 6, extendPacket2 0x621⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_257
