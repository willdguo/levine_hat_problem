import Levine.ChartWalshData.SignedPivot4_5794Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5794 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5794 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5794 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5794 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x42, 0xf5], 6, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x7c61⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x5680⟩,
    ⟨extendPacket0 0x14, extendPacket0 0x784c⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x2870⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6042⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2900⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa8, extendPacket0 0x2, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x3, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x90, extendPacket0 0x8, extendPacket0 0x2850⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x9, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x21, extendPacket0 0x1441⟩], [
      ⟨0, 1, extendPacket0 0x7a80⟩,
      ⟨0, 3, extendPacket0 0x6c53⟩,
      ⟨0, 5, extendPacket0 0x1453⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd, extendPacket0 0x7, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x25, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x1f91⟩,
      ⟨0, 2, extendPacket0 0x1990⟩,
      ⟨0, 5, extendPacket0 0x915⟩,
      ⟨1, 2, extendPacket0 0x1684⟩,
      ⟨1, 5, extendPacket0 0xb95⟩,
      ⟨2, 5, extendPacket0 0x915⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794
