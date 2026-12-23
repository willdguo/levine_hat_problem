import Levine.ChartWalshData.SignedPivot5_4219Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_4219

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4219 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1c3], 8, ![
    ⟨extendPacket0 0x1f1, extendPacket0 0x2221⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x3880⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x102, extendPacket0 0x2262⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x3300⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0xa, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x1c1, extendPacket0 0x11, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x12, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x89, extendPacket0 0x15, extendPacket0 0xa41⟩], [
      ⟨0, 2, extendPacket0 0x2e37⟩,
      ⟨0, 3, extendPacket0 0x25ea⟩,
      ⟨0, 4, extendPacket0 0x25bc⟩,
      ⟨1, 2, extendPacket0 0x2d03⟩,
      ⟨1, 3, extendPacket0 0x8e9⟩,
      ⟨1, 4, extendPacket0 0x8bf⟩,
      ⟨2, 3, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x102, extendPacket0 0x20, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x24, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0xc0, extendPacket0 0x40, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x63, extendPacket0 0x942⟩], [
      ⟨0, 1, extendPacket0 0x2d34⟩,
      ⟨0, 5, extendPacket0 0x56⟩,
      ⟨0, 6, extendPacket0 0x25bc⟩,
      ⟨1, 2, extendPacket0 0x1d00⟩,
      ⟨1, 3, extendPacket0 0x61⟩,
      ⟨1, 5, extendPacket0 0x3003⟩,
      ⟨1, 6, extendPacket0 0x1d00⟩,
      ⟨2, 3, extendPacket0 0x61⟩,
      ⟨3, 6, extendPacket0 0x61⟩,
      ⟨5, 6, extendPacket0 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4219
