import Levine.ChartWalshData.SignedPivot4_3541Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x84], 7, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6602⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x124⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x130⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x140⟩,
    ⟨extendPacket1 0xf4, extendPacket1 0x7508⟩], [
    ⟨16, [
      ⟨extendPacket1 0x53, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0x62, extendPacket1 0xa, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x13, extendPacket1 0xb, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x6a, extendPacket1 0xe, extendPacket1 0x1806⟩], [
      ⟨0, 1, extendPacket1 0x3488⟩,
      ⟨0, 2, extendPacket1 0x175c⟩,
      ⟨0, 3, extendPacket1 0x1089⟩,
      ⟨1, 2, extendPacket1 0x395f⟩,
      ⟨1, 3, extendPacket1 0x48b⟩,
      ⟨2, 3, extendPacket1 0x95c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a, extendPacket1 0x6, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0xf, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x13, extendPacket1 0x1122⟩], [
      ⟨0, 1, extendPacket1 0x1680⟩,
      ⟨0, 2, extendPacket1 0x1fdc⟩,
      ⟨0, 4, extendPacket1 0x1402⟩,
      ⟨1, 2, extendPacket1 0x1402⟩,
      ⟨1, 3, extendPacket1 0x282⟩,
      ⟨1, 4, extendPacket1 0x48b⟩,
      ⟨2, 3, extendPacket1 0xbea⟩,
      ⟨3, 4, extendPacket1 0x1e8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3541
