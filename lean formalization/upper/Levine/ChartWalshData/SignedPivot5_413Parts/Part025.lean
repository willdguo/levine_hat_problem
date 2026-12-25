import Levine.ChartWalshData.SignedPivot5_413Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x1a2], 8, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x5001⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x7d48⟩,
    ⟨extendPacket2 0x188, extendPacket2 0x5980⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x112, extendPacket2 0x4542⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x60⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x550⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket2 0x188, extendPacket2 0x4, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x1dd, extendPacket2 0x7, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x45, extendPacket2 0xb, extendPacket2 0x2d00⟩], [
      ⟨0, 1, extendPacket2 0x58f0⟩,
      ⟨0, 2, extendPacket2 0x19a⟩,
      ⟨0, 4, extendPacket2 0x5078⟩,
      ⟨1, 2, extendPacket2 0x2ce0⟩,
      ⟨1, 3, extendPacket2 0x2d00⟩,
      ⟨1, 4, extendPacket2 0x5910⟩,
      ⟨2, 4, extendPacket2 0x968⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_413
