import Levine.ChartWalshData.SignedPivot4_658Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_658

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x44, 0x79], 3, ![
    ⟨extendPacket1 0x2, extendPacket1 0x6666⟩,
    ⟨extendPacket1 0x9, extendPacket1 0x2ad5⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x5, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x6, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x6358⟩,
      ⟨0, 2, extendPacket1 0xc5⟩,
      ⟨1, 2, extendPacket1 0x446⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_658
