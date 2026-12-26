import Levine.ChartWalshData.SignedPivot5_782Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x7a], 3, ![
    ⟨extendPacket4 0x1, extendPacket4 0x5555⟩,
    ⟨extendPacket4 0x104, extendPacket4 0x1838⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7ec0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x1, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x5, extendPacket4 0x2211⟩], [
      ⟨0, 1, extendPacket4 0x1e00⟩,
      ⟨0, 2, extendPacket4 0x7e01⟩,
      ⟨1, 2, extendPacket4 0x1517⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x104, extendPacket4 0x2, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x105, extendPacket4 0x3, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x14c, extendPacket4 0x6, extendPacket4 0x4b0⟩,
      ⟨extendPacket4 0x14d, extendPacket4 0x7, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x1e2a⟩,
      ⟨0, 2, extendPacket4 0x483⟩,
      ⟨1, 2, extendPacket4 0x153d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_782
