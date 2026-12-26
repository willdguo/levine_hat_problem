import Levine.ChartWalshData.SignedPivot5_2597Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2597

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2597

namespace Levine.ChartWalshPrice.SignedPivot5_2597

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2597 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2597

namespace Levine.ChartWalshPrice.SignedPivot5_2597

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2597 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x19500b5], 3, ![
    ⟨extendPacket0 0x20002, extendPacket0 0x66666666⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0x110011, extendPacket0 0x55515551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x13000a, extendPacket0 0x50003, extendPacket0 0x22110942⟩,
      ⟨extendPacket0 0x190013, extendPacket0 0x60005, extendPacket0 0x2a802112⟩,
      ⟨extendPacket0 0x1b0019, extendPacket0 0x70006, extendPacket0 0x8912850⟩], [
      ⟨0, 1, extendPacket0 0x7ad07d02⟩,
      ⟨0, 2, extendPacket0 0x52805552⟩,
      ⟨1, 2, extendPacket0 0x42554d16⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2597

namespace Levine.ChartWalshPrice.SignedPivot5_2597

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2597 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2597 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2597

namespace Levine.ChartWalshPrice.SignedPivot5_2597

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2597 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2597

namespace Levine.ChartWalshPrice.SignedPivot5_2597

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

end Levine.ChartWalshPrice.SignedPivot5_2597
