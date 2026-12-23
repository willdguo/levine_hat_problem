import Levine.ChartWalshData.SignedPivot5_1135Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1135

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1135 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x193], 8, ![
    ⟨extendPacket0 0x1d1, extendPacket0 0x4801⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7848⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x6280⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x50⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x1c44⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x1d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x2, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x59, extendPacket0 0x5, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x72, extendPacket0 0x8, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0xd, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x29fb⟩,
      ⟨0, 2, extendPacket0 0x4b04⟩,
      ⟨0, 3, extendPacket0 0x4c80⟩,
      ⟨1, 2, extendPacket0 0x607d⟩,
      ⟨1, 3, extendPacket0 0x29fb⟩,
      ⟨2, 3, extendPacket0 0x784⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1135
