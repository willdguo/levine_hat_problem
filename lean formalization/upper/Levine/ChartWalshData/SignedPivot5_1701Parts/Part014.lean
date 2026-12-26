import Levine.ChartWalshData.SignedPivot5_1701Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_1701

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1701 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1c], 3, ![
    ⟨extendPacket0 0x1, extendPacket0 0x5555⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x50⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x110⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1, extendPacket0 0x1, extendPacket0 0x550⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x3, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x5, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x61, extendPacket0 0x7, extendPacket0 0x4411⟩], [
      ⟨0, 1, extendPacket0 0x4004⟩,
      ⟨0, 2, extendPacket0 0x8f⟩,
      ⟨1, 2, extendPacket0 0x176⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1701
