import Levine.ChartWalshData.SignedPivot5_1164Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_1164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1164 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xdc], 3, ![
    ⟨extendPacket0 0x1, extendPacket0 0x5555⟩,
    ⟨extendPacket0 0x2, extendPacket0 0x6666⟩,
    ⟨extendPacket0 0xc, extendPacket0 0x7f8⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc, extendPacket0 0x4, extendPacket0 0x330⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x5, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x6, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x78⟩,
      ⟨0, 2, extendPacket0 0xace⟩,
      ⟨1, 2, extendPacket0 0x9cd⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1164
