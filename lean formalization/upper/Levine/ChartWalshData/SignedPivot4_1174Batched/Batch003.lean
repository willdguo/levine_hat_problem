import Levine.ChartWalshData.SignedPivot4_1174Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1174 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1174 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1174 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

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

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x75, 0x3a], 3, ![
    ⟨extendPacket1 0x5, extendPacket1 0x2d2d⟩,
    ⟨extendPacket1 0x23, extendPacket1 0x3363⟩,
    ⟨extendPacket1 0x41, extendPacket1 0x5355⟩], [
    ⟨8, [
      ⟨extendPacket1 0x26, extendPacket1 0x3, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x4, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x67, extendPacket1 0x7, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x52c5⟩,
      ⟨0, 2, extendPacket1 0x6a64⟩,
      ⟨1, 2, extendPacket1 0x782a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1174 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1174 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1174 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174
