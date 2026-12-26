import Levine.ChartWalshData.SignedPivot4_1121Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x73007300f100f7, 0x3c003c00be00b8], 3, ![
    ⟨extendPacket1 0x3000300470003, extendPacket1 0x333333334e6b3333⟩,
    ⟨extendPacket1 0x6b006b00ed0041, extendPacket1 0x49c349c35dcd5075⟩,
    ⟨extendPacket1 0xf000f008f0089, extendPacket1 0x34cb34cb3edb20c5⟩], [
    ⟨8, [
      ⟨extendPacket1 0xf000f00ed0041, extendPacket1 0x4000400020002, extendPacket1 0x3480348055005005⟩,
      ⟨extendPacket1 0xc000c00c80042, extendPacket1 0x5000500050003, extendPacket1 0x4b004b030306006⟩,
      ⟨extendPacket1 0x64006400620089, extendPacket1 0x6000600060004, extendPacket1 0x78007800411420c1⟩,
      ⟨extendPacket1 0x6700670025008a, extendPacket1 0x7000700070005, extendPacket1 0x48304830242410c2⟩], [
      ⟨0, 1, extendPacket1 0x68be68be38ec5846⟩,
      ⟨0, 2, extendPacket1 0x50205020dd830a2⟩,
      ⟨1, 2, extendPacket1 0x112211227958202b⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x3000300470003, extendPacket1 0x1000100010001, extendPacket1 0x330033004b0303⟩,
      ⟨extendPacket1 0x6b006b008f00cb, extendPacket1 0x2000200040007, extendPacket1 0x48034803004b0303⟩,
      ⟨extendPacket1 0x68006800470003, extendPacket1 0x3000300010001, extendPacket1 0x4830483000000000⟩], [
      ⟨0, 1, extendPacket1 0x687a687a2a8023ce⟩,
      ⟨0, 2, extendPacket1 0x4145414549cf436e⟩,
      ⟨1, 2, extendPacket1 0x212121214a20202b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
