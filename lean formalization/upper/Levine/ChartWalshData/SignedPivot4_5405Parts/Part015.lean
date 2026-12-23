import Levine.ChartWalshData.SignedPivot4_5405Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_5405

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5405 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x91, 0xe2], 6, ![
    ⟨extendPacket0 0xb4, extendPacket0 0x2728⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6722⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x2504⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x5f50⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x21, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x23, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x708c⟩,
      ⟨0, 2, extendPacket0 0x32d4⟩,
      ⟨0, 5, extendPacket0 0x2140⟩,
      ⟨1, 2, extendPacket0 0x43c7⟩,
      ⟨1, 5, extendPacket0 0x4093⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0xe7, extendPacket0 0x1d, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xef, extendPacket0 0x1f, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x2111⟩,
      ⟨0, 2, extendPacket0 0x3180⟩,
      ⟨0, 3, extendPacket0 0x2214⟩,
      ⟨0, 4, extendPacket0 0x2111⟩,
      ⟨1, 2, extendPacket0 0x120b⟩,
      ⟨1, 3, extendPacket0 0x110e⟩,
      ⟨1, 4, extendPacket0 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5405
