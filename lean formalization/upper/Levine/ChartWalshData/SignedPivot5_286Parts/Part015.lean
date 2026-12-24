import Levine.ChartWalshData.SignedPivot5_286Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 5 286 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 286 ledger0.rates packet7 = true)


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
def block7 : Section.Block 5 286 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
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
def extendPacket8 := widen 9 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket8 0x1f1, extendPacket8 0x7001⟩,
    ⟨extendPacket8 0x152, extendPacket8 0x4202⟩,
    ⟨extendPacket8 0x64, extendPacket8 0x7808⟩,
    ⟨extendPacket8 0x108, extendPacket8 0x5b80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x10⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x120⟩,
    ⟨extendPacket8 0xc0, extendPacket8 0x140⟩,
    ⟨extendPacket8 0x100, extendPacket8 0x2400⟩], [
    ⟨16, [
      ⟨extendPacket8 0x10b, extendPacket8 0x6b, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0x8e, extendPacket8 0x7e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x87, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x99, extendPacket8 0x20c1⟩,
      ⟨extendPacket8 0x8a, extendPacket8 0x9a, extendPacket8 0x10c2⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0x9d, extendPacket8 0x5280⟩], [
      ⟨0, 1, extendPacket8 0x2409⟩,
      ⟨0, 2, extendPacket8 0x3c08⟩,
      ⟨0, 3, extendPacket8 0x968⟩,
      ⟨0, 4, extendPacket8 0x1089⟩,
      ⟨0, 5, extendPacket8 0x2409⟩,
      ⟨0, 6, extendPacket8 0x2409⟩,
      ⟨0, 7, extendPacket8 0x25e9⟩,
      ⟨1, 2, extendPacket8 0x5280⟩,
      ⟨1, 3, extendPacket8 0x362⟩,
      ⟨1, 4, extendPacket8 0x4209⟩,
      ⟨1, 5, extendPacket8 0x4209⟩,
      ⟨1, 6, extendPacket8 0x4209⟩,
      ⟨1, 7, extendPacket8 0x43e9⟩,
      ⟨2, 3, extendPacket8 0xa0a⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x888⟩,
      ⟨2, 7, extendPacket8 0x888⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x282⟩,
      ⟨3, 7, extendPacket8 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x5a, extendPacket8 0xa, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x83, extendPacket8 0x23, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x5d, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0xc4, extendPacket8 0x64, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x73, extendPacket8 0x303⟩], [
      ⟨0, 1, extendPacket8 0x3480⟩,
      ⟨0, 2, extendPacket8 0x6c0a⟩,
      ⟨0, 3, extendPacket8 0x588a⟩,
      ⟨0, 4, extendPacket8 0x1089⟩,
      ⟨0, 5, extendPacket8 0x5002⟩,
      ⟨0, 6, extendPacket8 0x75eb⟩,
      ⟨1, 2, extendPacket8 0x5280⟩,
      ⟨1, 3, extendPacket8 0x4a81⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x4209⟩,
      ⟨1, 6, extendPacket8 0x408b⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x1801⟩,
      ⟨3, 4, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x1e0⟩,
      ⟨4, 6, extendPacket8 0x1e0⟩,
      ⟨5, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x4a, extendPacket8 0x1a, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x3d, extendPacket8 0x6d, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x192, extendPacket8 0x82, extendPacket8 0x4242⟩,
      ⟨extendPacket8 0x155, extendPacket8 0x85, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x9a, extendPacket8 0x8a, extendPacket8 0x10c2⟩], [
      ⟨0, 3, extendPacket8 0x4b61⟩,
      ⟨0, 5, extendPacket8 0x1089⟩,
      ⟨0, 6, extendPacket8 0x1089⟩,
      ⟨0, 7, extendPacket8 0x1089⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x362⟩,
      ⟨1, 5, extendPacket8 0x4209⟩,
      ⟨1, 6, extendPacket8 0x4209⟩,
      ⟨1, 7, extendPacket8 0x4209⟩,
      ⟨2, 3, extendPacket8 0x968⟩,
      ⟨2, 4, extendPacket8 0x1801⟩,
      ⟨2, 5, extendPacket8 0x1089⟩,
      ⟨2, 6, extendPacket8 0x1089⟩,
      ⟨2, 7, extendPacket8 0x888⟩,
      ⟨3, 4, extendPacket8 0x1e0⟩,
      ⟨3, 7, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xda, extendPacket8 0x4a, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0x49, extendPacket8 0x79, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0x7d, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x39, extendPacket8 0x89, extendPacket8 0x20c1⟩,
      ⟨extendPacket8 0x10f, extendPacket8 0x8f, extendPacket8 0x4b⟩], [
      ⟨0, 1, extendPacket8 0x408b⟩,
      ⟨0, 2, extendPacket8 0x4803⟩,
      ⟨0, 3, extendPacket8 0x1e0⟩,
      ⟨0, 4, extendPacket8 0x6482⟩,
      ⟨0, 5, extendPacket8 0x6482⟩,
      ⟨0, 6, extendPacket8 0x3560⟩,
      ⟨0, 7, extendPacket8 0x3480⟩,
      ⟨1, 2, extendPacket8 0x408b⟩,
      ⟨1, 3, extendPacket8 0x888⟩,
      ⟨1, 4, extendPacket8 0x4209⟩,
      ⟨1, 5, extendPacket8 0x4209⟩,
      ⟨1, 6, extendPacket8 0x362⟩,
      ⟨1, 7, extendPacket8 0x362⟩,
      ⟨2, 3, extendPacket8 0x282⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x1169⟩,
      ⟨2, 7, extendPacket8 0x1169⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨3, 5, extendPacket8 0x362⟩,
      ⟨3, 6, extendPacket8 0x282⟩,
      ⟨3, 7, extendPacket8 0x282⟩,
      ⟨4, 6, extendPacket8 0x1e0⟩,
      ⟨5, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xca, extendPacket8 0x5a, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0x125, extendPacket8 0x75, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x101, extendPacket8 0xb1, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x87, extendPacket8 0xc7, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0xca, extendPacket8 0x8a2⟩], [
      ⟨0, 1, extendPacket8 0x5280⟩,
      ⟨0, 2, extendPacket8 0x4803⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨0, 6, extendPacket8 0x408b⟩,
      ⟨0, 7, extendPacket8 0x1089⟩,
      ⟨1, 2, extendPacket8 0x1089⟩,
      ⟨1, 3, extendPacket8 0x968⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x4209⟩,
      ⟨1, 7, extendPacket8 0x362⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 7, extendPacket8 0x1169⟩,
      ⟨3, 4, extendPacket8 0x282⟩,
      ⟨3, 5, extendPacket8 0x362⟩,
      ⟨3, 7, extendPacket8 0x282⟩,
      ⟨4, 6, extendPacket8 0x1e0⟩,
      ⟨4, 7, extendPacket8 0x1e0⟩,
      ⟨5, 7, extendPacket8 0x1e0⟩,
      ⟨6, 7, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x3a, extendPacket8 0xea, extendPacket8 0x1122⟩,
      ⟨extendPacket8 0x10c, extendPacket8 0xec, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x4e, extendPacket8 0xfe, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x52, extendPacket8 0x102, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x108, extendPacket8 0x3480⟩], [
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨0, 5, extendPacket8 0x5002⟩,
      ⟨0, 6, extendPacket8 0x5002⟩,
      ⟨0, 7, extendPacket8 0x5002⟩,
      ⟨0, 8, extendPacket8 0x5002⟩,
      ⟨1, 2, extendPacket8 0x588a⟩,
      ⟨1, 3, extendPacket8 0x4b61⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 6, extendPacket8 0x1e0⟩,
      ⟨1, 8, extendPacket8 0x2409⟩,
      ⟨2, 3, extendPacket8 0x282⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 6, extendPacket8 0x1e0⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x282⟩,
      ⟨3, 7, extendPacket8 0x282⟩,
      ⟨3, 8, extendPacket8 0x268b⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x36, extendPacket8 0x106, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x6c, extendPacket8 0x10c, extendPacket8 0x780⟩,
      ⟨extendPacket8 0xcf, extendPacket8 0x10f, extendPacket8 0x3480⟩,
      ⟨extendPacket8 0x42, extendPacket8 0x112, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x12e, extendPacket8 0x11e, extendPacket8 0x410a⟩], [
      ⟨0, 1, extendPacket8 0x3480⟩,
      ⟨0, 2, extendPacket8 0x5002⟩,
      ⟨0, 3, extendPacket8 0x6482⟩,
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨0, 8, extendPacket8 0x3480⟩,
      ⟨1, 2, extendPacket8 0x1801⟩,
      ⟨1, 3, extendPacket8 0xbea⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨1, 8, extendPacket8 0x2409⟩,
      ⟨2, 3, extendPacket8 0x120b⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 8, extendPacket8 0x3480⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨4, 8, extendPacket8 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa3, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0xc7, extendPacket8 0x7, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x108, extendPacket8 0x8, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x3e, extendPacket8 0xe, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x5002⟩,
      ⟨0, 2, extendPacket8 0x740b⟩,
      ⟨0, 3, extendPacket8 0x6600⟩,
      ⟨1, 2, extendPacket8 0x282⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x64, extendPacket8 0x4, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x126, extendPacket8 0x16, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x8d, extendPacket8 0x1d, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x2e, extendPacket8 0x1e, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x5002⟩,
      ⟨0, 3, extendPacket8 0x6482⟩,
      ⟨0, 4, extendPacket8 0x6482⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x120b⟩,
      ⟨2, 4, extendPacket8 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x44, extendPacket8 0x24, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x128, extendPacket8 0x28, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x106, extendPacket8 0x36, extendPacket8 0xa0a⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 3, extendPacket8 0x6600⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x1089⟩,
      ⟨2, 4, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xc9, extendPacket8 0x39, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x3e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x43, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x115, extendPacket8 0x45, extendPacket8 0x909⟩], [
      ⟨0, 1, extendPacket8 0x268b⟩,
      ⟨0, 2, extendPacket8 0x2409⟩,
      ⟨0, 3, extendPacket8 0x282⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 3, extendPacket8 0xbea⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨1, 6, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0xbea⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x12b, extendPacket8 0x4b, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x4d, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x105, extendPacket8 0x55, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x63, extendPacket8 0x303⟩], [
      ⟨0, 4, extendPacket8 0x408b⟩,
      ⟨0, 5, extendPacket8 0x408b⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x362⟩,
      ⟨1, 4, extendPacket8 0x4209⟩,
      ⟨1, 5, extendPacket8 0x408b⟩,
      ⟨2, 3, extendPacket8 0x968⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨3, 5, extendPacket8 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x121, extendPacket8 0x91, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x19, extendPacket8 0xa9, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0x12f, extendPacket8 0xaf, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x37, extendPacket8 0xb7, extendPacket8 0x4b4b⟩], [
      ⟨0, 5, extendPacket8 0x408b⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x362⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x968⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨5, 7, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x9, extendPacket8 0xb9, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0xce, extendPacket8 0xbe, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x112, extendPacket8 0xc2, extendPacket8 0x4242⟩,
      ⟨extendPacket8 0x24, extendPacket8 0xc4, extendPacket8 0x4848⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x6482⟩,
      ⟨0, 3, extendPacket8 0x888⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 3, extendPacket8 0xbea⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨1, 6, extendPacket8 0x282⟩,
      ⟨1, 7, extendPacket8 0x1e0⟩,
      ⟨2, 3, extendPacket8 0xbea⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x888⟩,
      ⟨2, 7, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x12c, extendPacket8 0xcc, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x102, extendPacket8 0xd2, extendPacket8 0x4242⟩,
      ⟨extendPacket8 0x34, extendPacket8 0xd4, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0xa, extendPacket8 0xda, extendPacket8 0x8a2⟩], [
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨1, 2, extendPacket8 0x4a81⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x4209⟩,
      ⟨1, 6, extendPacket8 0x1e0⟩,
      ⟨1, 7, extendPacket8 0x1e0⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨2, 6, extendPacket8 0x1e0⟩,
      ⟨2, 7, extendPacket8 0x1e0⟩,
      ⟨3, 4, extendPacket8 0x1e0⟩,
      ⟨4, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x95, extendPacket8 0x105, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x26, extendPacket8 0x116, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x118, extendPacket8 0x3480⟩,
      ⟨extendPacket8 0x8b, extendPacket8 0x12b, extendPacket8 0x483⟩], [
      ⟨0, 1, extendPacket8 0x120b⟩,
      ⟨0, 2, extendPacket8 0x740b⟩,
      ⟨0, 3, extendPacket8 0x7689⟩,
      ⟨0, 4, extendPacket8 0x3480⟩,
      ⟨0, 5, extendPacket8 0x2409⟩,
      ⟨1, 2, extendPacket8 0x408b⟩,
      ⟨1, 3, extendPacket8 0x408b⟩,
      ⟨1, 4, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨2, 4, extendPacket8 0x1089⟩,
      ⟨3, 4, extendPacket8 0x282⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨5, 8, extendPacket8 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xc3, extendPacket8 0xe3, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x4, extendPacket8 0xe4, extendPacket8 0x6060⟩,
      ⟨extendPacket8 0x122, extendPacket8 0xf2, extendPacket8 0x4242⟩], [
      ⟨0, 1, extendPacket8 0x6482⟩,
      ⟨0, 2, extendPacket8 0x6482⟩,
      ⟨0, 3, extendPacket8 0x362⟩,
      ⟨0, 6, extendPacket8 0x1e0⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨1, 6, extendPacket8 0x1e0⟩,
      ⟨1, 7, extendPacket8 0x1e0⟩,
      ⟨2, 6, extendPacket8 0x1e0⟩,
      ⟨2, 7, extendPacket8 0x1e0⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨4, 7, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xcd, extendPacket8 0xdd, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x14, extendPacket8 0xf4, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x89, extendPacket8 0xf9, extendPacket8 0x2a80⟩], [
      ⟨0, 2, extendPacket8 0x3480⟩,
      ⟨0, 3, extendPacket8 0x6c0a⟩,
      ⟨0, 5, extendPacket8 0x5002⟩,
      ⟨2, 3, extendPacket8 0x1a83⟩,
      ⟨3, 5, extendPacket8 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x47, extendPacket8 0x47, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x33, extendPacket8 0x53, extendPacket8 0x303⟩], [
      ⟨0, 1, extendPacket8 0x5280⟩,
      ⟨0, 2, extendPacket8 0x4803⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x408b⟩,
      ⟨1, 2, extendPacket8 0x5002⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨2, 3, extendPacket8 0x362⟩,
      ⟨3, 4, extendPacket8 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x17, extendPacket8 0x97, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x43, extendPacket8 0xa3, extendPacket8 0x303⟩], [
      ⟨0, 1, extendPacket8 0x5280⟩,
      ⟨0, 2, extendPacket8 0x4803⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x408b⟩,
      ⟨0, 5, extendPacket8 0x408b⟩,
      ⟨1, 2, extendPacket8 0x5002⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨1, 5, extendPacket8 0x408b⟩,
      ⟨2, 3, extendPacket8 0x362⟩,
      ⟨3, 4, extendPacket8 0x362⟩,
      ⟨3, 5, extendPacket8 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x84, extendPacket8 0xa4, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0x27, extendPacket8 0xa7, extendPacket8 0x4848⟩], [
      ⟨0, 1, extendPacket8 0x5280⟩,
      ⟨0, 2, extendPacket8 0x888⟩,
      ⟨0, 3, extendPacket8 0x362⟩,
      ⟨0, 7, extendPacket8 0x1e0⟩,
      ⟨1, 2, extendPacket8 0x1089⟩,
      ⟨1, 3, extendPacket8 0x968⟩,
      ⟨1, 7, extendPacket8 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286
