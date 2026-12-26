import Levine.ChartWalshData.SignedPivot4_439Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x16], 6, ![
    ⟨extendPacket2 0x72, extendPacket2 0x6702⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0xb4, extendPacket2 0x7e0c⟩,
    ⟨extendPacket2 0xf5, extendPacket2 0x2a09⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x160⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x710⟩], [
    ⟨16, [
      ⟨extendPacket2 0x41, extendPacket2 0xc, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0xf, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x13, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x1c, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x5f34⟩,
      ⟨0, 2, extendPacket2 0xba0⟩,
      ⟨0, 4, extendPacket2 0x601⟩,
      ⟨1, 2, extendPacket2 0x1a9b⟩,
      ⟨1, 3, extendPacket2 0x19be⟩,
      ⟨1, 4, extendPacket2 0x1a96⟩,
      ⟨2, 4, extendPacket2 0xd⟩,
      ⟨3, 4, extendPacket2 0xd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x33, extendPacket2 0xd, extendPacket2 0x3300⟩], [
      ⟨0, 1, extendPacket2 0x3934⟩,
      ⟨0, 2, extendPacket2 0x29b0⟩,
      ⟨0, 3, extendPacket2 0x2210⟩,
      ⟨1, 2, extendPacket2 0x1213⟩,
      ⟨1, 3, extendPacket2 0x1136⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_439
