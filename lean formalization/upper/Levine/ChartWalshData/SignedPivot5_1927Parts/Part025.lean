import Levine.ChartWalshData.SignedPivot5_1927Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_1927

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x139], 8, ![
    ⟨extendPacket2 0x1fa, extendPacket2 0x4882⟩,
    ⟨extendPacket2 0x1a4, extendPacket2 0x2808⟩,
    ⟨extendPacket2 0x39, extendPacket2 0x2a81⟩,
    ⟨extendPacket2 0x98, extendPacket2 0x6b84⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x110⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x6ac0⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1400⟩,
    ⟨extendPacket2 0x108, extendPacket2 0x3ba0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x5e, extendPacket2 0x3, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x39, extendPacket2 0x4, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x7, extendPacket2 0xa0a⟩], [
      ⟨0, 1, extendPacket2 0x28e5⟩,
      ⟨0, 2, extendPacket2 0x282⟩,
      ⟨1, 2, extendPacket2 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0x13, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x17, extendPacket2 0x410a⟩], [
      ⟨0, 1, extendPacket2 0x28e5⟩,
      ⟨0, 2, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x888⟩,
      ⟨2, 3, extendPacket2 0x4172⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1927
