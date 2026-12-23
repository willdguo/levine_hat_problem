import Levine.ChartWalshData.SignedPivot3_565Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket5 0x11, extendPacket5 0x5541⟩,
    ⟨extendPacket5 0x6a, extendPacket5 0x3c82⟩,
    ⟨extendPacket5 0x7c, extendPacket5 0x2288⟩,
    ⟨extendPacket5 0x28, extendPacket5 0x7ec4⟩,
    ⟨extendPacket5 0x38, extendPacket5 0x7ed0⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x2420⟩], [
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x1, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x2a, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x2d, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x10dc⟩,
      ⟨0, 2, extendPacket5 0x1089⟩,
      ⟨0, 3, extendPacket5 0x55⟩,
      ⟨0, 5, extendPacket5 0x1475⟩,
      ⟨1, 2, extendPacket5 0x9e⟩,
      ⟨1, 3, extendPacket5 0x9e⟩,
      ⟨1, 5, extendPacket5 0x14be⟩,
      ⟨2, 3, extendPacket5 0x9e⟩,
      ⟨2, 5, extendPacket5 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x19, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x1e, extendPacket5 0x606⟩], [
      ⟨0, 1, extendPacket5 0x563⟩,
      ⟨0, 2, extendPacket5 0x7e1⟩,
      ⟨0, 3, extendPacket5 0x19f⟩,
      ⟨0, 4, extendPacket5 0x101⟩,
      ⟨1, 3, extendPacket5 0x9e⟩,
      ⟨1, 4, extendPacket5 0xcb⟩,
      ⟨2, 3, extendPacket5 0x2d7⟩,
      ⟨2, 4, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17, extendPacket5 0x1f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x33, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x34, extendPacket5 0x78⟩], [
      ⟨0, 1, extendPacket5 0x4fc⟩,
      ⟨0, 2, extendPacket5 0x4a9⟩,
      ⟨0, 3, extendPacket5 0xcb⟩,
      ⟨0, 4, extendPacket5 0x9e⟩,
      ⟨0, 5, extendPacket5 0x1475⟩,
      ⟨1, 2, extendPacket5 0x9e⟩,
      ⟨1, 3, extendPacket5 0xcb⟩,
      ⟨1, 4, extendPacket5 0x55⟩,
      ⟨1, 5, extendPacket5 0x14be⟩,
      ⟨2, 3, extendPacket5 0xcb⟩,
      ⟨2, 4, extendPacket5 0x55⟩,
      ⟨2, 5, extendPacket5 0x4a9⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x45, extendPacket5 0xd, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x22, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x2b, extendPacket5 0x2121⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x2c, extendPacket5 0x5028⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x32, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x6a, extendPacket5 0x2, extendPacket5 0x3480⟩], [
      ⟨0, 1, extendPacket5 0x5de9⟩,
      ⟨0, 2, extendPacket5 0x519d⟩,
      ⟨0, 3, extendPacket5 0x5002⟩,
      ⟨0, 4, extendPacket5 0x4422⟩,
      ⟨0, 5, extendPacket5 0x317d⟩,
      ⟨1, 2, extendPacket5 0xc21⟩,
      ⟨1, 3, extendPacket5 0x2828⟩,
      ⟨1, 4, extendPacket5 0x462⟩,
      ⟨1, 5, extendPacket5 0x2828⟩,
      ⟨2, 5, extendPacket5 0x4a9⟩,
      ⟨4, 5, extendPacket5 0x462⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3c, extendPacket5 0x24, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x35, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x7b, extendPacket5 0x3, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x39, extendPacket5 0x9, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x3e, extendPacket5 0xe, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0xcb⟩,
      ⟨0, 2, extendPacket5 0x463e⟩,
      ⟨0, 3, extendPacket5 0x4015⟩,
      ⟨0, 5, extendPacket5 0x307c⟩,
      ⟨1, 2, extendPacket5 0xea3⟩,
      ⟨1, 3, extendPacket5 0x2277⟩,
      ⟨1, 4, extendPacket5 0x2c81⟩,
      ⟨1, 5, extendPacket5 0x3c08⟩,
      ⟨2, 3, extendPacket5 0x2d7⟩,
      ⟨2, 4, extendPacket5 0xcb⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x462⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 565 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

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

end Levine.ChartWalshPrice.SignedPivot3_565
