import Levine.ChartWalshData.SignedPivot4_612Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_612

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x82, 0xd9], 6, ![
    ⟨extendPacket1 0x24, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0x18, extendPacket1 0x7f84⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7e90⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x7ec0⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x5022⟩], [
    ⟨16, [
      ⟨extendPacket1 0x15, extendPacket1 0x3, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x4, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x7, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1906⟩,
      ⟨0, 2, extendPacket1 0x888⟩,
      ⟨1, 2, extendPacket1 0x1d1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_612
