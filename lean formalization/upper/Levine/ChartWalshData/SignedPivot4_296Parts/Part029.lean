import Levine.ChartWalshData.SignedPivot4_296Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x87], 7, ![
    ⟨extendPacket3 0xb1, extendPacket3 0x4d01⟩,
    ⟨extendPacket3 0x92, extendPacket3 0x7e22⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x10⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x540⟩,
    ⟨extendPacket3 0xa4, extendPacket3 0x6028⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2b, extendPacket3 0x7, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x33, extendPacket3 0xb, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x780⟩,
      ⟨0, 2, extendPacket3 0x1c1⟩,
      ⟨0, 3, extendPacket3 0x1c1⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨1, 3, extendPacket3 0x4c3⟩,
      ⟨2, 3, extendPacket3 0x1c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23, extendPacket3 0x3, extendPacket3 0x3300⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x3300⟩], [
      ⟨0, 1, extendPacket3 0x3788⟩,
      ⟨0, 2, extendPacket3 0x502⟩,
      ⟨1, 2, extendPacket3 0x3649⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_296
