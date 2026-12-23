import Levine.ChartWalshData.SignedPivot4_830Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xb7, 0x98], 6, ![
    ⟨extendPacket1 0xb1, extendPacket1 0x921⟩,
    ⟨extendPacket1 0xf2, extendPacket1 0x3b22⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x5c24⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x130⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x22c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0x5, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x13, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x16, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0x135f⟩,
      ⟨0, 2, extendPacket1 0x1435⟩,
      ⟨0, 4, extendPacket1 0x923⟩,
      ⟨1, 2, extendPacket1 0x646⟩,
      ⟨2, 4, extendPacket1 0xd27⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_830
