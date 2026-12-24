import Levine.ChartWalshData.SignedPivot5_286Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 5 286 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 286 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 5 286 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 9 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 9 0 [0x1f6], 8, ![
    ⟨extendPacket7 0xf1, extendPacket7 0x5401⟩,
    ⟨extendPacket7 0x152, extendPacket7 0x4202⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x110, extendPacket7 0x2404⟩,
    ⟨extendPacket7 0x164, extendPacket7 0x5c08⟩,
    ⟨extendPacket7 0x120, extendPacket7 0x2410⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x140⟩,
    ⟨extendPacket7 0x180, extendPacket7 0x2520⟩], [
    ⟨16, [
      ⟨extendPacket7 0x126, extendPacket7 0x1a, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x8d, extendPacket7 0x1d, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x83, extendPacket7 0x23, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x128, extendPacket7 0x24, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x38, extendPacket7 0x2c, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x408b⟩,
      ⟨0, 2, extendPacket7 0xc35⟩,
      ⟨0, 3, extendPacket7 0x603f⟩,
      ⟨0, 4, extendPacket7 0xc35⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 2, extendPacket7 0x283c⟩,
      ⟨1, 3, extendPacket7 0x4436⟩,
      ⟨1, 4, extendPacket7 0x4436⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x29dc⟩,
      ⟨2, 4, extendPacket7 0xc35⟩,
      ⟨2, 5, extendPacket7 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x192, extendPacket7 0x42, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x82, extendPacket7 0x4a, extendPacket7 0x606⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x57, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x69, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x84, extendPacket7 0x70, extendPacket7 0x6018⟩], [
      ⟨0, 1, extendPacket7 0x4bd⟩,
      ⟨0, 2, extendPacket7 0x55d⟩,
      ⟨0, 3, extendPacket7 0x603f⟩,
      ⟨0, 4, extendPacket7 0x4bd⟩,
      ⟨0, 5, extendPacket7 0x4bd⟩,
      ⟨0, 6, extendPacket7 0x1e0⟩,
      ⟨1, 2, extendPacket7 0x2154⟩,
      ⟨1, 3, extendPacket7 0x4436⟩,
      ⟨1, 4, extendPacket7 0x4209⟩,
      ⟨1, 5, extendPacket7 0x4209⟩,
      ⟨1, 6, extendPacket7 0x1e0⟩,
      ⟨2, 3, extendPacket7 0x362⟩,
      ⟨2, 4, extendPacket7 0x63f⟩,
      ⟨2, 5, extendPacket7 0x276b⟩,
      ⟨3, 5, extendPacket7 0x4bd⟩,
      ⟨3, 6, extendPacket7 0x1e0⟩,
      ⟨4, 5, extendPacket7 0x4bd⟩,
      ⟨5, 6, extendPacket7 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x45, extendPacket7 0x59, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x4d, extendPacket7 0x5d, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x127, extendPacket7 0x73, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x8c, extendPacket7 0x74, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x12f, extendPacket7 0x77, extendPacket7 0x4b⟩], [
      ⟨0, 2, extendPacket7 0x29dc⟩,
      ⟨0, 4, extendPacket7 0x888⟩,
      ⟨0, 5, extendPacket7 0x6482⟩,
      ⟨0, 6, extendPacket7 0x1e0⟩,
      ⟨1, 2, extendPacket7 0x63f⟩,
      ⟨1, 4, extendPacket7 0x4bd⟩,
      ⟨1, 5, extendPacket7 0x4209⟩,
      ⟨1, 6, extendPacket7 0x1e0⟩,
      ⟨2, 3, extendPacket7 0x7df⟩,
      ⟨2, 5, extendPacket7 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xc7, extendPacket7 0x13, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0xcf, extendPacket7 0x17, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x85, extendPacket7 0x19, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0x12e, extendPacket7 0x1e, extendPacket7 0x408c⟩], [
      ⟨0, 1, extendPacket7 0x4209⟩,
      ⟨0, 2, extendPacket7 0x2abe⟩,
      ⟨0, 3, extendPacket7 0x603f⟩,
      ⟨0, 4, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x6c0a⟩,
      ⟨1, 3, extendPacket7 0x4bd⟩,
      ⟨2, 3, extendPacket7 0x20b4⟩,
      ⟨3, 4, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x42, extendPacket7 0xa, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x4a, extendPacket7 0xe, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0x16, extendPacket7 0x6180⟩], [
      ⟨1, 2, extendPacket7 0x4436⟩,
      ⟨1, 3, extendPacket7 0x4209⟩,
      ⟨1, 4, extendPacket7 0x46b4⟩,
      ⟨2, 3, extendPacket7 0x23d6⟩,
      ⟨2, 4, extendPacket7 0x23d6⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8b, extendPacket7 0x27, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0xc1, extendPacket7 0x29, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0xc9, extendPacket7 0x2d, extendPacket7 0x891⟩], [
      ⟨0, 1, extendPacket7 0x46b4⟩,
      ⟨0, 2, extendPacket7 0x4209⟩,
      ⟨0, 3, extendPacket7 0x6482⟩,
      ⟨0, 5, extendPacket7 0x6482⟩,
      ⟨1, 2, extendPacket7 0x888⟩,
      ⟨1, 5, extendPacket7 0x4209⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 5, extendPacket7 0x63f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x44, extendPacket7 0x30, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x34, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x3a, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x1434⟩,
      ⟨0, 2, extendPacket7 0x4436⟩,
      ⟨0, 3, extendPacket7 0x3480⟩,
      ⟨0, 4, extendPacket7 0x4436⟩,
      ⟨0, 5, extendPacket7 0x6482⟩,
      ⟨1, 2, extendPacket7 0x4e3c⟩,
      ⟨1, 4, extendPacket7 0x46b4⟩,
      ⟨1, 5, extendPacket7 0x4209⟩,
      ⟨2, 3, extendPacket7 0xa0a⟩,
      ⟨2, 4, extendPacket7 0x63f⟩,
      ⟨2, 5, extendPacket7 0x63f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x41, extendPacket7 0x4141⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x45, extendPacket7 0x20c1⟩], [
      ⟨0, 2, extendPacket7 0x61df⟩,
      ⟨0, 3, extendPacket7 0x6482⟩,
      ⟨0, 5, extendPacket7 0x6482⟩,
      ⟨1, 2, extendPacket7 0x25e9⟩,
      ⟨1, 4, extendPacket7 0x46b4⟩,
      ⟨1, 6, extendPacket7 0x4209⟩,
      ⟨2, 3, extendPacket7 0x25e9⟩,
      ⟨2, 4, extendPacket7 0x23d6⟩,
      ⟨2, 5, extendPacket7 0x25e9⟩,
      ⟨2, 6, extendPacket7 0x23d6⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xc8, extendPacket7 0x44, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x121, extendPacket7 0x49, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x129, extendPacket7 0x4d, extendPacket7 0x285⟩], [
      ⟨0, 2, extendPacket7 0x7689⟩,
      ⟨0, 3, extendPacket7 0x3480⟩,
      ⟨1, 3, extendPacket7 0x4209⟩,
      ⟨2, 3, extendPacket7 0x4bd⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8a, extendPacket7 0x4e, extendPacket7 0x8c4⟩,
      ⟨extendPacket7 0x4b, extendPacket7 0x67, extendPacket7 0x891⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x6d, extendPacket7 0x55⟩], [
      ⟨0, 1, extendPacket7 0x4bd⟩,
      ⟨0, 2, extendPacket7 0x29dc⟩,
      ⟨0, 3, extendPacket7 0x4bd⟩,
      ⟨0, 5, extendPacket7 0x6482⟩,
      ⟨0, 6, extendPacket7 0x1e0⟩,
      ⟨1, 2, extendPacket7 0x55d⟩,
      ⟨1, 3, extendPacket7 0x4bd⟩,
      ⟨1, 5, extendPacket7 0x46b4⟩,
      ⟨1, 6, extendPacket7 0x1e0⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 5, extendPacket7 0xbea⟩,
      ⟨3, 5, extendPacket7 0x4bd⟩,
      ⟨5, 6, extendPacket7 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8, extendPacket7 0x4, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x36, extendPacket7 0x12, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x1434⟩,
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x4e3c⟩,
      ⟨1, 4, extendPacket7 0x46b4⟩,
      ⟨2, 4, extendPacket7 0xc35⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x53, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x43, extendPacket7 0x63, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x46b4⟩,
      ⟨0, 2, extendPacket7 0xa0a⟩,
      ⟨0, 4, extendPacket7 0x4803⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 4, extendPacket7 0x4436⟩,
      ⟨1, 5, extendPacket7 0x408b⟩,
      ⟨2, 4, extendPacket7 0x362⟩,
      ⟨2, 5, extendPacket7 0x362⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286
