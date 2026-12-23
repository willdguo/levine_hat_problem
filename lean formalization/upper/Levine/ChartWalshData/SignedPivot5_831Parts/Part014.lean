import Levine.ChartWalshData.SignedPivot5_831Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_831

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 831 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xe2, 0x9c], 7, ![
    ⟨extendPacket0 0x79, extendPacket0 0x2b81⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x1408⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f84⟩,
    ⟨extendPacket0 0x192, extendPacket0 0xa02⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x7390⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x72c0⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x12a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x36, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0xb, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0xe7c⟩,
      ⟨0, 2, extendPacket0 0xa70⟩,
      ⟨0, 3, extendPacket0 0x8f2⟩,
      ⟨0, 4, extendPacket0 0x1a0c⟩,
      ⟨1, 2, extendPacket0 0x1470⟩,
      ⟨1, 3, extendPacket0 0x1470⟩,
      ⟨3, 4, extendPacket0 0xa85⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_831
