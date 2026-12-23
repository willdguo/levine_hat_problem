import Levine.ChartWalshData.SignedPivot4_661Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 661 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf5, 0x58], 6, ![
    ⟨extendPacket0 0xf2, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0x71, extendPacket0 0x5421⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x124⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x5ab0⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x83, extendPacket0 0x3, extendPacket0 0x1122⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x6, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x8, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x55, extendPacket0 0xa, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x86, extendPacket0 0xd, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x4026⟩,
      ⟨0, 2, extendPacket0 0x106⟩,
      ⟨0, 3, extendPacket0 0x4803⟩,
      ⟨1, 2, extendPacket0 0x1465⟩,
      ⟨1, 3, extendPacket0 0x740b⟩,
      ⟨2, 3, extendPacket0 0x825⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_661
