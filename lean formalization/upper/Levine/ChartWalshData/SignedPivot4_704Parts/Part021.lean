import Levine.ChartWalshData.SignedPivot4_704Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xb40037, 0xba0039], 3, ![
    ⟨extendPacket1 0xa10006, extendPacket1 0x3f251e1e⟩,
    ⟨extendPacket1 0xeb00dc, extendPacket1 0x27e36cfc⟩,
    ⟨extendPacket1 0x3a0067, extendPacket1 0x19b24a3b⟩], [
    ⟨8, [
      ⟨extendPacket1 0x9b00dc, extendPacket1 0x50002, extendPacket1 0x22116060⟩,
      ⟨extendPacket1 0xd100da, extendPacket1 0x60003, extendPacket1 0x22116060⟩], [
      ⟨0, 1, extendPacket1 0x6a0b6053⟩,
      ⟨0, 2, extendPacket1 0x522134⟩,
      ⟨1, 2, extendPacket1 0x8141016⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704
