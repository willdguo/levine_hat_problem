import Levine.ChartWalshData.SignedPivot5_3773Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_3773

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3773 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x12, 0x7c], 7, ![
    ⟨extendPacket0 0x61, extendPacket0 0x5011⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x5a18⟩,
    ⟨extendPacket0 0x132, extendPacket0 0x4412⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1104⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7a80⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1440⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x3320⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x17, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0x2a8⟩,
      ⟨0, 2, extendPacket0 0x442⟩,
      ⟨0, 4, extendPacket0 0x125e⟩,
      ⟨1, 4, extendPacket0 0x1b⟩,
      ⟨2, 4, extendPacket0 0x442⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3773
