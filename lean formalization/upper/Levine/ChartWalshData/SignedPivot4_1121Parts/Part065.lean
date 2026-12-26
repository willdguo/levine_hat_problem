import Levine.ChartWalshData.SignedPivot4_1121Parts.Part064

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket12 := widen 8 0 0

def packet12 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket12 0x31, extendPacket12 0x5501⟩,
    ⟨extendPacket12 0xf2, extendPacket12 0x6902⟩,
    ⟨extendPacket12 0x64, extendPacket12 0x7d08⟩,
    ⟨extendPacket12 0x8, extendPacket12 0x7f80⟩,
    ⟨extendPacket12 0x10, extendPacket12 0x4⟩,
    ⟨extendPacket12 0x80, extendPacket12 0xa10⟩,
    ⟨extendPacket12 0x40, extendPacket12 0x520⟩,
    ⟨extendPacket12 0xa0, extendPacket12 0xa40⟩], [
    ⟨16, [
      ⟨extendPacket12 0x31, extendPacket12 0x1, extendPacket12 0x5500⟩,
      ⟨extendPacket12 0x21, extendPacket12 0x11, extendPacket12 0x505⟩,
      ⟨extendPacket12 0x29, extendPacket12 0x19, extendPacket12 0x285⟩,
      ⟨extendPacket12 0x16, extendPacket12 0x26, extendPacket12 0x1212⟩,
      ⟨extendPacket12 0x1e, extendPacket12 0x2e, extendPacket12 0x4092⟩,
      ⟨extendPacket12 0x5, extendPacket12 0x55, extendPacket12 0x2d⟩,
      ⟨extendPacket12 0xd, extendPacket12 0x5d, extendPacket12 0x2d⟩], [
      ⟨0, 1, extendPacket12 0x5500⟩,
      ⟨0, 2, extendPacket12 0x5002⟩,
      ⟨0, 3, extendPacket12 0x43f0⟩,
      ⟨0, 4, extendPacket12 0x502⟩,
      ⟨0, 5, extendPacket12 0x5002⟩,
      ⟨1, 2, extendPacket12 0x971⟩,
      ⟨1, 3, extendPacket12 0x1ab⟩,
      ⟨1, 5, extendPacket12 0xba1⟩,
      ⟨1, 6, extendPacket12 0xdd8⟩,
      ⟨2, 3, extendPacket12 0x1ab⟩,
      ⟨2, 5, extendPacket12 0xba1⟩,
      ⟨3, 4, extendPacket12 0x2d0⟩,
      ⟨3, 5, extendPacket12 0x2d0⟩,
      ⟨3, 6, extendPacket12 0x971⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x39, extendPacket12 0x9, extendPacket12 0x2a80⟩,
      ⟨extendPacket12 0x86, extendPacket12 0x16, extendPacket12 0x140a⟩,
      ⟨extendPacket12 0x6, extendPacket12 0x36, extendPacket12 0x1e00⟩,
      ⟨extendPacket12 0xe, extendPacket12 0x3e, extendPacket12 0x198⟩,
      ⟨extendPacket12 0x22, extendPacket12 0x72, extendPacket12 0x2222⟩,
      ⟨extendPacket12 0x13, extendPacket12 0x73, extendPacket12 0x330⟩], [
      ⟨0, 1, extendPacket12 0x2850⟩,
      ⟨0, 3, extendPacket12 0x2d0⟩,
      ⟨0, 5, extendPacket12 0x16f0⟩,
      ⟨0, 6, extendPacket12 0x4120⟩,
      ⟨1, 2, extendPacket12 0xc73⟩,
      ⟨1, 3, extendPacket12 0x2cf9⟩,
      ⟨1, 4, extendPacket12 0x2850⟩,
      ⟨1, 5, extendPacket12 0x2b2b⟩,
      ⟨1, 6, extendPacket12 0x68db⟩,
      ⟨2, 3, extendPacket12 0x1ab⟩,
      ⟨2, 5, extendPacket12 0x37b⟩,
      ⟨3, 4, extendPacket12 0x2d0⟩,
      ⟨3, 5, extendPacket12 0x2d0⟩,
      ⟨3, 6, extendPacket12 0xa0a⟩,
      ⟨5, 6, extendPacket12 0x2d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x96, extendPacket12 0x6, extendPacket12 0x140a⟩,
      ⟨extendPacket12 0x8, extendPacket12 0x8, extendPacket12 0x1e00⟩,
      ⟨extendPacket12 0x27, extendPacket12 0x27, extendPacket12 0x303⟩,
      ⟨extendPacket12 0x24, extendPacket12 0x44, extendPacket12 0x2828⟩,
      ⟨extendPacket12 0x15, extendPacket12 0x45, extendPacket12 0x2121⟩], [
      ⟨0, 1, extendPacket12 0x3ddb⟩,
      ⟨0, 2, extendPacket12 0x1420⟩,
      ⟨0, 3, extendPacket12 0x1e2a⟩,
      ⟨0, 5, extendPacket12 0x1ab⟩,
      ⟨0, 6, extendPacket12 0x1ab⟩,
      ⟨1, 2, extendPacket12 0x4a9⟩,
      ⟨1, 3, extendPacket12 0x679⟩,
      ⟨1, 5, extendPacket12 0x1ab⟩,
      ⟨2, 5, extendPacket12 0xba1⟩,
      ⟨2, 6, extendPacket12 0x8da⟩,
      ⟨3, 5, extendPacket12 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0xa7, extendPacket12 0x7, extendPacket12 0x410a⟩,
      ⟨extendPacket12 0x18, extendPacket12 0x18, extendPacket12 0x780⟩,
      ⟨extendPacket12 0x2f, extendPacket12 0x2f, extendPacket12 0x483⟩,
      ⟨extendPacket12 0x2c, extendPacket12 0x4c, extendPacket12 0x2a8⟩,
      ⟨extendPacket12 0x1d, extendPacket12 0x4d, extendPacket12 0x40a1⟩], [
      ⟨0, 1, extendPacket12 0x4851⟩,
      ⟨0, 2, extendPacket12 0xdd8⟩,
      ⟨0, 3, extendPacket12 0x4120⟩,
      ⟨0, 4, extendPacket12 0x502⟩,
      ⟨0, 5, extendPacket12 0x4a9⟩,
      ⟨0, 6, extendPacket12 0x1ab⟩,
      ⟨1, 2, extendPacket12 0xdd8⟩,
      ⟨1, 3, extendPacket12 0x7d2⟩,
      ⟨1, 5, extendPacket12 0xa0a⟩,
      ⟨1, 6, extendPacket12 0x4589⟩,
      ⟨2, 3, extendPacket12 0x1ab⟩,
      ⟨2, 5, extendPacket12 0xba1⟩,
      ⟨2, 6, extendPacket12 0x8da⟩,
      ⟨3, 4, extendPacket12 0x2d0⟩,
      ⟨3, 5, extendPacket12 0x1ab⟩,
      ⟨3, 6, extendPacket12 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x7, extendPacket12 0x87, extendPacket12 0x303⟩,
      ⟨extendPacket12 0x12, extendPacket12 0xc2, extendPacket12 0x2222⟩,
      ⟨extendPacket12 0x23, extendPacket12 0xc3, extendPacket12 0x2121⟩], [
      ⟨0, 1, extendPacket12 0x208a⟩,
      ⟨0, 2, extendPacket12 0x971⟩,
      ⟨0, 3, extendPacket12 0xa0a⟩,
      ⟨0, 6, extendPacket12 0x1ab⟩,
      ⟨1, 2, extendPacket12 0xc73⟩,
      ⟨1, 3, extendPacket12 0x679⟩,
      ⟨1, 5, extendPacket12 0xba1⟩,
      ⟨1, 6, extendPacket12 0x8da⟩,
      ⟨2, 5, extendPacket12 0xba1⟩,
      ⟨3, 6, extendPacket12 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x17, extendPacket12 0x97, extendPacket12 0x4803⟩,
      ⟨extendPacket12 0x1a, extendPacket12 0xca, extendPacket12 0x8a2⟩,
      ⟨extendPacket12 0x2b, extendPacket12 0xcb, extendPacket12 0x40a1⟩], [
      ⟨0, 1, extendPacket12 0x502⟩,
      ⟨0, 2, extendPacket12 0x4851⟩,
      ⟨0, 3, extendPacket12 0x408b⟩,
      ⟨0, 4, extendPacket12 0x408b⟩,
      ⟨0, 6, extendPacket12 0x1ab⟩,
      ⟨1, 2, extendPacket12 0xc73⟩,
      ⟨1, 3, extendPacket12 0xc73⟩,
      ⟨1, 4, extendPacket12 0x8da⟩,
      ⟨1, 6, extendPacket12 0x4d53⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x3, extendPacket12 0x63, extendPacket12 0x33⟩,
      ⟨extendPacket12 0xb, extendPacket12 0x6b, extendPacket12 0x33⟩], [
      ⟨0, 1, extendPacket12 0xdd8⟩,
      ⟨0, 3, extendPacket12 0x971⟩,
      ⟨1, 3, extendPacket12 0xa0a⟩,
      ⟨1, 5, extendPacket12 0xba1⟩,
      ⟨1, 6, extendPacket12 0xdd8⟩,
      ⟨3, 5, extendPacket12 0x971⟩,
      ⟨3, 6, extendPacket12 0x971⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x2a, extendPacket12 0x7a, extendPacket12 0x8a2⟩,
      ⟨extendPacket12 0x1b, extendPacket12 0x7b, extendPacket12 0x8a2⟩], [
      ⟨0, 1, extendPacket12 0x502⟩,
      ⟨0, 3, extendPacket12 0x8da⟩,
      ⟨0, 6, extendPacket12 0x4120⟩,
      ⟨1, 6, extendPacket12 0x4589⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
