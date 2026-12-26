import Levine.ChartWalshData.SignedPivot4_465Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket6 0x51, extendPacket6 0x5401⟩,
    ⟨extendPacket6 0x72, extendPacket6 0x6702⟩,
    ⟨extendPacket6 0xa4, extendPacket6 0x5c08⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x2510⟩,
    ⟨extendPacket6 0xe0, extendPacket6 0x2520⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x2440⟩], [
    ⟨16, [
      ⟨extendPacket6 0x35, extendPacket6 0x25, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x6c, extendPacket6 0x2c, extendPacket6 0x618⟩,
      ⟨extendPacket6 0x3d, extendPacket6 0x2d, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x2e, extendPacket6 0x6018⟩], [
      ⟨0, 1, extendPacket6 0x6600⟩,
      ⟨0, 3, extendPacket6 0x549⟩,
      ⟨0, 5, extendPacket6 0x45c2⟩,
      ⟨1, 2, extendPacket6 0x549⟩,
      ⟨1, 3, extendPacket6 0x2409⟩,
      ⟨1, 5, extendPacket6 0x4470⟩,
      ⟨2, 3, extendPacket6 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x41, extendPacket6 0x11, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x6a, extendPacket6 0x1a, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x35, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x6006⟩], [
      ⟨0, 1, extendPacket6 0x6530⟩,
      ⟨0, 2, extendPacket6 0x4803⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x549⟩,
      ⟨1, 2, extendPacket6 0x19b3⟩,
      ⟨1, 3, extendPacket6 0x2409⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0xc73⟩,
      ⟨2, 5, extendPacket6 0xdc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6, extendPacket6 0x36, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x3d, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x45, extendPacket6 0xc21⟩,
      ⟨extendPacket6 0x4c, extendPacket6 0x4c, extendPacket6 0x2a8⟩], [
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x1089⟩,
      ⟨0, 4, extendPacket6 0x4fb⟩,
      ⟨0, 5, extendPacket6 0x549⟩,
      ⟨0, 6, extendPacket6 0x4139⟩,
      ⟨1, 2, extendPacket6 0x1801⟩,
      ⟨1, 3, extendPacket6 0x330⟩,
      ⟨1, 4, extendPacket6 0x330⟩,
      ⟨1, 6, extendPacket6 0x4740⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x888⟩,
      ⟨3, 4, extendPacket6 0x1b2⟩,
      ⟨3, 5, extendPacket6 0x282⟩,
      ⟨3, 6, extendPacket6 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x36, extendPacket6 0x46, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x4d, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x3e, extendPacket6 0x4e, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x55, extendPacket6 0x528⟩], [
      ⟨0, 1, extendPacket6 0x4470⟩,
      ⟨0, 3, extendPacket6 0x1472⟩,
      ⟨0, 6, extendPacket6 0x45c2⟩,
      ⟨1, 2, extendPacket6 0x1801⟩,
      ⟨1, 3, extendPacket6 0xc73⟩,
      ⟨1, 6, extendPacket6 0x4740⟩,
      ⟨2, 4, extendPacket6 0x4fb⟩,
      ⟨3, 6, extendPacket6 0x330⟩,
      ⟨4, 6, extendPacket6 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2b, extendPacket6 0xb, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x33, extendPacket6 0x13, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x18, extendPacket6 0x7800⟩], [
      ⟨0, 1, extendPacket6 0x70f0⟩,
      ⟨0, 3, extendPacket6 0x1801⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨1, 3, extendPacket6 0x287a⟩,
      ⟨1, 4, extendPacket6 0x4fb⟩,
      ⟨2, 4, extendPacket6 0xc73⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8f, extendPacket6 0xf, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x3b, extendPacket6 0x1b, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x26, extendPacket6 0x140a⟩], [
      ⟨0, 1, extendPacket6 0x1472⟩,
      ⟨0, 2, extendPacket6 0x4fb⟩,
      ⟨0, 3, extendPacket6 0x1472⟩,
      ⟨0, 4, extendPacket6 0x4fb⟩,
      ⟨0, 5, extendPacket6 0x5002⟩,
      ⟨1, 2, extendPacket6 0x19b3⟩,
      ⟨1, 3, extendPacket6 0xc73⟩,
      ⟨1, 4, extendPacket6 0x1b2⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x4fb⟩,
      ⟨2, 5, extendPacket6 0x549⟩,
      ⟨3, 4, extendPacket6 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xd, extendPacket6 0x5d, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x2e, extendPacket6 0x5e, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x63, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x554b⟩,
      ⟨0, 2, extendPacket6 0x4fb⟩,
      ⟨0, 3, extendPacket6 0x549⟩,
      ⟨0, 4, extendPacket6 0x4fb⟩,
      ⟨0, 5, extendPacket6 0x549⟩,
      ⟨1, 2, extendPacket6 0x1fca⟩,
      ⟨1, 3, extendPacket6 0xf43⟩,
      ⟨1, 4, extendPacket6 0x7cb⟩,
      ⟨1, 5, extendPacket6 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x23, extendPacket6 0x3, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x8, extendPacket6 0x3300⟩], [
      ⟨0, 1, extendPacket6 0x37b0⟩,
      ⟨0, 3, extendPacket6 0x1472⟩,
      ⟨1, 3, extendPacket6 0x2739⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_465
