import Levine.ChartWalshData.SignedPivot4_470Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0xd1, extendPacket5 0x6401⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x6702⟩,
    ⟨extendPacket5 0xa4, extendPacket5 0x4848⟩,
    ⟨extendPacket5 0x88, extendPacket5 0x4f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x150⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x160⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x3000⟩], [
    ⟨16, [
      ⟨extendPacket5 0xa3, extendPacket5 0x3, extendPacket5 0x303⟩,
      ⟨extendPacket5 0xa4, extendPacket5 0x4, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x88, extendPacket5 0x8, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x91, extendPacket5 0x21, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0x4738⟩,
      ⟨0, 2, extendPacket5 0x487b⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x408b⟩,
      ⟨1, 3, extendPacket5 0x601⟩,
      ⟨1, 5, extendPacket5 0x549⟩,
      ⟨2, 3, extendPacket5 0x4803⟩,
      ⟨2, 5, extendPacket5 0x4803⟩,
      ⟨3, 5, extendPacket5 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x9f, extendPacket5 0x1f, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x81, extendPacket5 0x31, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x35, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x86, extendPacket5 0x36, extendPacket5 0x618⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x45, extendPacket5 0x2121⟩,
      ⟨extendPacket5 0x4c, extendPacket5 0x4c, extendPacket5 0x2a8⟩], [
      ⟨0, 2, extendPacket5 0x4c80⟩,
      ⟨0, 3, extendPacket5 0x4c80⟩,
      ⟨0, 4, extendPacket5 0x740b⟩,
      ⟨0, 5, extendPacket5 0x7473⟩,
      ⟨0, 6, extendPacket5 0x7473⟩,
      ⟨1, 2, extendPacket5 0x8f0⟩,
      ⟨1, 3, extendPacket5 0xbb8⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨1, 5, extendPacket5 0x330⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x4141⟩,
      ⟨2, 4, extendPacket5 0x408b⟩,
      ⟨2, 5, extendPacket5 0x40f3⟩,
      ⟨2, 6, extendPacket5 0x408b⟩,
      ⟨3, 4, extendPacket5 0x1b2⟩,
      ⟨3, 6, extendPacket5 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2b, extendPacket5 0xb, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x8f, extendPacket5 0xf, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x17, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x96, extendPacket5 0x26, extendPacket5 0xc12⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x39, extendPacket5 0x2d0⟩], [
      ⟨0, 1, extendPacket5 0x1b2⟩,
      ⟨0, 2, extendPacket5 0x40f3⟩,
      ⟨0, 3, extendPacket5 0x4d32⟩,
      ⟨0, 5, extendPacket5 0x78⟩,
      ⟨1, 2, extendPacket5 0xf43⟩,
      ⟨1, 3, extendPacket5 0xbb8⟩,
      ⟨1, 4, extendPacket5 0x1b2⟩,
      ⟨1, 5, extendPacket5 0x7b3⟩,
      ⟨2, 3, extendPacket5 0x4139⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨2, 5, extendPacket5 0x8f0⟩,
      ⟨3, 4, extendPacket5 0x1b2⟩,
      ⟨3, 5, extendPacket5 0x1b2⟩,
      ⟨4, 5, extendPacket5 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3b, extendPacket5 0x1b, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x32, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x42, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x9a, extendPacket5 0x4a, extendPacket5 0x8a2⟩], [
      ⟨0, 3, extendPacket5 0x4c80⟩,
      ⟨0, 4, extendPacket5 0x7088⟩,
      ⟨0, 5, extendPacket5 0x7088⟩,
      ⟨0, 6, extendPacket5 0x7088⟩,
      ⟨1, 2, extendPacket5 0x8f0⟩,
      ⟨1, 3, extendPacket5 0x93a⟩,
      ⟨1, 4, extendPacket5 0x330⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x348⟩,
      ⟨2, 4, extendPacket5 0x4803⟩,
      ⟨2, 6, extendPacket5 0x4803⟩,
      ⟨3, 4, extendPacket5 0x1b2⟩,
      ⟨3, 6, extendPacket5 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c, extendPacket5 0xc, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x32, extendPacket5 0x22, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x2e, extendPacket5 0x208a⟩], [
      ⟨0, 1, extendPacket5 0x4408⟩,
      ⟨0, 2, extendPacket5 0x7800⟩,
      ⟨0, 3, extendPacket5 0x3c08⟩,
      ⟨1, 2, extendPacket5 0x45ba⟩,
      ⟨1, 3, extendPacket5 0x1b2⟩,
      ⟨1, 5, extendPacket5 0x549⟩,
      ⟨2, 5, extendPacket5 0x1ca⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x98, extendPacket5 0x18, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x6c, extendPacket5 0x2c, extendPacket5 0x618⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x198⟩], [
      ⟨0, 1, extendPacket5 0x4408⟩,
      ⟨0, 3, extendPacket5 0x4408⟩,
      ⟨1, 2, extendPacket5 0x4fc8⟩,
      ⟨1, 3, extendPacket5 0xdb9⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨1, 5, extendPacket5 0x679⟩,
      ⟨2, 3, extendPacket5 0x40f3⟩,
      ⟨2, 4, extendPacket5 0x78⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩,
      ⟨4, 5, extendPacket5 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3c, extendPacket5 0x1c, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x35, extendPacket5 0x25, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x39, extendPacket5 0x49, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x4408⟩,
      ⟨0, 2, extendPacket5 0x7cfb⟩,
      ⟨0, 3, extendPacket5 0x388b⟩,
      ⟨0, 5, extendPacket5 0x740b⟩,
      ⟨0, 6, extendPacket5 0x740b⟩,
      ⟨1, 2, extendPacket5 0x4470⟩,
      ⟨1, 3, extendPacket5 0x531⟩,
      ⟨1, 4, extendPacket5 0x531⟩,
      ⟨1, 6, extendPacket5 0x549⟩,
      ⟨2, 3, extendPacket5 0x1ca⟩,
      ⟨2, 4, extendPacket5 0x78⟩,
      ⟨2, 5, extendPacket5 0x408b⟩,
      ⟨2, 6, extendPacket5 0x4141⟩,
      ⟨3, 4, extendPacket5 0x1b2⟩,
      ⟨3, 6, extendPacket5 0x1ca⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_470
