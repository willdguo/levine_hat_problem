import Levine.ChartWalshData.SignedPivot5_1242Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1242

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1242 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x12, 0xa5], 7, ![
    ⟨extendPacket0 0x81, extendPacket0 0x5045⟩,
    ⟨extendPacket0 0x108, extendPacket0 0x4780⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x6342⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x4048⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x50⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x520⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x108, extendPacket0 0x2, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x1ba, extendPacket0 0x6, extendPacket0 0x2442⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0xa, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x21, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x24, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x2b, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x4475⟩,
      ⟨0, 2, extendPacket0 0x40d0⟩,
      ⟨0, 3, extendPacket0 0x185f⟩,
      ⟨0, 5, extendPacket0 0x1a2⟩,
      ⟨1, 2, extendPacket0 0x6f52⟩,
      ⟨1, 3, extendPacket0 0x4a0⟩,
      ⟨1, 5, extendPacket0 0x622⟩,
      ⟨2, 3, extendPacket0 0x29a0⟩,
      ⟨2, 5, extendPacket0 0x29fb⟩,
      ⟨3, 5, extendPacket0 0x1f9⟩,
      ⟨3, 6, extendPacket0 0x3003⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1242
