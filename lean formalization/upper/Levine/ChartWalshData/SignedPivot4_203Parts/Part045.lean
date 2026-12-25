import Levine.ChartWalshData.SignedPivot4_203Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0xb1, extendPacket7 0x3141⟩,
    ⟨extendPacket7 0xd2, extendPacket7 0x302⟩,
    ⟨extendPacket7 0x64, extendPacket7 0x7908⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x1b80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x10⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x160⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x6400⟩], [
    ⟨16, [
      ⟨extendPacket7 0xd5, extendPacket7 0x5, extendPacket7 0x4848⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x410a⟩,
      ⟨extendPacket7 0x37, extendPacket7 0x37, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x39, extendPacket7 0xa41⟩], [
      ⟨0, 1, extendPacket7 0x1ab⟩,
      ⟨0, 2, extendPacket7 0x4469⟩,
      ⟨0, 3, extendPacket7 0x61⟩,
      ⟨0, 4, extendPacket7 0x1ca⟩,
      ⟨0, 5, extendPacket7 0x1ca⟩,
      ⟨1, 2, extendPacket7 0x4fa9⟩,
      ⟨1, 3, extendPacket7 0xa0a⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x4d2b⟩,
      ⟨2, 4, extendPacket7 0x923⟩,
      ⟨2, 5, extendPacket7 0x4d2b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x88, extendPacket7 0x8, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x23, extendPacket7 0x43, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x44, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x3602⟩,
      ⟨0, 3, extendPacket7 0x3602⟩,
      ⟨0, 4, extendPacket7 0x25a2⟩,
      ⟨0, 5, extendPacket7 0x25a2⟩,
      ⟨0, 6, extendPacket7 0x25a2⟩,
      ⟨1, 2, extendPacket7 0x1ab⟩,
      ⟨1, 3, extendPacket7 0x1ab⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨1, 6, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1ab⟩,
      ⟨2, 6, extendPacket7 0x19aa⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x34, extendPacket7 0x54, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x5a, extendPacket7 0x942⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x1221⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x1143⟩,
      ⟨0, 2, extendPacket7 0x923⟩,
      ⟨0, 3, extendPacket7 0x1801⟩,
      ⟨0, 4, extendPacket7 0x1ab⟩,
      ⟨0, 5, extendPacket7 0x1ab⟩,
      ⟨0, 6, extendPacket7 0x1122⟩,
      ⟨1, 2, extendPacket7 0x13a0⟩,
      ⟨1, 3, extendPacket7 0xa0a⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x923⟩,
      ⟨2, 6, extendPacket7 0x1143⟩,
      ⟨3, 6, extendPacket7 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x64, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0x3a, extendPacket7 0x6a, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0x6d, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x73, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x1143⟩,
      ⟨0, 2, extendPacket7 0x554b⟩,
      ⟨0, 3, extendPacket7 0x1143⟩,
      ⟨0, 4, extendPacket7 0x1ab⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0xa0a⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 6, extendPacket7 0x61⟩,
      ⟨2, 3, extendPacket7 0x4408⟩,
      ⟨2, 6, extendPacket7 0x61⟩,
      ⟨3, 6, extendPacket7 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3e, extendPacket7 0xe, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x17, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x29, extendPacket7 0x19, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x25c3⟩,
      ⟨0, 2, extendPacket7 0x2d4b⟩,
      ⟨0, 3, extendPacket7 0x8e9⟩,
      ⟨0, 4, extendPacket7 0x25a2⟩,
      ⟨1, 3, extendPacket7 0x1ab⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x27, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x25c3⟩,
      ⟨0, 2, extendPacket7 0x2d4b⟩,
      ⟨0, 3, extendPacket7 0x8e9⟩,
      ⟨0, 4, extendPacket7 0x25a2⟩,
      ⟨0, 5, extendPacket7 0x25a2⟩,
      ⟨1, 3, extendPacket7 0x1ab⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x1ab⟩,
      ⟨2, 4, extendPacket7 0x1ab⟩,
      ⟨2, 5, extendPacket7 0x1ab⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1a, extendPacket7 0x4a, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x1221⟩,
      ⟨extendPacket7 0x33, extendPacket7 0x53, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x1143⟩,
      ⟨0, 2, extendPacket7 0x1801⟩,
      ⟨0, 3, extendPacket7 0x923⟩,
      ⟨0, 4, extendPacket7 0x1ab⟩,
      ⟨0, 6, extendPacket7 0x1122⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0xa0a⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 6, extendPacket7 0x61⟩,
      ⟨2, 6, extendPacket7 0x1122⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x9, extendPacket7 0xa41⟩], [
      ⟨0, 1, extendPacket7 0x61⟩,
      ⟨0, 2, extendPacket7 0x61⟩,
      ⟨0, 3, extendPacket7 0x61⟩,
      ⟨1, 2, extendPacket7 0xba1⟩,
      ⟨1, 3, extendPacket7 0x329⟩,
      ⟨2, 3, extendPacket7 0x923⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_203
