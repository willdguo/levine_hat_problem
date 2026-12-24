import Levine.ChartWalshData.SignedPivot4_3035Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3035 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3035 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0xdc], 6, ![
    ⟨extendPacket0 0xd9, extendPacket0 0x6cc1⟩,
    ⟨extendPacket0 0x5c, extendPacket0 0x4e8⟩,
    ⟨extendPacket0 0x8a, extendPacket0 0x5ce2⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7ce4⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x4510⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x53, extendPacket0 0x5, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x7, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x13, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x14, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x28a3⟩,
      ⟨0, 2, extendPacket0 0x2802⟩,
      ⟨0, 4, extendPacket0 0x208a⟩,
      ⟨1, 2, extendPacket0 0x1028⟩,
      ⟨1, 4, extendPacket0 0x2e⟩,
      ⟨2, 4, extendPacket0 0x2e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035


namespace Levine.ChartWalshPrice.SignedPivot4_3035

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3035 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3035 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3035
