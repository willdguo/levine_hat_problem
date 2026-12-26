import Levine.ChartWalshData.SignedPivot5_1927Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1927

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1927 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x77007700c401d1, 0x13900e8], 3, ![
    ⟨extendPacket0 0x3000300020002, extendPacket0 0x3333333366666666⟩,
    ⟨extendPacket0 0x50005018c008d, extendPacket0 0x2d2d2d2d57d846ad⟩,
    ⟨extendPacket0 0x8000801c801f8, extendPacket0 0x7f807f802eb02ee4⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6000600020002, extendPacket0 0x3000300010001, extendPacket0 0x1e001e0024244224⟩,
      ⟨extendPacket0 0xb000b0044008d, extendPacket0 0x5000500060002, extendPacket0 0x4cb34cb328284224⟩,
      ⟨extendPacket0 0xd000d00460002, extendPacket0 0x6000600070001, extendPacket0 0x52ad52ad0c0c0000⟩,
      ⟨extendPacket0 0xe000e00020002, extendPacket0 0x7000700010001, extendPacket0 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket0 0x34bf34bf261c43f0⟩,
      ⟨0, 2, extendPacket0 0x768976896e354195⟩,
      ⟨1, 2, extendPacket0 0x7c837c8342234046⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1927
