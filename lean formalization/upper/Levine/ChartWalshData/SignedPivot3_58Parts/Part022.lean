import Levine.ChartWalshData.SignedPivot3_58Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot3_58

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x12, extendPacket2 0x6662⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x44, extendPacket2 0x7f68⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x2, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x6, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x9, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x2, extendPacket2 0xa, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x29, extendPacket2 0xd, extendPacket2 0x285⟩,
      ⟨extendPacket2 0xa, extendPacket2 0xe, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x5288⟩,
      ⟨0, 2, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x2a0⟩,
      ⟨1, 3, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0x189⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x23, extendPacket2 0x3, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x7, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x788⟩,
      ⟨0, 2, extendPacket2 0x189⟩,
      ⟨1, 2, extendPacket2 0x28a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x15, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x788⟩,
      ⟨0, 2, extendPacket2 0x1f89⟩,
      ⟨0, 3, extendPacket2 0x1100⟩,
      ⟨0, 4, extendPacket2 0x1100⟩,
      ⟨1, 2, extendPacket2 0x558⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x8d2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_58
