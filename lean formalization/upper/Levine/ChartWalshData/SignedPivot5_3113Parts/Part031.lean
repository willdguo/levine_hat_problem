import Levine.ChartWalshData.SignedPivot5_3113Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot5_3113

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x95], 8, ![
    ⟨extendPacket4 0x122, extendPacket4 0x6202⟩,
    ⟨extendPacket4 0x151, extendPacket4 0x5041⟩,
    ⟨extendPacket4 0x148, extendPacket4 0x7a80⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x44⟩,
    ⟨extendPacket4 0x134, extendPacket4 0x7c08⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x420⟩,
    ⟨extendPacket4 0x190, extendPacket4 0x610⟩,
    ⟨extendPacket4 0x140, extendPacket4 0x500⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2d, extendPacket4 0x36, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x38, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x145, extendPacket4 0x3a, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xce, extendPacket4 0x55, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x82, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x89, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x10cc⟩,
      ⟨0, 2, extendPacket4 0x7a92⟩,
      ⟨0, 3, extendPacket4 0x62d6⟩,
      ⟨0, 4, extendPacket4 0x4d3b⟩,
      ⟨0, 5, extendPacket4 0x2218⟩,
      ⟨0, 6, extendPacket4 0x208a⟩,
      ⟨0, 7, extendPacket4 0x292⟩,
      ⟨1, 2, extendPacket4 0x292⟩,
      ⟨1, 3, extendPacket4 0x45⟩,
      ⟨1, 4, extendPacket4 0x408b⟩,
      ⟨1, 5, extendPacket4 0x15b1⟩,
      ⟨1, 7, extendPacket4 0x1089⟩,
      ⟨2, 4, extendPacket4 0x121b⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x57d⟩,
      ⟨3, 5, extendPacket4 0x45⟩,
      ⟨3, 7, extendPacket4 0x45⟩,
      ⟨4, 5, extendPacket4 0x888⟩,
      ⟨4, 6, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x148, extendPacket4 0x4, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x6, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x102, extendPacket4 0x9, extendPacket4 0x2244⟩,
      ⟨extendPacket4 0x171, extendPacket4 0xa, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x2218⟩,
      ⟨0, 2, extendPacket4 0x2218⟩,
      ⟨0, 3, extendPacket4 0x225d⟩,
      ⟨1, 2, extendPacket4 0x52d5⟩,
      ⟨1, 3, extendPacket4 0x5047⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4a, extendPacket4 0xd, extendPacket4 0x8c4⟩,
      ⟨extendPacket4 0x39, extendPacket4 0xe, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x11, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x17, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x2d7⟩,
      ⟨0, 2, extendPacket4 0x292⟩,
      ⟨0, 3, extendPacket4 0x45⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x45⟩,
      ⟨1, 4, extendPacket4 0x8cd⟩,
      ⟨2, 3, extendPacket4 0xa1a⟩,
      ⟨2, 4, extendPacket4 0xa1a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x147, extendPacket4 0x13, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x36, extendPacket4 0x19, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x1a, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x10d, extendPacket4 0x1e, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x4219⟩,
      ⟨0, 2, extendPacket4 0x1801⟩,
      ⟨0, 4, extendPacket4 0x538⟩,
      ⟨1, 2, extendPacket4 0x5047⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0xdb0⟩,
      ⟨2, 3, extendPacket4 0xa5f⟩,
      ⟨3, 4, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x22, extendPacket4 0x21, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x2f, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x30, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x17c, extendPacket4 0x34, extendPacket4 0x2a8⟩], [
      ⟨0, 1, extendPacket4 0x5290⟩,
      ⟨0, 2, extendPacket4 0x5290⟩,
      ⟨0, 3, extendPacket4 0x4219⟩,
      ⟨0, 4, extendPacket4 0x2a90⟩,
      ⟨1, 2, extendPacket4 0x292⟩,
      ⟨1, 4, extendPacket4 0xdb0⟩,
      ⟨2, 3, extendPacket4 0x292⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x538⟩,
      ⟨3, 4, extendPacket4 0xdb0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f, extendPacket4 0x1f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x24, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x3b, extendPacket4 0x27, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x7088⟩,
      ⟨0, 3, extendPacket4 0x208a⟩,
      ⟨0, 4, extendPacket4 0x2802⟩,
      ⟨0, 5, extendPacket4 0x208a⟩,
      ⟨1, 3, extendPacket4 0x1089⟩,
      ⟨1, 4, extendPacket4 0x1801⟩,
      ⟨1, 5, extendPacket4 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2, extendPacket4 0x29, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x14a, extendPacket4 0x2d, extendPacket4 0x66⟩], [
      ⟨0, 2, extendPacket4 0x4803⟩,
      ⟨0, 4, extendPacket4 0x4a91⟩,
      ⟨1, 2, extendPacket4 0x5002⟩,
      ⟨1, 4, extendPacket4 0x5002⟩,
      ⟨2, 3, extendPacket4 0x45⟩,
      ⟨2, 4, extendPacket4 0x1723⟩,
      ⟨2, 5, extendPacket4 0x538⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47, extendPacket4 0x33, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x10f, extendPacket4 0x37, extendPacket4 0x4b⟩], [
      ⟨0, 2, extendPacket4 0x4803⟩,
      ⟨0, 4, extendPacket4 0x4a91⟩,
      ⟨1, 2, extendPacket4 0x5047⟩,
      ⟨1, 4, extendPacket4 0x5002⟩,
      ⟨2, 4, extendPacket4 0x121b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3113
