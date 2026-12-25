import Levine.ChartWalshData.SignedPivot5_2620Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_2620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x1320052, 0x13c005c], 7, ![
    ⟨extendPacket2 0x710071, extendPacket2 0x50015001⟩,
    ⟨extendPacket2 0x1ac01ac, extendPacket2 0x74887488⟩,
    ⟨extendPacket2 0x17a013a, extendPacket2 0x7e827b82⟩,
    ⟨extendPacket2 0xf00080, extendPacket2 0x14441110⟩,
    ⟨extendPacket2 0x400050, extendPacket2 0x5000504⟩,
    ⟨extendPacket2 0xc000a0, extendPacket2 0x14101140⟩,
    ⟨extendPacket2 0x1200180, extendPacket2 0x62607320⟩], [
    ⟨16, [
      ⟨extendPacket2 0x17a013a, extendPacket2 0x40004, extendPacket2 0x4c804b00⟩,
      ⟨extendPacket2 0x310016, extendPacket2 0x11000e, extendPacket2 0x55001e00⟩,
      ⟨extendPacket2 0x13a0021, extendPacket2 0x140011, extendPacket2 0x19805500⟩], [
      ⟨0, 1, extendPacket2 0x486⟩,
      ⟨0, 2, extendPacket2 0x503451ac⟩,
      ⟨0, 4, extendPacket2 0x552a5050⟩,
      ⟨1, 2, extendPacket2 0xa20⟩,
      ⟨1, 3, extendPacket2 0x1501⟩,
      ⟨1, 4, extendPacket2 0x109505f0⟩,
      ⟨2, 3, extendPacket2 0xa20⟩,
      ⟨2, 4, extendPacket2 0xd1c05f0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2620
