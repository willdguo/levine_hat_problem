import Levine.ChartWalshData.SignedPivot4_463Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 463 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x55, 0xa8], 6, ![
    ⟨extendPacket0 0xf2, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x7161⟩,
    ⟨extendPacket0 0xf0, extendPacket0 0x2564⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2430⟩,
    ⟨extendPacket0 0x44, extendPacket0 0x7928⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5b80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x5, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x6, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x11, extendPacket0 0xa, extendPacket0 0x1441⟩], [
      ⟨0, 1, extendPacket0 0x417c⟩,
      ⟨0, 2, extendPacket0 0x452d⟩,
      ⟨1, 2, extendPacket0 0x51f5⟩,
      ⟨1, 3, extendPacket0 0x14e5⟩,
      ⟨2, 3, extendPacket0 0x429⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13, extendPacket0 0xf, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x13, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x330⟩,
      ⟨0, 2, extendPacket0 0x43bb⟩,
      ⟨0, 3, extendPacket0 0x282⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x18f⟩,
      ⟨1, 4, extendPacket0 0x907⟩,
      ⟨1, 5, extendPacket0 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_463
