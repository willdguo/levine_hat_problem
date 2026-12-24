import Levine.ChartWalshData.SignedPivot4_4233Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4233 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4233 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4233 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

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

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x3c], 6, ![
    ⟨extendPacket1 0x19, extendPacket1 0x2ac1⟩,
    ⟨extendPacket1 0xfc, extendPacket1 0x1488⟩,
    ⟨extendPacket1 0xea, extendPacket1 0xa82⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x6e84⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x7ca0⟩,
    ⟨extendPacket1 0x98, extendPacket1 0x6fd0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x1, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x6, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x8d9⟩,
      ⟨0, 2, extendPacket1 0x2afb⟩,
      ⟨1, 2, extendPacket1 0x694⟩,
      ⟨2, 3, extendPacket1 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x94, extendPacket1 0x12, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x1b, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x29, extendPacket1 0x2805⟩], [
      ⟨0, 1, extendPacket1 0x28bd⟩,
      ⟨0, 3, extendPacket1 0x2cd0⟩,
      ⟨0, 4, extendPacket1 0x28bd⟩,
      ⟨0, 5, extendPacket1 0x2c81⟩,
      ⟨1, 3, extendPacket1 0xbf⟩,
      ⟨3, 4, extendPacket1 0xbf⟩,
      ⟨3, 5, extendPacket1 0xee⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233
