import Levine.ChartWalshData.SignedPivot4_738Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_738

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 738 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x52], 6, ![
    ⟨extendPacket0 0xa4, extendPacket0 0x6018⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x7e02⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x4c01⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x1904⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1860⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x43, extendPacket0 0xc, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x16, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x18, extendPacket0 0x505⟩], [
      ⟨1, 2, extendPacket0 0x2d2a⟩,
      ⟨1, 3, extendPacket0 0x302c⟩,
      ⟨1, 4, extendPacket0 0x1b07⟩,
      ⟨2, 3, extendPacket0 0x483⟩,
      ⟨2, 4, extendPacket0 0x306⟩,
      ⟨3, 4, extendPacket0 0x507⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x7, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x1a, extendPacket0 0x2a80⟩], [
      ⟨0, 1, extendPacket0 0x2aaf⟩,
      ⟨1, 2, extendPacket0 0x2aaf⟩,
      ⟨1, 3, extendPacket0 0x238c⟩,
      ⟨1, 4, extendPacket0 0x268b⟩,
      ⟨3, 4, extendPacket0 0xda0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_738
