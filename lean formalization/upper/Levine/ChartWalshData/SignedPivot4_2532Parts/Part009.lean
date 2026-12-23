import Levine.ChartWalshData.SignedPivot4_2532Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_2532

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
    ⟨extendPacket5 0x51, extendPacket5 0x5041⟩,
    ⟨extendPacket5 0xe2, extendPacket5 0x7822⟩,
    ⟨extendPacket5 0x34, extendPacket5 0x7828⟩,
    ⟨extendPacket5 0x88, extendPacket5 0x6480⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x44⟩,
    ⟨extendPacket5 0x30, extendPacket5 0x50⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x500⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1e00⟩], [
    ⟨16, [
      ⟨extendPacket5 0xd9, extendPacket5 0x9, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x3b, extendPacket5 0xb, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x15, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x24, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x3b, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x4e, extendPacket5 0x3e, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x388b⟩,
      ⟨0, 2, extendPacket5 0x40de⟩,
      ⟨0, 3, extendPacket5 0x120b⟩,
      ⟨0, 4, extendPacket5 0x40de⟩,
      ⟨0, 5, extendPacket5 0x52d5⟩,
      ⟨1, 2, extendPacket5 0x38a1⟩,
      ⟨1, 3, extendPacket5 0xda0⟩,
      ⟨1, 4, extendPacket5 0x20f5⟩,
      ⟨1, 5, extendPacket5 0x2ad5⟩,
      ⟨2, 3, extendPacket5 0x780⟩,
      ⟨2, 4, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x7f⟩,
      ⟨3, 4, extendPacket5 0x55⟩,
      ⟨3, 5, extendPacket5 0x55⟩,
      ⟨4, 5, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x4092⟩,
      ⟨extendPacket5 0x3f, extendPacket5 0x2f, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x3f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x4f, extendPacket5 0x4f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x31, extendPacket5 0x51, extendPacket5 0x505⟩,
      ⟨extendPacket5 0xa, extendPacket5 0x5a, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x6e, extendPacket5 0x4092⟩], [
      ⟨0, 1, extendPacket5 0x52d5⟩,
      ⟨0, 2, extendPacket5 0x52d5⟩,
      ⟨0, 3, extendPacket5 0x5555⟩,
      ⟨0, 4, extendPacket5 0x125e⟩,
      ⟨0, 5, extendPacket5 0x125e⟩,
      ⟨0, 6, extendPacket5 0x5500⟩,
      ⟨1, 2, extendPacket5 0x3281⟩,
      ⟨1, 3, extendPacket5 0x7220⟩,
      ⟨1, 4, extendPacket5 0x1274⟩,
      ⟨1, 5, extendPacket5 0x1221⟩,
      ⟨1, 6, extendPacket5 0x352b⟩,
      ⟨2, 3, extendPacket5 0x2720⟩,
      ⟨2, 4, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x7f⟩,
      ⟨2, 6, extendPacket5 0x2a⟩,
      ⟨3, 4, extendPacket5 0x7d5⟩,
      ⟨3, 5, extendPacket5 0x780⟩,
      ⟨3, 6, extendPacket5 0x270a⟩,
      ⟨5, 6, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x34, extendPacket5 0x4, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x71, extendPacket5 0x11, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x14, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0xd2, extendPacket5 0x22, extendPacket5 0x2850⟩,
      ⟨extendPacket5 0x41, extendPacket5 0x31, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x34, extendPacket5 0x1818⟩], [
      ⟨0, 4, extendPacket5 0x5280⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x2a80⟩,
      ⟨1, 5, extendPacket5 0x20f5⟩,
      ⟨2, 5, extendPacket5 0x7f⟩,
      ⟨4, 5, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4a, extendPacket5 0x1a, extendPacket5 0x8c4⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x1b, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x1f, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0xc6, extendPacket5 0x36, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x41, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x61, extendPacket5 0x1111⟩], [
      ⟨0, 1, extendPacket5 0x2aaa⟩,
      ⟨0, 2, extendPacket5 0x2a⟩,
      ⟨0, 3, extendPacket5 0x208a⟩,
      ⟨0, 4, extendPacket5 0x5280⟩,
      ⟨0, 5, extendPacket5 0x55⟩,
      ⟨0, 6, extendPacket5 0x5280⟩,
      ⟨1, 2, extendPacket5 0x3281⟩,
      ⟨1, 3, extendPacket5 0x720a⟩,
      ⟨1, 5, extendPacket5 0x32fe⟩,
      ⟨2, 3, extendPacket5 0x270a⟩,
      ⟨2, 4, extendPacket5 0x55⟩,
      ⟨2, 5, extendPacket5 0x7f⟩,
      ⟨3, 4, extendPacket5 0x55⟩,
      ⟨3, 5, extendPacket5 0x270a⟩,
      ⟨4, 5, extendPacket5 0x55⟩,
      ⟨5, 6, extendPacket5 0x7d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x25, extendPacket5 0x45, extendPacket5 0x528⟩,
      ⟨extendPacket5 0xdc, extendPacket5 0x5c, extendPacket5 0x10a4⟩,
      ⟨extendPacket5 0x3e, extendPacket5 0x5e, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x44, extendPacket5 0x64, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0xc0, extendPacket5 0x80, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x26, extendPacket5 0xa6, extendPacket5 0x1212⟩], [
      ⟨0, 1, extendPacket5 0x5280⟩,
      ⟨0, 2, extendPacket5 0x2a⟩,
      ⟨0, 3, extendPacket5 0x5500⟩,
      ⟨0, 6, extendPacket5 0x15de⟩,
      ⟨0, 7, extendPacket5 0x15de⟩,
      ⟨1, 2, extendPacket5 0x1801⟩,
      ⟨1, 3, extendPacket5 0x4aab⟩,
      ⟨1, 4, extendPacket5 0x32fe⟩,
      ⟨1, 5, extendPacket5 0x2aff⟩,
      ⟨1, 6, extendPacket5 0x3f0b⟩,
      ⟨1, 7, extendPacket5 0x3f0b⟩,
      ⟨2, 5, extendPacket5 0x2a⟩,
      ⟨2, 7, extendPacket5 0x780⟩,
      ⟨3, 4, extendPacket5 0x270a⟩,
      ⟨3, 5, extendPacket5 0x270a⟩,
      ⟨3, 6, extendPacket5 0x270a⟩,
      ⟨3, 7, extendPacket5 0x2d00⟩,
      ⟨4, 6, extendPacket5 0x780⟩,
      ⟨5, 6, extendPacket5 0x55⟩,
      ⟨5, 7, extendPacket5 0x7d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc8, extendPacket5 0x48, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x4a, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0xd3, extendPacket5 0x53, extendPacket5 0x2121⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x6b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x71, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x23, extendPacket5 0xf3, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x7855⟩,
      ⟨0, 3, extendPacket5 0x120b⟩,
      ⟨0, 4, extendPacket5 0x120b⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨0, 7, extendPacket5 0x55⟩,
      ⟨1, 3, extendPacket5 0x208a⟩,
      ⟨1, 4, extendPacket5 0x208a⟩,
      ⟨1, 5, extendPacket5 0x38f4⟩,
      ⟨1, 7, extendPacket5 0x2a⟩,
      ⟨3, 5, extendPacket5 0x270a⟩,
      ⟨5, 6, extendPacket5 0x780⟩,
      ⟨5, 7, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xdd, extendPacket5 0x2d, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x29, extendPacket5 0xa9, extendPacket5 0x891⟩], [
      ⟨0, 2, extendPacket5 0x55⟩,
      ⟨0, 7, extendPacket5 0x55⟩,
      ⟨1, 2, extendPacket5 0x2a80⟩,
      ⟨1, 3, extendPacket5 0x2720⟩,
      ⟨1, 7, extendPacket5 0x2d00⟩,
      ⟨2, 3, extendPacket5 0x20a0⟩,
      ⟨2, 5, extendPacket5 0x55⟩,
      ⟨3, 7, extendPacket5 0x208a⟩,
      ⟨5, 7, extendPacket5 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 2532 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532
