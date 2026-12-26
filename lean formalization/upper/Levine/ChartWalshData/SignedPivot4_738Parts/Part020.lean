import Levine.ChartWalshData.SignedPivot4_738Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_738

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x56], 3, ![
    ⟨extendPacket1 0x6, extendPacket1 0x1e1e⟩,
    ⟨extendPacket1 0x21, extendPacket1 0x5505⟩,
    ⟨extendPacket1 0x43, extendPacket1 0x3203⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x1, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x2, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x3, extendPacket1 0x4b00⟩], [
      ⟨0, 1, extendPacket1 0x6f23⟩,
      ⟨0, 2, extendPacket1 0x5025⟩,
      ⟨1, 2, extendPacket1 0x10ae⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x43, extendPacket1 0x4, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x45, extendPacket1 0x5, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x62, extendPacket1 0x6, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x64, extendPacket1 0x7, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x4824⟩,
      ⟨0, 2, extendPacket1 0x5025⟩,
      ⟨1, 2, extendPacket1 0x10ae⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_738
