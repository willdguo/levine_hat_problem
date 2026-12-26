import Levine.ChartWalshData.SignedPivot5_2063Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_2063

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2063 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x141, 0x1f6], 3, ![
    ⟨extendPacket0 0x6, extendPacket0 0x1e1e⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x12, extendPacket0 0x6662⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe, extendPacket0 0x3, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x5, extendPacket0 0x7878⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x6, extendPacket0 0x1860⟩], [
      ⟨0, 1, extendPacket0 0x3a5b⟩,
      ⟨0, 2, extendPacket0 0x2b79⟩,
      ⟨1, 2, extendPacket0 0x6a67⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2063
