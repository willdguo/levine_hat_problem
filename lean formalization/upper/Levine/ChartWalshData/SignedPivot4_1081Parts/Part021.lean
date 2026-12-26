import Levine.ChartWalshData.SignedPivot4_1081Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x33003300820076, 0x45004500f4006b], 3, ![
    ⟨extendPacket1 0x7000700450014, extendPacket1 0x4b4b4b4b283d787c⟩,
    ⟨extendPacket1 0x43004300ef00e9, extendPacket1 0x362336232b8b3595⟩,
    ⟨extendPacket1 0x800080008f00df, extendPacket1 0x1a001a002ecb2bdf⟩], [
    ⟨8, [
      ⟨extendPacket1 0x7000700ef0014, extendPacket1 0x1000100020001, extendPacket1 0x4b004b09092850⟩,
      ⟨extendPacket1 0x430043008f00df, extendPacket1 0x2000200040004, extendPacket1 0x3003300324092850⟩,
      ⟨extendPacket1 0x44004400250014, extendPacket1 0x3000300070001, extendPacket1 0x304830482d000000⟩], [
      ⟨0, 1, extendPacket1 0x2acf2acf35030a84⟩,
      ⟨0, 2, extendPacket1 0x122112211d033cd4⟩,
      ⟨1, 2, extendPacket1 0xa450a4505285804⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1081
