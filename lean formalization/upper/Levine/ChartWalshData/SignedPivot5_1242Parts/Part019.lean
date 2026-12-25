import Levine.ChartWalshData.SignedPivot5_1242Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_1242

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x102, 0xd5], 7, ![
    ⟨extendPacket1 0xf1, extendPacket1 0x5021⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0xb0, extendPacket1 0x524⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x30⟩,
    ⟨extendPacket1 0x44, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x540⟩,
    ⟨extendPacket1 0x172, extendPacket1 0x5e02⟩], [
    ⟨16, [
      ⟨extendPacket1 0x41, extendPacket1 0x5, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x15, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x183c⟩,
      ⟨0, 4, extendPacket1 0x1801⟩,
      ⟨1, 4, extendPacket1 0x1470⟩,
      ⟨2, 4, extendPacket1 0x1c4⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x49, extendPacket1 0x7, extendPacket1 0x285⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x17, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x183c⟩,
      ⟨0, 4, extendPacket1 0x1801⟩,
      ⟨1, 4, extendPacket1 0x13f0⟩,
      ⟨2, 4, extendPacket1 0x1c4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1242
