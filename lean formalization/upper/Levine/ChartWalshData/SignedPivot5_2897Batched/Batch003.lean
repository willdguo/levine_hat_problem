import Levine.ChartWalshData.SignedPivot5_2897Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2897 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2897 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0xa600a600a600a6007300d101220191], 3, ![
    ⟨extendPacket1 0x10001000100010003003301750033, extendPacket1 0x5555555555555555333333034c1d3303⟩,
    ⟨extendPacket1 0x19301930193019301b3013f0027013e, extendPacket1 0x4767476747674767474354bb4b6f01ee⟩,
    ⟨extendPacket1 0x1a901a901a901a900c6019a01cf019b, extendPacket1 0x5eb15eb15eb15eb10b5e6db241cb38e7⟩], [
    ⟨8, [
      ⟨extendPacket1 0x1930193019301930003010c0027010d, extendPacket1 0x20002000200020001000300020003, extendPacket1 0x4422442244224422222202a8094210a4⟩,
      ⟨extendPacket1 0x1a801a801a801a801b3019a00ba019b, extendPacket1 0x50005000500050002000400050004, extendPacket1 0x1e001e001e001e0424208a2094210a4⟩,
      ⟨extendPacket1 0x3a003a003a003a01b000960027010d, extendPacket1 0x60006000600060003000700020003, extendPacket1 0x94209420942094260600a0a00000000⟩,
      ⟨extendPacket1 0x3b003b003b003b0003010c0027010d, extendPacket1 0x70007000700070001000300020003, extendPacket1 0x4c804c804c804c800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x276127612761276163320da608881cb6⟩,
      ⟨0, 2, extendPacket1 0x6a0b6a0b6a0b6a0b41411e00096a140a⟩,
      ⟨1, 2, extendPacket1 0x4a304a304a304a301b119ac354a02b6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2897 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2897 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897
