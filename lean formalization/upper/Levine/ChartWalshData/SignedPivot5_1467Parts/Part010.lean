import Levine.ChartWalshData.SignedPivot5_1467Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1467 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x193], 8, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5421⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x4808⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x4e80⟩,
    ⟨extendPacket0 0x192, extendPacket0 0x5622⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x30⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x3040⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x1424⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x3100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1c8, extendPacket0 0x4, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x7, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x36, extendPacket0 0xa, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x4834⟩,
      ⟨0, 2, extendPacket0 0x5bc6⟩,
      ⟨0, 3, extendPacket0 0x51cc⟩,
      ⟨1, 2, extendPacket0 0x4c84⟩,
      ⟨1, 3, extendPacket0 0x4834⟩,
      ⟨2, 3, extendPacket0 0x605⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1467
