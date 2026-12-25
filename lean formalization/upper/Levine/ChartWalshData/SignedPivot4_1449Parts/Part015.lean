import Levine.ChartWalshData.SignedPivot4_1449Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_1449

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1449 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x34, 0x3a], 6, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x7e01⟩,
    ⟨extendPacket0 0x7a, extendPacket0 0x10a2⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x2244⟩,
    ⟨extendPacket0 0xec, extendPacket0 0x2ca8⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2210⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x2b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x9, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0xfa, extendPacket0 0x12, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x13, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x171f⟩,
      ⟨0, 3, extendPacket0 0x315⟩,
      ⟨0, 4, extendPacket0 0x315⟩,
      ⟨1, 3, extendPacket0 0x1420⟩,
      ⟨1, 4, extendPacket0 0x1029⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf1, extendPacket0 0x1, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x26, extendPacket0 0xe, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x1e3c⟩,
      ⟨0, 2, extendPacket0 0x2f08⟩,
      ⟨0, 3, extendPacket0 0x3c34⟩,
      ⟨1, 2, extendPacket0 0x1029⟩,
      ⟨2, 3, extendPacket0 0x2222⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1449
