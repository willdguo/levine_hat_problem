import Levine.ChartWalshData.SignedPivot4_728Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_728

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 728 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0xd6, 0xb8], 5, ![
    ⟨extendPacket0 0x1a, extendPacket0 0x19e2⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x164⟩,
    ⟨extendPacket0 0x59, extendPacket0 0x2be1⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6c28⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6ab0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1a, extendPacket0 0x1, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x6, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x8d, extendPacket0 0xe, extendPacket0 0x4224⟩,
      ⟨extendPacket0 0x91, extendPacket0 0x14, extendPacket0 0x4141⟩], [
      ⟨0, 2, extendPacket0 0x23e4⟩,
      ⟨0, 3, extendPacket0 0x2061⟩,
      ⟨0, 4, extendPacket0 0x329⟩,
      ⟨1, 2, extendPacket0 0x93⟩,
      ⟨1, 3, extendPacket0 0x4027⟩,
      ⟨2, 3, extendPacket0 0x256⟩,
      ⟨2, 4, extendPacket0 0x47⟩,
      ⟨3, 4, extendPacket0 0x4027⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_728
