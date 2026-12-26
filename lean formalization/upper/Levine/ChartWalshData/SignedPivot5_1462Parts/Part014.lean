import Levine.ChartWalshData.SignedPivot5_1462Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_1462

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1462 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xe10171, 0x17200e2], 3, ![
    ⟨extendPacket0 0x40004, extendPacket0 0x78787878⟩,
    ⟨extendPacket0 0xd8008a, extendPacket0 0x6ac40de6⟩,
    ⟨extendPacket0 0x1a01f2, extendPacket0 0x19e25752⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4008a, extendPacket0 0x10002, extendPacket0 0x78000186⟩,
      ⟨extendPacket0 0x1a008e, extendPacket0 0x40003, extendPacket0 0x19800186⟩,
      ⟨extendPacket0 0x1e008a, extendPacket0 0x50002, extendPacket0 0x61800000⟩], [
      ⟨0, 1, extendPacket0 0x15c013c5⟩,
      ⟨0, 2, extendPacket0 0x59440067⟩,
      ⟨1, 2, extendPacket0 0x30503060⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1462
