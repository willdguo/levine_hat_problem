import Levine.ChartWalshData.SignedPivot4_3838Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3838 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3838 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3838 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x95], 7, ![
    ⟨extendPacket3 0x22, extendPacket3 0x6602⟩,
    ⟨extendPacket3 0x71, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x524⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x540⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x5810⟩], [
    ⟨16, [
      ⟨extendPacket3 0x22, extendPacket3 0x1, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x10, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x11, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x15, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x1a, extendPacket3 0x2d00⟩], [
      ⟨0, 1, extendPacket3 0x244c⟩,
      ⟨0, 2, extendPacket3 0x7d12⟩,
      ⟨0, 3, extendPacket3 0x2208⟩,
      ⟨0, 4, extendPacket3 0x2cd4⟩,
      ⟨1, 2, extendPacket3 0x595e⟩,
      ⟨1, 4, extendPacket3 0x5002⟩,
      ⟨2, 3, extendPacket3 0xf18⟩,
      ⟨2, 4, extendPacket3 0xbde⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x13, extendPacket3 0xb, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0xf, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x54c4⟩,
      ⟨0, 2, extendPacket3 0x5782⟩,
      ⟨1, 2, extendPacket3 0x43dd⟩,
      ⟨2, 3, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x29, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x2d, extendPacket3 0x66⟩], [
      ⟨0, 2, extendPacket3 0x502⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0x24⟩,
      ⟨2, 5, extendPacket3 0x644⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x33, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x37, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 2, extendPacket3 0x1d03⟩,
      ⟨0, 4, extendPacket3 0x4a81⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x121b⟩,
      ⟨1, 4, extendPacket3 0x5002⟩,
      ⟨2, 4, extendPacket3 0x121b⟩,
      ⟨2, 5, extendPacket3 0x644⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7c, extendPacket3 0x1c, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x1e, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x26, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0xba, extendPacket3 0x45, extendPacket3 0x4092⟩,
      ⟨extendPacket3 0xf8, extendPacket3 0x64, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0x53, extendPacket3 0x3, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x121b⟩,
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 5, extendPacket3 0x6011⟩,
      ⟨0, 6, extendPacket3 0x409b⟩,
      ⟨1, 2, extendPacket3 0x1a83⟩,
      ⟨1, 3, extendPacket3 0x51e2⟩,
      ⟨1, 4, extendPacket3 0x589a⟩,
      ⟨1, 5, extendPacket3 0x415f⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x282⟩,
      ⟨2, 5, extendPacket3 0xa1a⟩,
      ⟨2, 6, extendPacket3 0x346⟩,
      ⟨5, 6, extendPacket3 0x95c⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3c, extendPacket3 0x14, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x22, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x38, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x3c, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x5b, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x9, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x409b⟩,
      ⟨0, 2, extendPacket3 0x346⟩,
      ⟨0, 3, extendPacket3 0x362⟩,
      ⟨0, 4, extendPacket3 0x2a90⟩,
      ⟨0, 5, extendPacket3 0x2208⟩,
      ⟨1, 2, extendPacket3 0x4803⟩,
      ⟨1, 5, extendPacket3 0x415f⟩,
      ⟨2, 3, extendPacket3 0xd9a⟩,
      ⟨2, 4, extendPacket3 0x95c⟩,
      ⟨2, 5, extendPacket3 0xedc⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩,
      ⟨4, 5, extendPacket3 0x1c4⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x48, extendPacket3 0xc, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x74, extendPacket3 0x18, extendPacket3 0xc0c⟩,
      ⟨extendPacket3 0x5e, extendPacket3 0x1d, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x1f, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x68, extendPacket3 0x24, extendPacket3 0x2a80⟩], [
      ⟨0, 1, extendPacket3 0x5646⟩,
      ⟨0, 3, extendPacket3 0x244c⟩,
      ⟨0, 4, extendPacket3 0x2208⟩,
      ⟨0, 5, extendPacket3 0x2208⟩,
      ⟨1, 2, extendPacket3 0xa1a⟩,
      ⟨1, 4, extendPacket3 0x589a⟩,
      ⟨2, 3, extendPacket3 0xedc⟩,
      ⟨2, 4, extendPacket3 0xa1a⟩,
      ⟨2, 5, extendPacket3 0x898⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x79, extendPacket3 0x6, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x39, extendPacket3 0xe, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x6f, extendPacket3 0x17, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x56, extendPacket3 0x19, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x121b⟩,
      ⟨0, 2, extendPacket3 0x145f⟩,
      ⟨0, 3, extendPacket3 0x4c6⟩,
      ⟨0, 4, extendPacket3 0x2a90⟩,
      ⟨1, 2, extendPacket3 0x346⟩,
      ⟨1, 3, extendPacket3 0x115d⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨2, 3, extendPacket3 0xedc⟩,
      ⟨2, 4, extendPacket3 0x1b47⟩,
      ⟨3, 4, extendPacket3 0x1c4⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x31, extendPacket3 0xa, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0xd, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x67, extendPacket3 0x13, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x121b⟩,
      ⟨0, 2, extendPacket3 0xc5e⟩,
      ⟨0, 3, extendPacket3 0x4c6⟩,
      ⟨0, 4, extendPacket3 0x4803⟩,
      ⟨1, 2, extendPacket3 0x346⟩,
      ⟨1, 3, extendPacket3 0x415f⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨2, 3, extendPacket3 0xc5e⟩,
      ⟨2, 4, extendPacket3 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4d, extendPacket3 0x16, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x21, extendPacket3 0x4242⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x25, extendPacket3 0x10c2⟩], [
      ⟨0, 2, extendPacket3 0x5782⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨1, 4, extendPacket3 0x5002⟩,
      ⟨1, 5, extendPacket3 0x5002⟩,
      ⟨2, 4, extendPacket3 0x282⟩,
      ⟨2, 5, extendPacket3 0x4c6⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x27, extendPacket3 0x1b, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x23, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 2, extendPacket3 0x1801⟩,
      ⟨0, 3, extendPacket3 0x471b⟩,
      ⟨0, 4, extendPacket3 0x4803⟩,
      ⟨0, 5, extendPacket3 0x471b⟩,
      ⟨1, 2, extendPacket3 0xa1a⟩,
      ⟨1, 3, extendPacket3 0x409b⟩,
      ⟨1, 4, extendPacket3 0x4803⟩,
      ⟨1, 5, extendPacket3 0x409b⟩,
      ⟨2, 3, extendPacket3 0x502⟩,
      ⟨2, 4, extendPacket3 0x346⟩,
      ⟨2, 5, extendPacket3 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838
