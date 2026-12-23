import Levine.ChartWalshData.SignedPivot4_1472Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1472


namespace Levine.ChartWalshPrice.SignedPivot4_1472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1472 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1472


namespace Levine.ChartWalshPrice.SignedPivot4_1472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1472 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xe4], 6, ![
    ⟨extendPacket0 0xa2, extendPacket0 0x2026⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x3080⟩,
    ⟨extendPacket0 0x71, extendPacket0 0x5c11⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x4640⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x4f00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6a, extendPacket0 0x3, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x7, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x11, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x302f⟩,
      ⟨0, 2, extendPacket0 0x68ca⟩,
      ⟨0, 4, extendPacket0 0x20a6⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x3920⟩,
      ⟨2, 3, extendPacket0 0xc62⟩,
      ⟨3, 4, extendPacket0 0x4422⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1472


namespace Levine.ChartWalshPrice.SignedPivot4_1472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1472 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1472 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1472
