import Levine.ChartWalshData.SignedPivot4_1121Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x75, 0x3a], 6, ![
    ⟨extendPacket4 0x99, extendPacket4 0x20c1⟩,
    ⟨extendPacket4 0x52, extendPacket4 0x6342⟩,
    ⟨extendPacket4 0xb0, extendPacket4 0xa44⟩,
    ⟨extendPacket4 0xc4, extendPacket4 0x7748⟩,
    ⟨extendPacket4 0x80, extendPacket4 0xa10⟩,
    ⟨extendPacket4 0xe8, extendPacket4 0x70e0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x29, extendPacket4 0x5, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x11, extendPacket4 0x891⟩,
      ⟨extendPacket4 0xa9, extendPacket4 0x15, extendPacket4 0x2094⟩], [
      ⟨0, 2, extendPacket4 0xa1⟩,
      ⟨0, 4, extendPacket4 0x202b⟩,
      ⟨2, 4, extendPacket4 0x814⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
