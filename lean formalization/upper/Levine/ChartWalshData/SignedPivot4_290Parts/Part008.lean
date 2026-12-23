import Levine.ChartWalshData.SignedPivot4_290Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 290 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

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
    ⟨extendPacket5 0x71, extendPacket5 0x5001⟩,
    ⟨extendPacket5 0xd2, extendPacket5 0x6822⟩,
    ⟨extendPacket5 0xe4, extendPacket5 0x7628⟩,
    ⟨extendPacket5 0x88, extendPacket5 0x7480⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x10⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0xe40⟩,
    ⟨extendPacket5 0x80, extendPacket5 0xb00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x88, extendPacket5 0x8, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x6c, extendPacket5 0xc, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x16, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x3b, extendPacket5 0x1b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x87, extendPacket5 0x47, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x52, extendPacket5 0x6060⟩], [
      ⟨0, 1, extendPacket5 0x5940⟩,
      ⟨0, 2, extendPacket5 0x1709⟩,
      ⟨0, 3, extendPacket5 0x1441⟩,
      ⟨0, 4, extendPacket5 0x1089⟩,
      ⟨0, 6, extendPacket5 0x43c3⟩,
      ⟨1, 2, extendPacket5 0x7aa⟩,
      ⟨1, 3, extendPacket5 0x6943⟩,
      ⟨1, 4, extendPacket5 0x208a⟩,
      ⟨1, 6, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x7aa⟩,
      ⟨2, 4, extendPacket5 0x4e2⟩,
      ⟨2, 6, extendPacket5 0x968⟩,
      ⟨4, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x36, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0xd, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x4f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 6, extendPacket5 0x43c3⟩,
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x4443⟩,
      ⟨1, 6, extendPacket5 0x942⟩,
      ⟨3, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3d, extendPacket5 0x2d, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x54, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x6f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 6, extendPacket5 0x43c3⟩,
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x4443⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x49c9⟩,
      ⟨1, 6, extendPacket5 0x942⟩,
      ⟨2, 5, extendPacket5 0x348⟩,
      ⟨3, 6, extendPacket5 0x348⟩,
      ⟨4, 6, extendPacket5 0x348⟩,
      ⟨5, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x39, extendPacket5 0x49, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x5f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x49e3⟩,
      ⟨0, 2, extendPacket5 0x43e9⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x942⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x942⟩,
      ⟨1, 6, extendPacket5 0x942⟩,
      ⟨2, 3, extendPacket5 0x348⟩,
      ⟨2, 4, extendPacket5 0x348⟩,
      ⟨2, 5, extendPacket5 0x348⟩,
      ⟨2, 6, extendPacket5 0x348⟩,
      ⟨4, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd, extendPacket5 0x1d, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x32, extendPacket5 0x62, extendPacket5 0x4422⟩], [
      ⟨0, 1, extendPacket5 0x10a3⟩,
      ⟨0, 2, extendPacket5 0x4443⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x19e1⟩,
      ⟨1, 3, extendPacket5 0x408b⟩,
      ⟨1, 6, extendPacket5 0x408b⟩,
      ⟨2, 3, extendPacket5 0x4e2⟩,
      ⟨2, 4, extendPacket5 0x4e2⟩,
      ⟨2, 5, extendPacket5 0x4e2⟩,
      ⟨2, 6, extendPacket5 0xda0⟩,
      ⟨3, 4, extendPacket5 0x4c8⟩,
      ⟨3, 5, extendPacket5 0x4c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x59, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x72, extendPacket5 0x6060⟩], [
      ⟨0, 1, extendPacket5 0x6001⟩,
      ⟨0, 2, extendPacket5 0x5360⟩,
      ⟨0, 3, extendPacket5 0x5002⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨0, 6, extendPacket5 0x43c3⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 5, extendPacket5 0x6001⟩,
      ⟨1, 6, extendPacket5 0x348⟩,
      ⟨2, 3, extendPacket5 0x1441⟩,
      ⟨2, 5, extendPacket5 0x780⟩,
      ⟨2, 6, extendPacket5 0xda0⟩,
      ⟨3, 5, extendPacket5 0x4c8⟩,
      ⟨3, 6, extendPacket5 0x4c8⟩,
      ⟨5, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2b, extendPacket5 0xb, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x42, extendPacket5 0x4422⟩], [
      ⟨0, 1, extendPacket5 0x5002⟩,
      ⟨0, 2, extendPacket5 0x54e0⟩,
      ⟨0, 3, extendPacket5 0x5002⟩,
      ⟨1, 2, extendPacket5 0x5940⟩,
      ⟨1, 3, extendPacket5 0x2a⟩,
      ⟨1, 6, extendPacket5 0x408b⟩,
      ⟨2, 3, extendPacket5 0x1441⟩,
      ⟨2, 6, extendPacket5 0xda0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 290 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 290 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290
