import Levine.ChartWalshData.SignedPivot4_3328Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3328

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x7e08⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x604⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x610⟩,
    ⟨extendPacket4 0xc2, extendPacket4 0x842⟩], [
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x25, extendPacket4 0xb, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0xf, extendPacket4 0x285⟩], [
      ⟨0, 2, extendPacket4 0x181⟩,
      ⟨0, 3, extendPacket4 0x780⟩,
      ⟨1, 2, extendPacket4 0x780⟩,
      ⟨2, 3, extendPacket4 0x29c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3328
