import Levine.ChartWalshData.SignedPivot5_1649Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1649

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1649 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x133], 3, ![
    ⟨extendPacket0 0x3, extendPacket0 0x3333⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x5, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x7, extendPacket0 0x10c2⟩], [
      ⟨0, 1, extendPacket0 0x282⟩,
      ⟨0, 2, extendPacket0 0x7088⟩,
      ⟨1, 2, extendPacket0 0x484c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1649
