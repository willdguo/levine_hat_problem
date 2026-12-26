import Levine.ChartWalshData.SignedPivot4_458Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x41, 0x5a], 3, ![
    ⟨extendPacket4 0x1c, extendPacket4 0x7fc⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x1860⟩,
    ⟨extendPacket4 0xd1, extendPacket4 0x4c51⟩], [
    ⟨8, [
      ⟨extendPacket4 0x1c, extendPacket4 0x1, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x71, extendPacket4 0x6, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x6d, extendPacket4 0x7, extendPacket4 0x4209⟩], [
      ⟨0, 1, extendPacket4 0x2e49⟩,
      ⟨0, 2, extendPacket4 0x7e79⟩,
      ⟨1, 2, extendPacket4 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xbc, extendPacket4 0x3, extendPacket4 0x618⟩,
      ⟨extendPacket4 0xd1, extendPacket4 0x4, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0xcd, extendPacket4 0x5, extendPacket4 0x4209⟩], [
      ⟨0, 1, extendPacket4 0x2e49⟩,
      ⟨0, 2, extendPacket4 0x7e79⟩,
      ⟨1, 2, extendPacket4 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_458
