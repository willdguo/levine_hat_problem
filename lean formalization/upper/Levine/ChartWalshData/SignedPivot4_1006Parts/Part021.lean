import Levine.ChartWalshData.SignedPivot4_1006Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x82005400f30071, 0xfc0038001d00ee], 6, ![
    ⟨extendPacket1 0x310071007100ba, extendPacket1 0x5501500150011082⟩,
    ⟨extendPacket1 0x2400f200cc0084, extendPacket1 0x78286a020bc87148⟩,
    ⟨extendPacket1 0x50005800ba0071, extendPacket1 0x5047a8410825001⟩,
    ⟨extendPacket1 0x60002800580058, extendPacket1 0x5507fd07a847a84⟩,
    ⟨extendPacket1 0x4800c400600060, extendPacket1 0x7a80744805500550⟩,
    ⟨extendPacket1 0xf200a800a000e8, extendPacket1 0x6a0276e0096073e0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x3100290007004f, extendPacket1 0x1000500070007, extendPacket1 0x550002850303004b⟩,
      ⟨extendPacket1 0x15002800290017, extendPacket1 0x300080009000f, extendPacket1 0x90907800285004b⟩,
      ⟨extendPacket1 0x610070002e004f, extendPacket1 0x5000c000e0007, extendPacket1 0x5005055001860000⟩,
      ⟨extendPacket1 0x6000010007004f, extendPacket1 0x8000d00070007, extendPacket1 0x550005500000000⟩,
      ⟨extendPacket1 0x4400290007004f, extendPacket1 0xa000500070007, extendPacket1 0x1818000000000000⟩,
      ⟨extendPacket1 0x100290007004f, extendPacket1 0xd000500070007, extendPacket1 0x55000000000000⟩,
      ⟨extendPacket1 0x1400290007004f, extendPacket1 0xe000500070007, extendPacket1 0x1818000000000000⟩,
      ⟨extendPacket1 0x2500290007004f, extendPacket1 0xf000500070007, extendPacket1 0x909000000000000⟩], [
      ⟨0, 1, extendPacket1 0x523411b16001⟩,
      ⟨0, 2, extendPacket1 0x408b5002100750a4⟩,
      ⟨0, 3, extendPacket1 0x55040f310073003⟩,
      ⟨0, 4, extendPacket1 0x500200000000⟩,
      ⟨1, 2, extendPacket1 0x528012850000⟩,
      ⟨1, 3, extendPacket1 0x88a42c503340078⟩,
      ⟨1, 4, extendPacket1 0x427100000000⟩,
      ⟨2, 3, extendPacket1 0x14505e410071089⟩,
      ⟨2, 4, extendPacket1 0x127300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1006
