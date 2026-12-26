import Levine.ChartWalshData.SignedPivot5_1852Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1852 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x164], 3, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x5821⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x7260⟩,
    ⟨extendPacket0 0x36, extendPacket0 0x1e4a⟩], [
    ⟨8, [
      ⟨extendPacket0 0x36, extendPacket0 0x4, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1e7, extendPacket0 0x7, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0x19d2⟩,
      ⟨0, 2, extendPacket0 0x25da⟩,
      ⟨1, 2, extendPacket0 0xc0b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1852
