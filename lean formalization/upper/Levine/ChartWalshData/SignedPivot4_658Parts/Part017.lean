import Levine.ChartWalshData.SignedPivot4_658Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_658

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 658 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x82, 0xb9], 3, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5471⟩,
    ⟨extendPacket0 0x1c, extendPacket0 0x7fc⟩,
    ⟨extendPacket0 0xbe, extendPacket0 0x43ea⟩], [
    ⟨8, [
      ⟨extendPacket0 0x1c, extendPacket0 0x2, extendPacket0 0x348⟩,
      ⟨extendPacket0 0xbe, extendPacket0 0x4, extendPacket0 0x348⟩], [
      ⟨0, 1, extendPacket0 0x4122⟩,
      ⟨0, 2, extendPacket0 0x134⟩,
      ⟨1, 2, extendPacket0 0x4b78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_658
