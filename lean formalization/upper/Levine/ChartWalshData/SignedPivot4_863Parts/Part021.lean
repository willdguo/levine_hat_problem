import Levine.ChartWalshData.SignedPivot4_863Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_863

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x33, 0xad], 3, ![
    ⟨extendPacket1 0x7, extendPacket1 0x4b4b⟩,
    ⟨extendPacket1 0xb, extendPacket1 0x4cb3⟩,
    ⟨extendPacket1 0x12, extendPacket1 0x6662⟩], [
    ⟨16, [
      ⟨extendPacket1 0x12, extendPacket1 0x4, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x5, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x2850⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x7, extendPacket1 0x6018⟩], [
      ⟨0, 1, extendPacket1 0x4c3a⟩,
      ⟨0, 2, extendPacket1 0x483⟩,
      ⟨1, 2, extendPacket1 0x4f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_863
