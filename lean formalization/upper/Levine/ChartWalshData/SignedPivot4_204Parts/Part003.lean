import Levine.ChartWalshData.SignedPivot4_204Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x8002000200020000000000000000000000aa0aaaaaaaaa8aaa, 0x8000040004000000000000000000000400c84ccccccc8ccccc, 0x1000000010000000000000000004000000666600004666, 0x8000100000001000000000000000001000f050a0d0e0e0f070, 0x40004000000000000000000001000000000004a4a5a52, 0x200020002000000000000000000000038142c1c0c3c3c3c, 0x80000000000000000000000000000000000216868682941616, 0x2000200020000000000000000000000fb00eb00eb00eb00, 0x1000000000000000000000000000000000102418a0582418a, 0x100100000001000000000000000001000324422c422c423c4, 0x400040000000000000000000010008846884688668946, 0x1000400040000000000000000000004000a500a700af00e50, 0x100000001000000000000000000400a05a805aa45aa458, 0xc31cc33cc33cc31c, 0x1020002000200000000000000000000002916499669166914]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 204 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 204 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 204 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
