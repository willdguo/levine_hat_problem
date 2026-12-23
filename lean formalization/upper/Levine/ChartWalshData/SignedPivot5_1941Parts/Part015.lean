import Levine.ChartWalshData.SignedPivot5_1941Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1941 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1b7, 0x48], 7, ![
    ⟨extendPacket0 0xf9, extendPacket0 0x3f81⟩,
    ⟨extendPacket0 0x17a, extendPacket0 0x3082⟩,
    ⟨extendPacket0 0xd8, extendPacket0 0x6a84⟩,
    ⟨extendPacket0 0x1ec, extendPacket0 0x3a88⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7e90⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1440⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x42a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xf9, extendPacket0 0x1, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x5, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x10, extendPacket0 0x5280⟩], [
      ⟨0, 2, extendPacket0 0x5580⟩,
      ⟨0, 4, extendPacket0 0x1266⟩,
      ⟨2, 4, extendPacket0 0x408b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1941
