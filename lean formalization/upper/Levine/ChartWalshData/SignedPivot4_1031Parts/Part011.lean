import Levine.ChartWalshData.SignedPivot4_1031Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1031 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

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

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket6 0x71, extendPacket6 0x5001⟩,
    ⟨extendPacket6 0x24, extendPacket6 0x7828⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x7a80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x50⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x500⟩,
    ⟨extendPacket6 0xb2, extendPacket6 0x4e02⟩], [
    ⟨16, [
      ⟨extendPacket6 0x24, extendPacket6 0x2, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x45, extendPacket6 0xb, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x11, extendPacket6 0x5050⟩,
      ⟨extendPacket6 0x41, extendPacket6 0x19, extendPacket6 0x55⟩,
      ⟨extendPacket6 0xd3, extendPacket6 0x49, extendPacket6 0x606⟩,
      ⟨extendPacket6 0xd7, extendPacket6 0x5b, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x182b⟩,
      ⟨0, 2, extendPacket6 0xa08⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨0, 6, extendPacket6 0x5280⟩,
      ⟨1, 3, extendPacket6 0x28⟩,
      ⟨1, 4, extendPacket6 0x1803⟩,
      ⟨1, 6, extendPacket6 0x5782⟩,
      ⟨2, 4, extendPacket6 0xa08⟩,
      ⟨3, 4, extendPacket6 0x50⟩,
      ⟨4, 6, extendPacket6 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1d, extendPacket6 0x7, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x15, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x23, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x31, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0xda, extendPacket6 0x54, extendPacket6 0x2442⟩,
      ⟨extendPacket6 0xd2, extendPacket6 0x70, extendPacket6 0x942⟩], [
      ⟨0, 1, extendPacket6 0x2802⟩,
      ⟨0, 5, extendPacket6 0x502⟩,
      ⟨1, 2, extendPacket6 0x388b⟩,
      ⟨1, 4, extendPacket6 0x3001⟩,
      ⟨1, 5, extendPacket6 0x388b⟩,
      ⟨1, 6, extendPacket6 0x2d00⟩,
      ⟨2, 4, extendPacket6 0x2d2⟩,
      ⟨2, 6, extendPacket6 0x502⟩,
      ⟨4, 5, extendPacket6 0x50⟩,
      ⟨4, 6, extendPacket6 0x780⟩,
      ⟨5, 6, extendPacket6 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x48, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x21, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0xfa, extendPacket6 0x44, extendPacket6 0x3480⟩,
      ⟨extendPacket6 0xde, extendPacket6 0x46, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0xd6, extendPacket6 0x62, extendPacket6 0x1122⟩], [
      ⟨0, 2, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x5500⟩,
      ⟨1, 2, extendPacket6 0x10a1⟩,
      ⟨1, 5, extendPacket6 0x15a3⟩,
      ⟨1, 6, extendPacket6 0x2d00⟩,
      ⟨2, 6, extendPacket6 0x502⟩,
      ⟨5, 6, extendPacket6 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xd, extendPacket6 0xf, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x12, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x1d, extendPacket6 0x55⟩,
      ⟨extendPacket6 0xdb, extendPacket6 0x6d, extendPacket6 0x186⟩,
      ⟨extendPacket6 0xdf, extendPacket6 0x7f, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x4829⟩,
      ⟨0, 2, extendPacket6 0xa08⟩,
      ⟨0, 4, extendPacket6 0x10d9⟩,
      ⟨0, 6, extendPacket6 0x5280⟩,
      ⟨1, 2, extendPacket6 0x2aa⟩,
      ⟨1, 3, extendPacket6 0x28⟩,
      ⟨1, 4, extendPacket6 0x187b⟩,
      ⟨1, 5, extendPacket6 0x502⟩,
      ⟨1, 6, extendPacket6 0x5782⟩,
      ⟨2, 4, extendPacket6 0x8da⟩,
      ⟨3, 4, extendPacket6 0x50⟩,
      ⟨4, 5, extendPacket6 0x502⟩,
      ⟨4, 6, extendPacket6 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x55, extendPacket6 0x3, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x39, extendPacket6 0x5, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x1a, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x1f, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x24, extendPacket6 0x780⟩,
      ⟨extendPacket6 0xf2, extendPacket6 0x60, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0xe7, extendPacket6 0x43, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x8b, extendPacket6 0x45, extendPacket6 0x483⟩], [
      ⟨0, 1, extendPacket6 0x3001⟩,
      ⟨0, 2, extendPacket6 0x282⟩,
      ⟨0, 3, extendPacket6 0x408b⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨0, 5, extendPacket6 0x5002⟩,
      ⟨0, 6, extendPacket6 0x1709⟩,
      ⟨1, 2, extendPacket6 0x388b⟩,
      ⟨1, 3, extendPacket6 0x2088⟩,
      ⟨1, 4, extendPacket6 0x2088⟩,
      ⟨1, 5, extendPacket6 0x1803⟩,
      ⟨1, 6, extendPacket6 0x6a23⟩,
      ⟨2, 3, extendPacket6 0x88a⟩,
      ⟨2, 4, extendPacket6 0x88a⟩,
      ⟨2, 5, extendPacket6 0x780⟩,
      ⟨2, 6, extendPacket6 0x158b⟩,
      ⟨5, 6, extendPacket6 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x2c, extendPacket6 0x26, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x29, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2b, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0xa2, extendPacket6 0x48, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x86, extendPacket6 0x4a, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x4829⟩,
      ⟨0, 2, extendPacket6 0xa08⟩,
      ⟨0, 5, extendPacket6 0x502⟩,
      ⟨0, 6, extendPacket6 0x5280⟩,
      ⟨1, 2, extendPacket6 0x28⟩,
      ⟨1, 3, extendPacket6 0x28⟩,
      ⟨1, 5, extendPacket6 0x502⟩,
      ⟨1, 6, extendPacket6 0x5782⟩,
      ⟨2, 5, extendPacket6 0x502⟩,
      ⟨3, 5, extendPacket6 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
