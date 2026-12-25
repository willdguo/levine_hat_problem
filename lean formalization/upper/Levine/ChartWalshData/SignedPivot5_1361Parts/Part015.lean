import Levine.ChartWalshData.SignedPivot5_1361Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1361 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x151, 0x66, 0x7a], 6, ![
    ⟨extendPacket0 0x13a, extendPacket0 0x1d82⟩,
    ⟨extendPacket0 0x99, extendPacket0 0x2881⟩,
    ⟨extendPacket0 0x2c, extendPacket0 0x7c8⟩,
    ⟨extendPacket0 0x198, extendPacket0 0x7984⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x250⟩,
    ⟨extendPacket0 0x160, extendPacket0 0x520⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2c, extendPacket0 0x4, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x18f, extendPacket0 0x7, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0xb, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x504⟩,
      ⟨0, 2, extendPacket0 0xcfa⟩,
      ⟨0, 3, extendPacket0 0x42a⟩,
      ⟨1, 2, extendPacket0 0x85f⟩,
      ⟨1, 3, extendPacket0 0x1a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361
