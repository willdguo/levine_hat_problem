import Levine.ChartWalshData.SignedPivot5_872Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0xe5], 8, ![
    ⟨extendPacket2 0xd2, extendPacket2 0x6902⟩,
    ⟨extendPacket2 0x131, extendPacket2 0x3501⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0xe4, extendPacket2 0x7708⟩,
    ⟨extendPacket2 0x160, extendPacket2 0x6110⟩,
    ⟨extendPacket2 0x1c0, extendPacket2 0x6f20⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x6040⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x36, extendPacket2 0x11, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x919⟩,
      ⟨0, 4, extendPacket2 0xbb1⟩,
      ⟨1, 2, extendPacket2 0x1420⟩,
      ⟨1, 4, extendPacket2 0x1420⟩,
      ⟨2, 4, extendPacket2 0x313⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_872
