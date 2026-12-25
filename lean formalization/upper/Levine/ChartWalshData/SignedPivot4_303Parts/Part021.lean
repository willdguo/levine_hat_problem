import Levine.ChartWalshData.SignedPivot4_303Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xb7008600120091, 0x39003900a90072], 3, ![
    ⟨extendPacket1 0x6000600040004, extendPacket1 0x1e1e1e1e78787878⟩,
    ⟨extendPacket1 0xc4006800400042, extendPacket1 0x6e787af005606306⟩,
    ⟨extendPacket1 0xe500ec00810081, extendPacket1 0x3b3d11e846354635⟩], [
    ⟨8, [
      ⟨extendPacket1 0xc200ec00040004, extendPacket1 0x3000400010001, extendPacket1 0x606001e028284848⟩,
      ⟨extendPacket1 0xe300ea00c500c7, extendPacket1 0x5000500070007, extendPacket1 0x212101e028284848⟩,
      ⟨extendPacket1 0x2700ec00040004, extendPacket1 0x7000400010001, extendPacket1 0x4141000000000000⟩], [
      ⟨0, 1, extendPacket1 0x308911492a1808d9⟩,
      ⟨0, 2, extendPacket1 0x24c813a029c829c8⟩,
      ⟨1, 2, extendPacket1 0x75eb120b10706050⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303
