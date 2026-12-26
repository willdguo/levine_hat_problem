import Levine.ChartWalshData.SignedPivot4_1011Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_1011

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x44, 0x38], 6, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x7702⟩,
    ⟨extendPacket1 0x18, extendPacket1 0x7f84⟩,
    ⟨extendPacket1 0x28, extendPacket1 0x7fd0⟩,
    ⟨extendPacket1 0xc4, extendPacket1 0x6c48⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x6ee0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x29, extendPacket1 0x5, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x8, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x13, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0xb0, extendPacket1 0x24, extendPacket1 0x1144⟩], [
      ⟨0, 1, extendPacket1 0x321⟩,
      ⟨0, 2, extendPacket1 0x1f35⟩,
      ⟨0, 3, extendPacket1 0x14e4⟩,
      ⟨0, 4, extendPacket1 0x117⟩,
      ⟨0, 5, extendPacket1 0x1100⟩,
      ⟨1, 2, extendPacket1 0xba9⟩,
      ⟨1, 3, extendPacket1 0xcc⟩,
      ⟨1, 4, extendPacket1 0x321⟩,
      ⟨2, 3, extendPacket1 0x92b⟩,
      ⟨2, 4, extendPacket1 0xc03⟩,
      ⟨2, 5, extendPacket1 0xcc⟩,
      ⟨3, 4, extendPacket1 0x447⟩,
      ⟨3, 5, extendPacket1 0xcc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0x4, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x9, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x1, extendPacket1 0xd, extendPacket1 0x1111⟩], [
      ⟨0, 2, extendPacket1 0xc03⟩,
      ⟨0, 3, extendPacket1 0x11cc⟩,
      ⟨0, 4, extendPacket1 0x550⟩,
      ⟨2, 3, extendPacket1 0x8f0⟩,
      ⟨2, 4, extendPacket1 0x550⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1011
