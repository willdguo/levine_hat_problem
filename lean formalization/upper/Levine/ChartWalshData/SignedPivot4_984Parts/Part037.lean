import Levine.ChartWalshData.SignedPivot4_984Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x73, 0xac], 3, ![
    ⟨extendPacket5 0x3, extendPacket5 0x3333⟩,
    ⟨extendPacket5 0x11, extendPacket5 0x5551⟩,
    ⟨extendPacket5 0x25, extendPacket5 0x2d7d⟩], [
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x2, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x3, extendPacket5 0x660⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x4, extendPacket5 0xc21⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x5, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x1244⟩,
      ⟨0, 2, extendPacket5 0xa20⟩,
      ⟨1, 2, extendPacket5 0x1221⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3, extendPacket5 0x1, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x37, extendPacket5 0x7, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x234a⟩,
      ⟨0, 2, extendPacket5 0x53c2⟩,
      ⟨1, 2, extendPacket5 0x3003⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
