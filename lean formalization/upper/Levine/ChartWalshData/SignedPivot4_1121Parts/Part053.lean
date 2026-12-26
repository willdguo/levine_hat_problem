import Levine.ChartWalshData.SignedPivot4_1121Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0xd6], 7, ![
    ⟨extendPacket9 0x91, extendPacket9 0x5f41⟩,
    ⟨extendPacket9 0xf2, extendPacket9 0x6902⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0xb0, extendPacket9 0xa44⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x50⟩,
    ⟨extendPacket9 0x64, extendPacket9 0x7d08⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0xf60⟩], [
    ⟨16, [
      ⟨extendPacket9 0x21, extendPacket9 0x9, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x29, extendPacket9 0xd, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x28, extendPacket9 0x14, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x61, extendPacket9 0x2121⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x65, extendPacket9 0x40a1⟩], [
      ⟨0, 1, extendPacket9 0x2850⟩,
      ⟨0, 2, extendPacket9 0x51dc⟩,
      ⟨0, 3, extendPacket9 0x5002⟩,
      ⟨0, 4, extendPacket9 0x1826⟩,
      ⟨0, 5, extendPacket9 0x62a4⟩,
      ⟨1, 2, extendPacket9 0x2121⟩,
      ⟨1, 3, extendPacket9 0x2850⟩,
      ⟨1, 5, extendPacket9 0x2121⟩,
      ⟨1, 6, extendPacket9 0x6001⟩,
      ⟨2, 3, extendPacket9 0x75⟩,
      ⟨2, 4, extendPacket9 0x1ab⟩,
      ⟨2, 5, extendPacket9 0x2a5⟩,
      ⟨2, 6, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x42, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x1a, extendPacket9 0x46, extendPacket9 0x8a2⟩], [
      ⟨0, 1, extendPacket9 0xbd4⟩,
      ⟨0, 2, extendPacket9 0x30e⟩,
      ⟨0, 6, extendPacket9 0xa0a⟩,
      ⟨1, 2, extendPacket9 0x208a⟩,
      ⟨1, 6, extendPacket9 0x2154⟩,
      ⟨2, 6, extendPacket9 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x13, extendPacket9 0x5b, extendPacket9 0x33⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x5f, extendPacket9 0x33⟩], [
      ⟨0, 1, extendPacket9 0x2384⟩,
      ⟨0, 2, extendPacket9 0x2121⟩,
      ⟨1, 2, extendPacket9 0x30e⟩,
      ⟨2, 4, extendPacket9 0x75⟩,
      ⟨2, 6, extendPacket9 0x75⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x14, extendPacket9 0x78, extendPacket9 0x78⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0x7c, extendPacket9 0x78⟩], [
      ⟨0, 2, extendPacket9 0x2154⟩,
      ⟨0, 5, extendPacket9 0x2384⟩,
      ⟨2, 4, extendPacket9 0x75⟩,
      ⟨2, 5, extendPacket9 0x30e⟩,
      ⟨2, 6, extendPacket9 0x75⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x99, extendPacket9 0x5, extendPacket9 0x20c1⟩,
      ⟨extendPacket9 0x1, extendPacket9 0x19, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x1d, extendPacket9 0x285⟩,
      ⟨extendPacket9 0xe0, extendPacket9 0x40, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x83, extendPacket9 0x43, extendPacket9 0x2121⟩], [
      ⟨0, 1, extendPacket9 0x971⟩,
      ⟨0, 2, extendPacket9 0x30e⟩,
      ⟨0, 3, extendPacket9 0xf08⟩,
      ⟨0, 4, extendPacket9 0x60c⟩,
      ⟨0, 6, extendPacket9 0x679⟩,
      ⟨1, 2, extendPacket9 0x2121⟩,
      ⟨1, 3, extendPacket9 0x971⟩,
      ⟨1, 6, extendPacket9 0x2121⟩,
      ⟨2, 3, extendPacket9 0x1de⟩,
      ⟨2, 4, extendPacket9 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
