import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 6 408 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns6 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 6 408 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408


namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408


namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 6 408 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408


namespace Levine.ChartWalshPrice.SignedPivot6_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 408 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 10 0 [0x152, 0xa5, 0xc9], 3, ![
    ⟨extendPacket0 0x173, extendPacket0 0x2227⟩,
    ⟨extendPacket0 0x1c4, extendPacket0 0x6d38⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x6e80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x148, extendPacket0 0x4, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x5, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0x72c0⟩,
      ⟨0, 2, extendPacket0 0x3cf8⟩,
      ⟨1, 2, extendPacket0 0x3261⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_408
