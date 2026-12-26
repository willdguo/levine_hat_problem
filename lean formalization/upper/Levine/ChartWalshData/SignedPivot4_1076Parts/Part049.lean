import Levine.ChartWalshData.SignedPivot4_1076Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_1076

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket8 0x31, extendPacket8 0x5501⟩,
    ⟨extendPacket8 0xf2, extendPacket8 0x7b02⟩,
    ⟨extendPacket8 0xa4, extendPacket8 0x6008⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x510⟩,
    ⟨extendPacket8 0x60, extendPacket8 0x540⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x1820⟩], [
    ⟨16, [
      ⟨extendPacket8 0x9, extendPacket8 0x79, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x24, extendPacket8 0x84, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x8d, extendPacket8 0x1089⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x95, extendPacket8 0x909⟩,
      ⟨extendPacket8 0xf1, extendPacket8 0xa1, extendPacket8 0x4830⟩,
      ⟨extendPacket8 0x3, extendPacket8 0xa3, extendPacket8 0x330⟩], [
      ⟨0, 1, extendPacket8 0xa20⟩,
      ⟨0, 2, extendPacket8 0x61d2⟩,
      ⟨0, 3, extendPacket8 0x1221⟩,
      ⟨0, 4, extendPacket8 0x1d3⟩,
      ⟨0, 5, extendPacket8 0x5028⟩,
      ⟨1, 3, extendPacket8 0xa20⟩,
      ⟨1, 4, extendPacket8 0x351⟩,
      ⟨1, 5, extendPacket8 0x3378⟩,
      ⟨1, 6, extendPacket8 0x2828⟩,
      ⟨1, 7, extendPacket8 0x2b79⟩,
      ⟨2, 3, extendPacket8 0x208a⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x282⟩,
      ⟨3, 7, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x21, extendPacket8 0x11, extendPacket8 0x505⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x19, extendPacket8 0x285⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x198⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x606⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x3e, extendPacket8 0x1e⟩], [
      ⟨0, 1, extendPacket8 0x780⟩,
      ⟨0, 2, extendPacket8 0x502⟩,
      ⟨0, 3, extendPacket8 0x1d3⟩,
      ⟨0, 5, extendPacket8 0x502⟩,
      ⟨1, 2, extendPacket8 0x351⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x2159⟩,
      ⟨2, 3, extendPacket8 0x1d3⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨4, 5, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x39, extendPacket8 0x9, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x2f, extendPacket8 0x2f, extendPacket8 0x1089⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x47, extendPacket8 0x4b00⟩,
      ⟨extendPacket8 0x11, extendPacket8 0x61, extendPacket8 0x1111⟩,
      ⟨extendPacket8 0x84, extendPacket8 0x64, extendPacket8 0x6018⟩], [
      ⟨0, 1, extendPacket8 0x37a9⟩,
      ⟨0, 2, extendPacket8 0x51fb⟩,
      ⟨0, 3, extendPacket8 0x1221⟩,
      ⟨0, 5, extendPacket8 0x4158⟩,
      ⟨0, 6, extendPacket8 0x10a3⟩,
      ⟨1, 2, extendPacket8 0x4b78⟩,
      ⟨1, 3, extendPacket8 0xef1⟩,
      ⟨1, 5, extendPacket8 0x2208⟩,
      ⟨1, 6, extendPacket8 0xa20⟩,
      ⟨2, 3, extendPacket8 0x208a⟩,
      ⟨2, 5, extendPacket8 0x1d3⟩,
      ⟨2, 6, extendPacket8 0x208a⟩,
      ⟨3, 5, extendPacket8 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x26, extendPacket8 0x56, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x2e, extendPacket8 0x5e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x69, extendPacket8 0x20c1⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x71, extendPacket8 0x1441⟩], [
      ⟨0, 1, extendPacket8 0x34f8⟩,
      ⟨0, 2, extendPacket8 0x1472⟩,
      ⟨0, 3, extendPacket8 0x1d3⟩,
      ⟨0, 4, extendPacket8 0x1d3⟩,
      ⟨0, 5, extendPacket8 0x502⟩,
      ⟨1, 3, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0x2159⟩,
      ⟨1, 5, extendPacket8 0x37a9⟩,
      ⟨1, 6, extendPacket8 0x780⟩,
      ⟨2, 3, extendPacket8 0x208a⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x351⟩,
      ⟨4, 6, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x31, extendPacket8 0x1, extendPacket8 0x5500⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x18, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x27, extendPacket8 0x27, extendPacket8 0x4b00⟩], [
      ⟨0, 1, extendPacket8 0x6ef0⟩,
      ⟨0, 2, extendPacket8 0x61d2⟩,
      ⟨0, 3, extendPacket8 0x1472⟩,
      ⟨0, 4, extendPacket8 0x1472⟩,
      ⟨0, 5, extendPacket8 0x5028⟩,
      ⟨1, 2, extendPacket8 0xa20⟩,
      ⟨1, 3, extendPacket8 0xa20⟩,
      ⟨1, 4, extendPacket8 0xa20⟩,
      ⟨1, 5, extendPacket8 0x1f81⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf, extendPacket8 0x4f, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x57, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x28, extendPacket8 0x68, extendPacket8 0x780⟩], [
      ⟨0, 1, extendPacket8 0x780⟩,
      ⟨0, 2, extendPacket8 0x502⟩,
      ⟨0, 3, extendPacket8 0x1d3⟩,
      ⟨0, 4, extendPacket8 0x1d3⟩,
      ⟨0, 5, extendPacket8 0x502⟩,
      ⟨1, 2, extendPacket8 0x351⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf5, extendPacket8 0x45, extendPacket8 0x3048⟩,
      ⟨extendPacket8 0x1f, extendPacket8 0x5f, extendPacket8 0x1441⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x85, extendPacket8 0x2409⟩], [
      ⟨0, 1, extendPacket8 0x1221⟩,
      ⟨0, 3, extendPacket8 0x1723⟩,
      ⟨0, 4, extendPacket8 0x15a1⟩,
      ⟨0, 6, extendPacket8 0x15a1⟩,
      ⟨0, 7, extendPacket8 0x4d1⟩,
      ⟨1, 6, extendPacket8 0x16f0⟩,
      ⟨2, 6, extendPacket8 0x208a⟩,
      ⟨2, 7, extendPacket8 0x208a⟩,
      ⟨3, 6, extendPacket8 0x351⟩,
      ⟨4, 6, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x8, extendPacket8 0x8, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x26, extendPacket8 0x1e00⟩], [
      ⟨0, 1, extendPacket8 0x1170⟩,
      ⟨0, 2, extendPacket8 0x1472⟩,
      ⟨0, 3, extendPacket8 0x1472⟩,
      ⟨0, 5, extendPacket8 0x502⟩,
      ⟨1, 2, extendPacket8 0xa20⟩,
      ⟨1, 3, extendPacket8 0xa20⟩,
      ⟨1, 5, extendPacket8 0x1f81⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1076
