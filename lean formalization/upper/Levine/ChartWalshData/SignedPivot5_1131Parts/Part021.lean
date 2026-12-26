import Levine.ChartWalshData.SignedPivot5_1131Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0x310053, 0x660065], 3, ![
    ⟨extendPacket1 0x6004e, extendPacket1 0x1e1e61ce⟩,
    ⟨extendPacket1 0x12d00a3, extendPacket1 0x448d3213⟩,
    ⟨extendPacket1 0x1cc0036, extendPacket1 0x10a81e2a⟩], [
    ⟨8, [
      ⟨extendPacket1 0x60036, extendPacket1 0x10004, extendPacket1 0x18061e00⟩,
      ⟨extendPacket1 0xe10078, extendPacket1 0x60005, extendPacket1 0x50051e00⟩,
      ⟨extendPacket1 0xe70036, extendPacket1 0x70004, extendPacket1 0x48030000⟩], [
      ⟨0, 1, extendPacket1 0x482f140a⟩,
      ⟨0, 2, extendPacket1 0x3c4f2e03⟩,
      ⟨1, 2, extendPacket1 0x140a208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1131
