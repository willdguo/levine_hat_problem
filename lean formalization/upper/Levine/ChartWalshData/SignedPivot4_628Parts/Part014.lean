import Levine.ChartWalshData.SignedPivot4_628Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_628

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 628 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1, 0x8e], 6, ![
    ⟨extendPacket0 0xf2, extendPacket0 0x6b02⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0x71, extendPacket0 0x5421⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x124⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x72b0⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x73c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x6, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0xa2, extendPacket0 0x9, extendPacket0 0x4224⟩,
      ⟨extendPacket0 0x21, extendPacket0 0xc, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x4600⟩,
      ⟨0, 2, extendPacket0 0x4600⟩,
      ⟨0, 3, extendPacket0 0x35⟩,
      ⟨1, 2, extendPacket0 0x5037⟩,
      ⟨1, 3, extendPacket0 0x653⟩,
      ⟨2, 3, extendPacket0 0x146d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_628
