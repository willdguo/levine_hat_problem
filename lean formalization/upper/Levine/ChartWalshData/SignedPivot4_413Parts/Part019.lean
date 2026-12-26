import Levine.ChartWalshData.SignedPivot4_413Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x24], 3, ![
    ⟨extendPacket1 0x1, extendPacket1 0x5555⟩,
    ⟨extendPacket1 0x2, extendPacket1 0x6666⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x3, extendPacket1 0x3, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x5, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x7, extendPacket1 0x4c80⟩], [
      ⟨0, 1, extendPacket1 0x3480⟩,
      ⟨0, 2, extendPacket1 0x7142⟩,
      ⟨1, 2, extendPacket1 0x6bc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1, extendPacket1 0x1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x2, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x6, extendPacket1 0x1122⟩], [
      ⟨0, 1, extendPacket1 0x5280⟩,
      ⟨0, 2, extendPacket1 0x1742⟩,
      ⟨1, 2, extendPacket1 0x56b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_413
