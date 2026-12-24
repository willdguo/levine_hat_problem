import Levine.ChartWalshData.SignedPivot4_1031Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 1031 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x22], 7, ![
    ⟨extendPacket5 0xd1, extendPacket5 0x7861⟩,
    ⟨extendPacket5 0x84, extendPacket5 0x5048⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7a80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0xb2, extendPacket5 0x4e02⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x500⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x2830⟩], [
    ⟨16, [
      ⟨extendPacket5 0xd, extendPacket5 0xf, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0xfa, extendPacket5 0x14, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x1a, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x23, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0x23, extendPacket5 0x31, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x388b⟩,
      ⟨0, 2, extendPacket5 0x2ac9⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨0, 4, extendPacket5 0x3553⟩,
      ⟨0, 5, extendPacket5 0x2091⟩,
      ⟨1, 2, extendPacket5 0x8da⟩,
      ⟨1, 4, extendPacket5 0x2cb⟩,
      ⟨1, 5, extendPacket5 0x502⟩,
      ⟨2, 3, extendPacket5 0x893⟩,
      ⟨2, 4, extendPacket5 0xd91⟩,
      ⟨2, 5, extendPacket5 0xa11⟩,
      ⟨3, 4, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xdc, extendPacket5 0xe, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0xd4, extendPacket5 0x2a, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0xf2, extendPacket5 0x30, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x3e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x57, extendPacket5 0x140a⟩], [
      ⟨0, 1, extendPacket5 0x4818⟩,
      ⟨0, 2, extendPacket5 0x181a⟩,
      ⟨0, 3, extendPacket5 0x58d8⟩,
      ⟨0, 4, extendPacket5 0x7d02⟩,
      ⟨0, 5, extendPacket5 0x38c2⟩,
      ⟨0, 6, extendPacket5 0x10c0⟩,
      ⟨1, 3, extendPacket5 0x49⟩,
      ⟨1, 4, extendPacket5 0x780⟩,
      ⟨1, 5, extendPacket5 0x54b⟩,
      ⟨1, 6, extendPacket5 0x49⟩,
      ⟨2, 4, extendPacket5 0x780⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x282⟩,
      ⟨3, 5, extendPacket5 0x502⟩,
      ⟨4, 5, extendPacket5 0x502⟩,
      ⟨4, 6, extendPacket5 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd1, extendPacket5 0x1, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x55, extendPacket5 0x3, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x7, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x15, extendPacket5 0x40a1⟩], [
      ⟨0, 1, extendPacket5 0x2833⟩,
      ⟨0, 2, extendPacket5 0x4238⟩,
      ⟨0, 4, extendPacket5 0x52b1⟩,
      ⟨1, 2, extendPacket5 0x1089⟩,
      ⟨2, 4, extendPacket5 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x24, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x2b, extendPacket5 0x528⟩,
      ⟨extendPacket5 0x4c, extendPacket5 0x46, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0x181a⟩,
      ⟨0, 2, extendPacket5 0x181a⟩,
      ⟨0, 3, extendPacket5 0x78⟩,
      ⟨0, 5, extendPacket5 0x57a⟩,
      ⟨0, 6, extendPacket5 0x1862⟩,
      ⟨1, 2, extendPacket5 0x1a98⟩,
      ⟨1, 3, extendPacket5 0x49⟩,
      ⟨1, 5, extendPacket5 0x54b⟩,
      ⟨1, 6, extendPacket5 0x49⟩,
      ⟨2, 5, extendPacket5 0x780⟩,
      ⟨2, 6, extendPacket5 0x1aa9⟩,
      ⟨3, 5, extendPacket5 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x4, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x4d, extendPacket5 0x2f, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x4a, extendPacket5 0x2828⟩], [
      ⟨0, 1, extendPacket5 0x3018⟩,
      ⟨0, 2, extendPacket5 0x329a⟩,
      ⟨0, 3, extendPacket5 0x2802⟩,
      ⟨0, 5, extendPacket5 0x78⟩,
      ⟨0, 6, extendPacket5 0x3060⟩,
      ⟨1, 2, extendPacket5 0x1a98⟩,
      ⟨1, 5, extendPacket5 0x49⟩,
      ⟨1, 6, extendPacket5 0x49⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨2, 6, extendPacket5 0x182b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x45, extendPacket5 0xb, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x42, extendPacket5 0x2828⟩], [
      ⟨0, 1, extendPacket5 0x181a⟩,
      ⟨0, 2, extendPacket5 0x1862⟩,
      ⟨0, 3, extendPacket5 0x287a⟩,
      ⟨0, 6, extendPacket5 0x3060⟩,
      ⟨1, 2, extendPacket5 0x1853⟩,
      ⟨1, 3, extendPacket5 0x49⟩,
      ⟨1, 6, extendPacket5 0x49⟩,
      ⟨2, 6, extendPacket5 0x182b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
