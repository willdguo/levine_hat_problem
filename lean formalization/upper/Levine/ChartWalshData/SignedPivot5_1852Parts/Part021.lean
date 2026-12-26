import Levine.ChartWalshData.SignedPivot5_1852Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x1c7], 3, ![
    ⟨extendPacket1 0x3, extendPacket1 0x3333⟩,
    ⟨extendPacket1 0x81, extendPacket1 0x5965⟩,
    ⟨extendPacket1 0x101, extendPacket1 0x2765⟩], [
    ⟨16, [
      ⟨extendPacket1 0x3, extendPacket1 0x1, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x183, extendPacket1 0x7, extendPacket1 0x33⟩], [
      ⟨0, 1, extendPacket1 0x672⟩,
      ⟨0, 2, extendPacket1 0x1872⟩,
      ⟨1, 2, extendPacket1 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1852
