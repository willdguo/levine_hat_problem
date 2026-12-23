import Levine.ChartWalshData.SignedPivot4_412Parts.Part025

namespace Levine.ChartWalshPrice.SignedPivot4_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0xd1, extendPacket3 0x7001⟩,
    ⟨extendPacket3 0xf2, extendPacket3 0x4302⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x7908⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x2410⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x140⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x2420⟩], [
    ⟨16, [
      ⟨extendPacket3 0x47, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x86, extendPacket3 0x16, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x8e, extendPacket3 0x1e, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x35, extendPacket3 0x25, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x26, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x88, extendPacket3 0x28, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x41, extendPacket3 0x31, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x49, extendPacket3 0x39, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x1143⟩,
      ⟨0, 2, extendPacket3 0x61f8⟩,
      ⟨0, 3, extendPacket3 0x740b⟩,
      ⟨0, 4, extendPacket3 0x6032⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨1, 2, extendPacket3 0x1b49⟩,
      ⟨1, 3, extendPacket3 0x4cb3⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa5, extendPacket3 0x15, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x51, extendPacket3 0x21, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x3d, extendPacket3 0x2d, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x35, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x36, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x3d, extendPacket3 0x285⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x3e, extendPacket3 0x1e⟩], [
      ⟨0, 2, extendPacket3 0x49c9⟩,
      ⟨0, 3, extendPacket3 0x7171⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x20b9⟩,
      ⟨1, 2, extendPacket3 0x1b49⟩,
      ⟨1, 3, extendPacket3 0x57a⟩,
      ⟨1, 4, extendPacket3 0x348⟩,
      ⟨1, 5, extendPacket3 0x4b0⟩,
      ⟨2, 3, extendPacket3 0x348⟩,
      ⟨2, 5, extendPacket3 0xc38⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x2173⟩,
      ⟨4, 5, extendPacket3 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb5, extendPacket3 0x5, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x13, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x18, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x2e, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x1143⟩,
      ⟨0, 2, extendPacket3 0x29fb⟩,
      ⟨0, 3, extendPacket3 0x354a⟩,
      ⟨0, 4, extendPacket3 0x20b9⟩,
      ⟨0, 5, extendPacket3 0x6482⟩,
      ⟨1, 2, extendPacket3 0x1ca⟩,
      ⟨1, 3, extendPacket3 0x1ca⟩,
      ⟨1, 4, extendPacket3 0x1ca⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x942⟩,
      ⟨2, 5, extendPacket3 0x1ca⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23, extendPacket3 0x3, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x8, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0xb, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 3, extendPacket3 0x45f1⟩,
      ⟨1, 2, extendPacket3 0x1801⟩,
      ⟨1, 3, extendPacket3 0x4ffb⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x47, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x48, extendPacket3 0x48, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x4c, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x51c8⟩,
      ⟨0, 2, extendPacket3 0x888⟩,
      ⟨0, 6, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x5a08⟩,
      ⟨1, 3, extendPacket3 0x4141⟩,
      ⟨1, 6, extendPacket3 0x348⟩,
      ⟨2, 3, extendPacket3 0xeba⟩,
      ⟨3, 6, extendPacket3 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0x4f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x57, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x5c, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x51c8⟩,
      ⟨0, 2, extendPacket3 0x1ca⟩,
      ⟨0, 3, extendPacket3 0x45f1⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨0, 6, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x1b49⟩,
      ⟨1, 3, extendPacket3 0x4cb3⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x348⟩,
      ⟨2, 3, extendPacket3 0x348⟩,
      ⟨3, 4, extendPacket3 0x4b0⟩,
      ⟨3, 6, extendPacket3 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4f, extendPacket3 0xf, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x3b, extendPacket3 0x1b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x51c8⟩,
      ⟨0, 2, extendPacket3 0x4141⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x5002⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x4b0⟩,
      ⟨3, 4, extendPacket3 0x4b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_412
