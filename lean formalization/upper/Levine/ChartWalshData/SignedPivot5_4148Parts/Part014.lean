import Levine.ChartWalshData.SignedPivot5_4148Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_4148

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4148 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1b1], 8, ![
    ⟨extendPacket0 0xa2, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x5201⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x5010⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x5604⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x740⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x5720⟩], [
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x2, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x53, extendPacket0 0x9, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x67, extendPacket0 0xb, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x3037⟩,
      ⟨0, 2, extendPacket0 0xa6d⟩,
      ⟨0, 3, extendPacket0 0x62d0⟩,
      ⟨1, 3, extendPacket0 0x1835⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x6f, extendPacket0 0xf, extendPacket0 0x3480⟩], [
      ⟨0, 1, extendPacket0 0x7800⟩,
      ⟨0, 2, extendPacket0 0xe89⟩,
      ⟨0, 3, extendPacket0 0x62d0⟩,
      ⟨1, 2, extendPacket0 0x4e4⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨2, 3, extendPacket0 0x4e4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4148
