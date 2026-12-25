import Levine.ChartWalshData.SignedPivot4_3984Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xf10097, 0xbe008b], 6, ![
    ⟨extendPacket1 0x620019, extendPacket1 0x61022ac1⟩,
    ⟨extendPacket1 0x3c0082, extendPacket1 0x7883e42⟩,
    ⟨extendPacket1 0xb90020, extendPacket1 0x72810064⟩,
    ⟨extendPacket1 0x900034, extendPacket1 0x58307808⟩,
    ⟨extendPacket1 0xc80040, extendPacket1 0x20a40700⟩,
    ⟨extendPacket1 0xa000d8, extendPacket1 0x584020b0⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe70019, extendPacket1 0x70001, extendPacket1 0x140a2a80⟩,
      ⟨extendPacket1 0x150014, extendPacket1 0xe000c, extendPacket1 0x24092828⟩,
      ⟨extendPacket1 0x13000d, extendPacket1 0x15000d, extendPacket1 0x300302a8⟩], [
      ⟨0, 1, extendPacket1 0x240f10dc⟩,
      ⟨0, 2, extendPacket1 0x105128f2⟩,
      ⟨0, 3, extendPacket1 0x31683b88⟩,
      ⟨0, 4, extendPacket1 0x20330000⟩,
      ⟨1, 2, extendPacket1 0x10510370⟩,
      ⟨1, 3, extendPacket1 0x58f0000⟩,
      ⟨1, 5, extendPacket1 0xa5⟩,
      ⟨2, 3, extendPacket1 0x8d0000⟩,
      ⟨2, 4, extendPacket1 0x10510000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3984
