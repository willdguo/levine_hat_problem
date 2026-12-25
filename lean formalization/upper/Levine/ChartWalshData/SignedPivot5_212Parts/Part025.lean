import Levine.ChartWalshData.SignedPivot5_212Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_212

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket2 0x1f1, extendPacket2 0x4801⟩,
    ⟨extendPacket2 0x152, extendPacket2 0x7e02⟩,
    ⟨extendPacket2 0x164, extendPacket2 0x6008⟩,
    ⟨extendPacket2 0x188, extendPacket2 0x6280⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x10⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x40⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x1820⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x1d00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x36, extendPacket2 0x6, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0xf, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x16a2⟩,
      ⟨0, 2, extendPacket2 0x49a8⟩,
      ⟨0, 3, extendPacket2 0x4b2a⟩,
      ⟨1, 2, extendPacket2 0x6ba0⟩,
      ⟨1, 3, extendPacket2 0x7d02⟩,
      ⟨2, 3, extendPacket2 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x26, extendPacket2 0x16, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x5f, extendPacket2 0x1f, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x16a2⟩,
      ⟨0, 2, extendPacket2 0x49a8⟩,
      ⟨0, 3, extendPacket2 0x4b2a⟩,
      ⟨1, 2, extendPacket2 0x6ba0⟩,
      ⟨1, 3, extendPacket2 0x7d02⟩,
      ⟨2, 3, extendPacket2 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x26, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0x2f, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x16a2⟩,
      ⟨0, 2, extendPacket2 0x49a8⟩,
      ⟨0, 3, extendPacket2 0x4b2a⟩,
      ⟨1, 2, extendPacket2 0x6ba0⟩,
      ⟨1, 3, extendPacket2 0x7d02⟩,
      ⟨2, 3, extendPacket2 0x2208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_212
