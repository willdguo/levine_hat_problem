import Levine.ChartWalshData.SignedPivot5_1575Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1575

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1575 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1d6, 0x169], 7, ![
    ⟨extendPacket0 0x17a, extendPacket0 0x6c82⟩,
    ⟨extendPacket0 0x1f1, extendPacket0 0x2201⟩,
    ⟨extendPacket0 0x1d0, extendPacket0 0x7704⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x990⟩,
    ⟨extendPacket0 0x124, extendPacket0 0xc08⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x7ca0⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x7640⟩], [
    ⟨16, [
      ⟨extendPacket0 0x122, extendPacket0 0xd, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x5e, extendPacket0 0x11, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xac, extendPacket0 0x18, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x1b, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x23, extendPacket0 0x3003⟩], [
      ⟨0, 2, extendPacket0 0x3d43⟩,
      ⟨0, 3, extendPacket0 0x4dc⟩,
      ⟨0, 4, extendPacket0 0x4dc⟩,
      ⟨0, 5, extendPacket0 0x3003⟩,
      ⟨1, 2, extendPacket0 0x3352⟩,
      ⟨1, 3, extendPacket0 0x245⟩,
      ⟨1, 4, extendPacket0 0x2067⟩,
      ⟨1, 5, extendPacket0 0x245⟩,
      ⟨2, 3, extendPacket0 0x1293⟩,
      ⟨2, 4, extendPacket0 0xe11⟩,
      ⟨2, 5, extendPacket0 0x1293⟩,
      ⟨3, 4, extendPacket0 0x4dc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1575
