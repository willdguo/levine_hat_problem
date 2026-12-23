import Levine.ChartWalshData.SignedPivot5_1528Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1528

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1528 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x133], 8, ![
    ⟨extendPacket0 0x171, extendPacket0 0x2001⟩,
    ⟨extendPacket0 0x1e4, extendPacket0 0xf08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x1b2, extendPacket0 0x1002⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x7504⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x110⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x220⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x7440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x9d, extendPacket0 0x7, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1a4, extendPacket0 0x22, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x8b, extendPacket0 0x2d, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x284d⟩,
      ⟨0, 2, extendPacket0 0x115a⟩,
      ⟨0, 3, extendPacket0 0x20c5⟩,
      ⟨0, 5, extendPacket0 0x2159⟩,
      ⟨1, 2, extendPacket0 0x37fb⟩,
      ⟨1, 3, extendPacket0 0x914⟩,
      ⟨1, 5, extendPacket0 0xdd8⟩,
      ⟨2, 3, extendPacket0 0x20c5⟩,
      ⟨2, 5, extendPacket0 0x23f1⟩,
      ⟨3, 5, extendPacket0 0x19c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1528
