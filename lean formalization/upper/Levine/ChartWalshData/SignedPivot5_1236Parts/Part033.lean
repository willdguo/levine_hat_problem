import Levine.ChartWalshData.SignedPivot5_1236Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_1236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0xf9], 8, ![
    ⟨extendPacket4 0x1f2, extendPacket4 0x4102⟩,
    ⟨extendPacket4 0x164, extendPacket4 0x5a08⟩,
    ⟨extendPacket4 0x1d1, extendPacket4 0x7201⟩,
    ⟨extendPacket4 0x190, extendPacket4 0x2704⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x2210⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x520⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x540⟩,
    ⟨extendPacket4 0x188, extendPacket4 0x5880⟩], [
    ⟨16, [
      ⟨extendPacket4 0x23, extendPacket4 0x5, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x17, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x166⟩,
      ⟨0, 4, extendPacket4 0x166⟩,
      ⟨1, 2, extendPacket4 0x2015⟩,
      ⟨1, 4, extendPacket4 0x3281⟩,
      ⟨2, 4, extendPacket4 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1236
