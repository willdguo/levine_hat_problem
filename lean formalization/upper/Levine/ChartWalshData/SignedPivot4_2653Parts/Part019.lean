import Levine.ChartWalshData.SignedPivot4_2653Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_2653

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6022⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7980⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x44⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x50⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x600⟩,
    ⟨extendPacket1 0xd1, extendPacket1 0x4061⟩], [
    ⟨16, [
      ⟨extendPacket1 0x34, extendPacket1 0x2, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x5, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x7, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x2b⟩,
      ⟨0, 2, extendPacket1 0x2829⟩,
      ⟨1, 2, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2653
