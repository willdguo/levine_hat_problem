import Levine.ChartWalshData.SignedPivot4_4477Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_4477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x82, extendPacket2 0x7e02⟩,
    ⟨extendPacket2 0x94, extendPacket2 0x6008⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x1f04⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x140⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x620⟩,
    ⟨extendPacket2 0xf0, extendPacket2 0x1f10⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x21, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x29, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x32, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x41, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0xa0, extendPacket2 0x50, extendPacket2 0x924⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x55, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x5a, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x1221⟩,
      ⟨0, 4, extendPacket2 0x557f⟩,
      ⟨0, 6, extendPacket2 0x2b6⟩,
      ⟨1, 2, extendPacket2 0x6a21⟩,
      ⟨1, 3, extendPacket2 0x362⟩,
      ⟨1, 4, extendPacket2 0x2fc9⟩,
      ⟨1, 5, extendPacket2 0x2aaa⟩,
      ⟨1, 6, extendPacket2 0x208a⟩,
      ⟨2, 3, extendPacket2 0x362⟩,
      ⟨2, 4, extendPacket2 0x1d4⟩,
      ⟨3, 4, extendPacket2 0x215e⟩,
      ⟨3, 5, extendPacket2 0x362⟩,
      ⟨3, 6, extendPacket2 0x942⟩,
      ⟨4, 5, extendPacket2 0x2b6⟩,
      ⟨4, 6, extendPacket2 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x60, extendPacket2 0x60, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x74, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x7a, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x82, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x91, extendPacket2 0x1414⟩], [
      ⟨0, 2, extendPacket2 0x1420⟩,
      ⟨0, 3, extendPacket2 0x362⟩,
      ⟨0, 4, extendPacket2 0x443c⟩,
      ⟨0, 5, extendPacket2 0x1420⟩,
      ⟨0, 6, extendPacket2 0x1696⟩,
      ⟨0, 7, extendPacket2 0x15f4⟩,
      ⟨1, 2, extendPacket2 0x601⟩,
      ⟨1, 3, extendPacket2 0x208a⟩,
      ⟨1, 4, extendPacket2 0x415f⟩,
      ⟨1, 5, extendPacket2 0x208a⟩,
      ⟨1, 6, extendPacket2 0x208a⟩,
      ⟨1, 7, extendPacket2 0x215e⟩,
      ⟨2, 3, extendPacket2 0x23e8⟩,
      ⟨2, 5, extendPacket2 0x1d4⟩,
      ⟨2, 6, extendPacket2 0x2b6⟩,
      ⟨3, 4, extendPacket2 0x215e⟩,
      ⟨3, 6, extendPacket2 0x362⟩,
      ⟨4, 5, extendPacket2 0x1d4⟩,
      ⟨4, 6, extendPacket2 0x2b6⟩,
      ⟨4, 7, extendPacket2 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x12, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x2f, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x52, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x53, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x443c⟩,
      ⟨0, 2, extendPacket2 0x4b7⟩,
      ⟨0, 3, extendPacket2 0x408b⟩,
      ⟨0, 4, extendPacket2 0x563⟩,
      ⟨0, 5, extendPacket2 0x4b7⟩,
      ⟨0, 6, extendPacket2 0x601⟩,
      ⟨1, 2, extendPacket2 0x62b7⟩,
      ⟨1, 3, extendPacket2 0x275f⟩,
      ⟨1, 4, extendPacket2 0x6363⟩,
      ⟨1, 5, extendPacket2 0x2b6⟩,
      ⟨2, 3, extendPacket2 0x362⟩,
      ⟨3, 4, extendPacket2 0x362⟩,
      ⟨3, 5, extendPacket2 0x2b6⟩,
      ⟨4, 6, extendPacket2 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa5, extendPacket2 0x5, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x8, extendPacket2 0x6600⟩], [
      ⟨0, 1, extendPacket2 0x6897⟩,
      ⟨0, 2, extendPacket2 0x443c⟩,
      ⟨0, 3, extendPacket2 0x443c⟩,
      ⟨1, 2, extendPacket2 0x223c⟩,
      ⟨1, 3, extendPacket2 0x223c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b, extendPacket2 0x5b, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x5d, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x80, extendPacket2 0x70, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x72, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x6897⟩,
      ⟨0, 2, extendPacket2 0x7421⟩,
      ⟨0, 3, extendPacket2 0x1742⟩,
      ⟨0, 4, extendPacket2 0x1d4⟩,
      ⟨0, 5, extendPacket2 0x1420⟩,
      ⟨0, 6, extendPacket2 0x1696⟩,
      ⟨1, 2, extendPacket2 0x601⟩,
      ⟨1, 3, extendPacket2 0xf43⟩,
      ⟨1, 4, extendPacket2 0x223c⟩,
      ⟨1, 5, extendPacket2 0xf43⟩,
      ⟨1, 6, extendPacket2 0x1420⟩,
      ⟨2, 3, extendPacket2 0x362⟩,
      ⟨2, 4, extendPacket2 0x1d4⟩,
      ⟨3, 4, extendPacket2 0x223c⟩,
      ⟨4, 5, extendPacket2 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f, extendPacket2 0xf, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x27, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x28, extendPacket2 0x28, extendPacket2 0x4c80⟩], [
      ⟨0, 1, extendPacket2 0x6c20⟩,
      ⟨0, 2, extendPacket2 0x64b6⟩,
      ⟨0, 3, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x4b7⟩,
      ⟨1, 2, extendPacket2 0xa20⟩,
      ⟨1, 3, extendPacket2 0x896⟩,
      ⟨1, 5, extendPacket2 0x2b6⟩,
      ⟨2, 3, extendPacket2 0x2b6⟩,
      ⟨3, 5, extendPacket2 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x96, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x98, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x9a, extendPacket2 0x9a, extendPacket2 0x186⟩], [
      ⟨1, 2, extendPacket2 0x4b7⟩,
      ⟨1, 3, extendPacket2 0x4b7⟩,
      ⟨1, 4, extendPacket2 0x23e8⟩,
      ⟨2, 3, extendPacket2 0x362⟩,
      ⟨2, 4, extendPacket2 0x1d4⟩,
      ⟨3, 4, extendPacket2 0x223c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x25, extendPacket2 0x75, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x7d, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x6600⟩,
      ⟨0, 2, extendPacket2 0x64b6⟩,
      ⟨0, 3, extendPacket2 0x563⟩,
      ⟨0, 4, extendPacket2 0x45e8⟩,
      ⟨0, 6, extendPacket2 0x1696⟩,
      ⟨1, 2, extendPacket2 0x6600⟩,
      ⟨1, 3, extendPacket2 0x243d⟩,
      ⟨1, 4, extendPacket2 0x6600⟩,
      ⟨1, 6, extendPacket2 0x1e00⟩,
      ⟨2, 3, extendPacket2 0x223c⟩,
      ⟨3, 4, extendPacket2 0x223c⟩,
      ⟨3, 6, extendPacket2 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4477
