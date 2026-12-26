import Levine.ChartWalshData.SignedPivot5_2120Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2120 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2120 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2120 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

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

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x19c005c011a0111], 3, ![
    ⟨extendPacket1 0x8500b700010002, extendPacket1 0x212d471f55556666⟩,
    ⟨extendPacket1 0x1f900e401870086, extendPacket1 0x33817508536b121e⟩,
    ⟨extendPacket1 0x1d500a101c801f0, extendPacket1 0x3429590566801954⟩], [
    ⟨8, [
      ⟨extendPacket1 0x85005301c90086, extendPacket1 0x1000300050002, extendPacket1 0x2d30030055120c⟩,
      ⟨extendPacket1 0x2c0016004f01f2, extendPacket1 0x6000500060005, extendPacket1 0x2a8140a004b3300⟩,
      ⟨extendPacket1 0xa90045004e0174, extendPacket1 0x7000600070007, extendPacket1 0x2852409001e210c⟩], [
      ⟨0, 1, extendPacket1 0x668f6caf6e5f2208⟩,
      ⟨0, 2, extendPacket1 0x69ad408b4209120d⟩,
      ⟨1, 2, extendPacket1 0x2926702d4c0531a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2120 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2120 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2120 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120
