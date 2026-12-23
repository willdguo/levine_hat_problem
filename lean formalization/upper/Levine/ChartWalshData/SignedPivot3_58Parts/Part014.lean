import Levine.ChartWalshData.SignedPivot3_58Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_58

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 58 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x11, 0x44], 5, ![
    ⟨extendPacket0 0x2, extendPacket0 0x6666⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x50⟩,
    ⟨extendPacket0 0x44, extendPacket0 0x7f68⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x11, extendPacket0 0xc, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x19, extendPacket0 0xe, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x558⟩,
      ⟨0, 2, extendPacket0 0x788⟩,
      ⟨1, 2, extendPacket0 0x1f89⟩,
      ⟨1, 3, extendPacket0 0x19d2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_58
