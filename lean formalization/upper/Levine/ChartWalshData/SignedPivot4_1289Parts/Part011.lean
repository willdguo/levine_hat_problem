import Levine.ChartWalshData.SignedPivot4_1289Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1289 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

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

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 8 1 [0x9e0065], 7, ![
    ⟨extendPacket7 0x3900f2, extendPacket7 0x2a811802⟩,
    ⟨extendPacket7 0xfa0031, extendPacket7 0x67825501⟩,
    ⟨extendPacket7 0x6c0008, extendPacket7 0x1887f80⟩,
    ⟨extendPacket7 0x180010, extendPacket7 0x7f840004⟩,
    ⟨extendPacket7 0x8800c4, extendPacket7 0x7900648⟩,
    ⟨extendPacket7 0x400080, extendPacket7 0x6207810⟩,
    ⟨extendPacket7 0xa800e0, extendPacket7 0x7c07e60⟩], [
    ⟨16, [
      ⟨extendPacket7 0xa80021, extendPacket7 0x40000a, extendPacket7 0x7800505⟩,
      ⟨extendPacket7 0xe80029, extendPacket7 0x60000e, extendPacket7 0x1e00285⟩,
      ⟨extendPacket7 0x120026, extendPacket7 0x620019, extendPacket7 0x44220606⟩,
      ⟨extendPacket7 0x2b002e, extendPacket7 0x63001d, extendPacket7 0x48030186⟩,
      ⟨extendPacket7 0xa0021, extendPacket7 0x6a000a, extendPacket7 0x18600000⟩,
      ⟨extendPacket7 0xc0021, extendPacket7 0x74000a, extendPacket7 0x2a80000⟩,
      ⟨extendPacket7 0x2d0021, extendPacket7 0x7d000a, extendPacket7 0x10890000⟩], [
      ⟨0, 1, extendPacket7 0x4aab1ca8⟩,
      ⟨0, 2, extendPacket7 0xdf139a⟩,
      ⟨0, 3, extendPacket7 0x1aa90000⟩,
      ⟨0, 4, extendPacket7 0x8050000⟩,
      ⟨0, 6, extendPacket7 0x28020000⟩,
      ⟨1, 2, extendPacket7 0x1f81⟩,
      ⟨1, 3, extendPacket7 0x18010000⟩,
      ⟨1, 5, extendPacket7 0x7800000⟩,
      ⟨1, 6, extendPacket7 0x20d80000⟩,
      ⟨2, 3, extendPacket7 0x10db0000⟩,
      ⟨2, 4, extendPacket7 0x780⟩,
      ⟨2, 5, extendPacket7 0x2770000⟩,
      ⟨3, 4, extendPacket7 0x18010000⟩,
      ⟨3, 5, extendPacket7 0x2a80000⟩,
      ⟨3, 6, extendPacket7 0x8da0000⟩,
      ⟨4, 5, extendPacket7 0x2a80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x390002, extendPacket7 0x10049, extendPacket7 0x2a800066⟩,
      ⟨extendPacket7 0x18000a, extendPacket7 0x8004d, extendPacket7 0x7800066⟩,
      ⟨extendPacket7 0x210005, extendPacket7 0x9005a, extendPacket7 0x505002d⟩,
      ⟨extendPacket7 0xe2000d, extendPacket7 0xa005e, extendPacket7 0x1806002d⟩,
      ⟨extendPacket7 0x1e0002, extendPacket7 0x160049, extendPacket7 0x208a0000⟩,
      ⟨extendPacket7 0xd0002, extendPacket7 0x2d0049, extendPacket7 0x10890000⟩], [
      ⟨0, 1, extendPacket7 0x25f01980⟩,
      ⟨0, 2, extendPacket7 0x22af1132⟩,
      ⟨0, 3, extendPacket7 0x1a760000⟩,
      ⟨0, 5, extendPacket7 0xdf0000⟩,
      ⟨1, 2, extendPacket7 0xdf1801⟩,
      ⟨1, 3, extendPacket7 0x18de0000⟩,
      ⟨1, 4, extendPacket7 0x20070000⟩,
      ⟨2, 3, extendPacket7 0x10db0000⟩,
      ⟨2, 4, extendPacket7 0x2a80068⟩,
      ⟨2, 5, extendPacket7 0xdf0000⟩,
      ⟨3, 5, extendPacket7 0x10db0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x880008, extendPacket7 0x100004, extendPacket7 0x7800780⟩,
      ⟨extendPacket7 0xe40023, extendPacket7 0x140043, extendPacket7 0x6180303⟩,
      ⟨extendPacket7 0x27002b, extendPacket7 0x170047, extendPacket7 0x3030483⟩,
      ⟨extendPacket7 0x2c0008, extendPacket7 0x240004, extendPacket7 0x2a80000⟩,
      ⟨extendPacket7 0xb0008, extendPacket7 0x330004, extendPacket7 0x330000⟩], [
      ⟨0, 1, extendPacket7 0x1ca8⟩,
      ⟨0, 2, extendPacket7 0x181139a⟩,
      ⟨0, 4, extendPacket7 0x20d80000⟩,
      ⟨0, 5, extendPacket7 0x2770000⟩,
      ⟨1, 2, extendPacket7 0x5f71f81⟩,
      ⟨1, 4, extendPacket7 0x20d80540⟩,
      ⟨1, 5, extendPacket7 0x2770000⟩,
      ⟨1, 6, extendPacket7 0x540⟩,
      ⟨2, 4, extendPacket7 0xdf0540⟩,
      ⟨2, 5, extendPacket7 0x2a80000⟩,
      ⟨2, 6, extendPacket7 0x2c0⟩,
      ⟨4, 5, extendPacket7 0x2770000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2a0018, extendPacket7 0x3a000c, extendPacket7 0x1861980⟩,
      ⟨extendPacket7 0x260015, extendPacket7 0x4e0052, extendPacket7 0xa0a0909⟩,
      ⟨extendPacket7 0x19001d, extendPacket7 0x510056, extendPacket7 0xa411089⟩,
      ⟨extendPacket7 0x4c0018, extendPacket7 0x54000c, extendPacket7 0x1980000⟩,
      ⟨extendPacket7 0x10018, extendPacket7 0x59000c, extendPacket7 0x550000⟩], [
      ⟨0, 1, extendPacket7 0x2a80000⟩,
      ⟨0, 2, extendPacket7 0x9841801⟩,
      ⟨0, 3, extendPacket7 0xaad1801⟩,
      ⟨0, 4, extendPacket7 0x22701801⟩,
      ⟨0, 6, extendPacket7 0x21861801⟩,
      ⟨1, 2, extendPacket7 0x15e1f81⟩,
      ⟨1, 3, extendPacket7 0x9840000⟩,
      ⟨1, 4, extendPacket7 0x20070780⟩,
      ⟨1, 5, extendPacket7 0x15e0000⟩,
      ⟨1, 6, extendPacket7 0x21860000⟩,
      ⟨2, 3, extendPacket7 0x2a80181⟩,
      ⟨2, 4, extendPacket7 0xdf04a9⟩,
      ⟨2, 6, extendPacket7 0x181⟩,
      ⟨3, 4, extendPacket7 0x8da0000⟩,
      ⟨3, 5, extendPacket7 0xdf0000⟩,
      ⟨3, 6, extendPacket7 0xdf0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x60007, extendPacket7 0x1e0013, extendPacket7 0xa0a004b⟩,
      ⟨extendPacket7 0x15000f, extendPacket7 0x250017, extendPacket7 0x909004b⟩,
      ⟨extendPacket7 0x130007, extendPacket7 0x3b0013, extendPacket7 0x3030000⟩], [
      ⟨0, 1, extendPacket7 0xc731980⟩,
      ⟨0, 2, extendPacket7 0x3291132⟩,
      ⟨0, 3, extendPacket7 0x95b0000⟩,
      ⟨0, 4, extendPacket7 0x8050000⟩,
      ⟨0, 5, extendPacket7 0xe040000⟩,
      ⟨1, 2, extendPacket7 0x15e1801⟩,
      ⟨1, 3, extendPacket7 0x1810000⟩,
      ⟨1, 4, extendPacket7 0x1810000⟩,
      ⟨1, 5, extendPacket7 0xdf0000⟩,
      ⟨2, 3, extendPacket7 0x2a80000⟩,
      ⟨2, 4, extendPacket7 0x2a80068⟩,
      ⟨2, 5, extendPacket7 0xdf0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x70017, extendPacket7 0x47001b, extendPacket7 0x4b004b⟩,
      ⟨extendPacket7 0x1f001f, extendPacket7 0x4f001f, extendPacket7 0x4b004b⟩], [
      ⟨0, 1, extendPacket7 0x9841980⟩,
      ⟨0, 2, extendPacket7 0x3f61132⟩,
      ⟨0, 3, extendPacket7 0x1810000⟩,
      ⟨0, 6, extendPacket7 0x9840000⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 3, extendPacket7 0x8da0000⟩,
      ⟨2, 3, extendPacket7 0x2a80000⟩,
      ⟨2, 4, extendPacket7 0x68⟩,
      ⟨3, 6, extendPacket7 0x8da0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x600080, extendPacket7 0x700020, extendPacket7 0x6607800⟩,
      ⟨extendPacket7 0x1400c3, extendPacket7 0x7c0003, extendPacket7 0x18604803⟩,
      ⟨extendPacket7 0xfa00cb, extendPacket7 0x20007, extendPacket7 0x7803003⟩,
      ⟨extendPacket7 0x550080, extendPacket7 0x50020, extendPacket7 0x9090000⟩,
      ⟨extendPacket7 0x4d0080, extendPacket7 0xd0020, extendPacket7 0x10890000⟩], [
      ⟨0, 1, extendPacket7 0x52858b0⟩,
      ⟨0, 2, extendPacket7 0x3f62802⟩,
      ⟨0, 3, extendPacket7 0x1aa90000⟩,
      ⟨0, 4, extendPacket7 0x2a80000⟩,
      ⟨0, 5, extendPacket7 0xe040000⟩,
      ⟨0, 6, extendPacket7 0xb2c0000⟩,
      ⟨1, 2, extendPacket7 0x1813003⟩,
      ⟨1, 4, extendPacket7 0x4a90000⟩,
      ⟨1, 5, extendPacket7 0x6015002⟩,
      ⟨1, 6, extendPacket7 0x4a90000⟩,
      ⟨2, 3, extendPacket7 0x2a80000⟩,
      ⟨2, 5, extendPacket7 0x2772802⟩,
      ⟨2, 6, extendPacket7 0x2770000⟩,
      ⟨3, 4, extendPacket7 0x18010000⟩,
      ⟨3, 5, extendPacket7 0x12730000⟩,
      ⟨3, 6, extendPacket7 0x10db0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xaf0012, extendPacket7 0x70041, extendPacket7 0x4836600⟩,
      ⟨extendPacket7 0x7400f5, extendPacket7 0xc0012, extendPacket7 0x1e004209⟩,
      ⟨extendPacket7 0x8e00fd, extendPacket7 0xe0016, extendPacket7 0x19802409⟩,
      ⟨extendPacket7 0xb70012, extendPacket7 0xf0041, extendPacket7 0x3030000⟩], [
      ⟨0, 1, extendPacket7 0xe044418⟩,
      ⟨0, 2, extendPacket7 0x2218⟩,
      ⟨0, 3, extendPacket7 0x1810000⟩,
      ⟨1, 2, extendPacket7 0x2419⟩,
      ⟨1, 3, extendPacket7 0x14720000⟩,
      ⟨1, 4, extendPacket7 0x46b0⟩,
      ⟨1, 6, extendPacket7 0x4418⟩,
      ⟨2, 4, extendPacket7 0x2218⟩,
      ⟨2, 6, extendPacket7 0x2218⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
