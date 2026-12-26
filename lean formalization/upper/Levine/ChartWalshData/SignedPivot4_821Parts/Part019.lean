import Levine.ChartWalshData.SignedPivot4_821Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_821

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x2e], 3, ![
    ⟨extendPacket1 0x6, extendPacket1 0x1e1e⟩,
    ⟨extendPacket1 0xa, extendPacket1 0x19e6⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc, extendPacket1 0x3, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x7, extendPacket1 0x4209⟩], [
      ⟨0, 1, extendPacket1 0x3441⟩,
      ⟨0, 2, extendPacket1 0x56dd⟩,
      ⟨1, 2, extendPacket1 0x501d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x17, extendPacket1 0x5, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x6, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x7912⟩,
      ⟨0, 2, extendPacket1 0x7185⟩,
      ⟨1, 2, extendPacket1 0x501d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_821
