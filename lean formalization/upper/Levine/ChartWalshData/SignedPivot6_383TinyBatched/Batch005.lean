import Levine.ChartWalshData.SignedPivot6_383TinyBatched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 6 383 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns6 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 6 383 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 6 383 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 383 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x8700d3, 0x13901e5, 0x168], 3, ![
    ⟨extendPacket0 0x60342, extendPacket0 0x1e1e1f06⟩,
    ⟨extendPacket0 0xb0270, extendPacket0 0x4cb36d74⟩,
    ⟨extendPacket0 0x1303a1, extendPacket0 0x33372f25⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd03a1, extendPacket0 0x30004, extendPacket0 0x2a80505⟩,
      ⟨extendPacket0 0x130293, extendPacket0 0x40007, extendPacket0 0x33000505⟩,
      ⟨extendPacket0 0x1503a1, extendPacket0 0x50004, extendPacket0 0x5280000⟩,
      ⟨extendPacket0 0x1803a1, extendPacket0 0x60004, extendPacket0 0x55000000⟩,
      ⟨extendPacket0 0x1e03a1, extendPacket0 0x70004, extendPacket0 0x61800000⟩], [
      ⟨0, 1, extendPacket0 0x77690ba5⟩,
      ⟨0, 2, extendPacket0 0x22294cf1⟩,
      ⟨1, 2, extendPacket0 0x20a01e89⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_383
