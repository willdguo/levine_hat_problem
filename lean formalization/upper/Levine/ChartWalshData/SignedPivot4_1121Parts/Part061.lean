import Levine.ChartWalshData.SignedPivot4_1121Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 8 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 8 0 [0x4f], 7, ![
    ⟨extendPacket11 0x39, extendPacket11 0x2a81⟩,
    ⟨extendPacket11 0xf2, extendPacket11 0x6902⟩,
    ⟨extendPacket11 0x64, extendPacket11 0x7d08⟩,
    ⟨extendPacket11 0x10, extendPacket11 0x4⟩,
    ⟨extendPacket11 0x80, extendPacket11 0xa10⟩,
    ⟨extendPacket11 0x48, extendPacket11 0x7aa0⟩,
    ⟨extendPacket11 0xa0, extendPacket11 0xa40⟩], [
    ⟨8, [
      ⟨extendPacket11 0x96, extendPacket11 0x6, extendPacket11 0x140a⟩,
      ⟨extendPacket11 0x29, extendPacket11 0x9, extendPacket11 0x285⟩,
      ⟨extendPacket11 0x16, extendPacket11 0x16, extendPacket11 0xa0a⟩,
      ⟨extendPacket11 0xa9, extendPacket11 0x19, extendPacket11 0x2094⟩,
      ⟨extendPacket11 0x6, extendPacket11 0x1e, extendPacket11 0x1e⟩,
      ⟨extendPacket11 0x15, extendPacket11 0x25, extendPacket11 0xc21⟩,
      ⟨extendPacket11 0x61, extendPacket11 0x29, extendPacket11 0x5005⟩,
      ⟨extendPacket11 0x5, extendPacket11 0x2d, extendPacket11 0x2d⟩,
      ⟨extendPacket11 0xe2, extendPacket11 0xa, extendPacket11 0x6006⟩], [
      ⟨0, 1, extendPacket11 0x6ba0⟩,
      ⟨0, 2, extendPacket11 0xdd8⟩,
      ⟨0, 3, extendPacket11 0xaab⟩,
      ⟨0, 4, extendPacket11 0x2d0⟩,
      ⟨0, 5, extendPacket11 0x1853⟩,
      ⟨1, 2, extendPacket11 0x1c5b⟩,
      ⟨1, 3, extendPacket11 0x971⟩,
      ⟨1, 4, extendPacket11 0x2850⟩,
      ⟨1, 5, extendPacket11 0x4181⟩,
      ⟨2, 3, extendPacket11 0x1122⟩,
      ⟨2, 4, extendPacket11 0x271⟩,
      ⟨2, 5, extendPacket11 0x158b⟩,
      ⟨3, 5, extendPacket11 0xa1⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x2f, extendPacket11 0x17, extendPacket11 0x483⟩,
      ⟨extendPacket11 0x2c, extendPacket11 0x24, extendPacket11 0x780⟩,
      ⟨extendPacket11 0xcb, extendPacket11 0x3, extendPacket11 0x303⟩], [
      ⟨0, 1, extendPacket11 0x2d0⟩,
      ⟨0, 2, extendPacket11 0x773⟩,
      ⟨0, 4, extendPacket11 0xa1⟩,
      ⟨0, 5, extendPacket11 0x2d0⟩,
      ⟨1, 2, extendPacket11 0x502⟩,
      ⟨1, 4, extendPacket11 0x10a⟩,
      ⟨2, 4, extendPacket11 0x502⟩,
      ⟨2, 5, extendPacket11 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x2a, extendPacket11 0x3a, extendPacket11 0x1122⟩,
      ⟨extendPacket11 0x13, extendPacket11 0x3b, extendPacket11 0x33⟩,
      ⟨extendPacket11 0xcd, extendPacket11 0x1d, extendPacket11 0x1111⟩], [
      ⟨0, 1, extendPacket11 0x1ab⟩,
      ⟨0, 2, extendPacket11 0x1a83⟩,
      ⟨0, 4, extendPacket11 0x2a80⟩,
      ⟨0, 5, extendPacket11 0x271⟩,
      ⟨1, 2, extendPacket11 0x971⟩,
      ⟨1, 4, extendPacket11 0x2850⟩,
      ⟨1, 5, extendPacket11 0x1089⟩,
      ⟨2, 4, extendPacket11 0x271⟩,
      ⟨2, 5, extendPacket11 0x1183⟩,
      ⟨4, 5, extendPacket11 0x2d0⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x3, extendPacket11 0x33, extendPacket11 0x3300⟩,
      ⟨extendPacket11 0xe4, extendPacket11 0x14, extendPacket11 0x3300⟩], [
      ⟨0, 1, extendPacket11 0x2a80⟩,
      ⟨0, 2, extendPacket11 0x3ba2⟩,
      ⟨0, 5, extendPacket11 0x225a⟩,
      ⟨1, 2, extendPacket11 0x971⟩,
      ⟨1, 5, extendPacket11 0x1089⟩,
      ⟨2, 5, extendPacket11 0x1183⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
