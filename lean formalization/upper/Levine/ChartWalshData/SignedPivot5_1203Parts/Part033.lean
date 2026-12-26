import Levine.ChartWalshData.SignedPivot5_1203Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_1203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0xfc], 8, ![
    ⟨extendPacket4 0x51, extendPacket4 0x5501⟩,
    ⟨extendPacket4 0x1f2, extendPacket4 0x4102⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7848⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x504⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x550⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x188, extendPacket4 0x5880⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x2200⟩], [
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0xc1, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0xc0, extendPacket4 0x10, extendPacket4 0x550⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x19, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x5500⟩,
      ⟨0, 2, extendPacket4 0x41e4⟩,
      ⟨0, 4, extendPacket4 0x415⟩,
      ⟨1, 2, extendPacket4 0x5115⟩,
      ⟨1, 3, extendPacket4 0x4589⟩,
      ⟨2, 3, extendPacket4 0x10f1⟩,
      ⟨3, 4, extendPacket4 0x117⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1203
