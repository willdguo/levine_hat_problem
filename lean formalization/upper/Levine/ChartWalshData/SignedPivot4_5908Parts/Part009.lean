import Levine.ChartWalshData.SignedPivot4_5908Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_5908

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

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x3], 7, ![
    ⟨extendPacket5 0x63, extendPacket5 0x3403⟩,
    ⟨extendPacket5 0xd4, extendPacket5 0x3e08⟩,
    ⟨extendPacket5 0xe8, extendPacket5 0x3880⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x4624⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x4030⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x640⟩,
    ⟨extendPacket5 0xe0, extendPacket5 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket5 0x63, extendPacket5 0x1, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0xb7, extendPacket5 0x3, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x15, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x32, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x44, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x3e8a⟩,
      ⟨0, 2, extendPacket5 0x54d⟩,
      ⟨0, 3, extendPacket5 0x4120⟩,
      ⟨0, 4, extendPacket5 0x20bd⟩,
      ⟨0, 5, extendPacket5 0x3000⟩,
      ⟨1, 2, extendPacket5 0x1e00⟩,
      ⟨1, 3, extendPacket5 0x4120⟩,
      ⟨1, 4, extendPacket5 0x579⟩,
      ⟨1, 5, extendPacket5 0x1089⟩,
      ⟨1, 6, extendPacket5 0x1e00⟩,
      ⟨2, 3, extendPacket5 0x4120⟩,
      ⟨2, 4, extendPacket5 0x34⟩,
      ⟨3, 5, extendPacket5 0x4120⟩,
      ⟨4, 5, extendPacket5 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc0, extendPacket5 0x8, extendPacket5 0x4224⟩,
      ⟨extendPacket5 0xfc, extendPacket5 0xe, extendPacket5 0x408c⟩,
      ⟨extendPacket5 0x60, extendPacket5 0x50, extendPacket5 0x330⟩,
      ⟨extendPacket5 0x5c, extendPacket5 0x56, extendPacket5 0x198⟩], [
      ⟨0, 3, extendPacket5 0x1688⟩,
      ⟨0, 6, extendPacket5 0x1688⟩,
      ⟨1, 3, extendPacket5 0x5c6c⟩,
      ⟨1, 4, extendPacket5 0x8bc⟩,
      ⟨1, 6, extendPacket5 0x1d4c⟩,
      ⟨2, 3, extendPacket5 0x4ae4⟩,
      ⟨2, 4, extendPacket5 0x8bc⟩,
      ⟨2, 6, extendPacket5 0xbc4⟩,
      ⟨3, 4, extendPacket5 0x4120⟩,
      ⟨3, 6, extendPacket5 0x4258⟩,
      ⟨4, 6, extendPacket5 0x426c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8b, extendPacket5 0x5, extendPacket5 0x483⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x27, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x1e03⟩,
      ⟨0, 2, extendPacket5 0x1d4c⟩,
      ⟨0, 5, extendPacket5 0x168b⟩,
      ⟨1, 2, extendPacket5 0x15c4⟩,
      ⟨1, 5, extendPacket5 0x1801⟩,
      ⟨2, 5, extendPacket5 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 5908 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5908 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 5908 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908
