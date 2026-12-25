import Levine.ChartWalshData.SignedPivot5_409Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot5_409

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 9 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 9 0 [0x3a], 8, ![
    ⟨extendPacket6 0xf1, extendPacket6 0x5001⟩,
    ⟨extendPacket6 0x6c, extendPacket6 0x788⟩,
    ⟨extendPacket6 0x52, extendPacket6 0x6602⟩,
    ⟨extendPacket6 0x118, extendPacket6 0x6784⟩,
    ⟨extendPacket6 0x128, extendPacket6 0x6790⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x520⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x540⟩,
    ⟨extendPacket6 0x100, extendPacket6 0x1800⟩], [
    ⟨8, [
      ⟨extendPacket6 0x52, extendPacket6 0x4, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x23, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x1e9, extendPacket6 0x9, extendPacket6 0x3480⟩], [
      ⟨0, 1, extendPacket6 0x5cf4⟩,
      ⟨0, 2, extendPacket6 0x2208⟩,
      ⟨0, 3, extendPacket6 0x588a⟩,
      ⟨0, 5, extendPacket6 0x5816⟩,
      ⟨1, 2, extendPacket6 0x660⟩,
      ⟨1, 3, extendPacket6 0x4e2⟩,
      ⟨1, 5, extendPacket6 0x282⟩,
      ⟨2, 3, extendPacket6 0x6001⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_409
