import Levine.ChartWalshData.SignedPivot4_947Parts.Part025

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 3, ![
    ⟨extendPacket3 0x1, extendPacket3 0x5555⟩,
    ⟨extendPacket3 0x2, extendPacket3 0x6666⟩,
    ⟨extendPacket3 0xc, extendPacket3 0x7f8⟩], [
    ⟨16, [
      ⟨extendPacket3 0xc, extendPacket3 0x4, extendPacket3 0x660⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x5, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x7, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x690⟩,
      ⟨0, 2, extendPacket3 0x4062⟩,
      ⟨1, 2, extendPacket3 0x58d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1, extendPacket3 0x1, extendPacket3 0x550⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x2, extendPacket3 0x660⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x3, extendPacket3 0x330⟩], [
      ⟨0, 1, extendPacket3 0x780⟩,
      ⟨0, 2, extendPacket3 0x4062⟩,
      ⟨1, 2, extendPacket3 0x5050⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_947
