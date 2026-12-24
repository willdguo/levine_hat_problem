import Levine.ChartWalshData.SignedPivot4_4596Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000200000080000000000000a2a8288aaa22, 0x400000000400000008000000080000084c44c8c8c44, 0x10000000000000000000002000000264600000646, 0x10000000000000400000008000000080000030207090b050, 0x2000000100a00001252, 0x100004000000000000000000000000000000200038140424, 0x10002000200000080000000000000000004860606, 0x10000400000000000000010000000200000083006d00ab00, 0x100020002000000000000008000000000550a0100, 0x100000000000004000000000000000000000124c010c1140, 0x100000000000000916619069960, 0x400000000400000000000000000000004d005100270, 0x100000000000001000000000000008552251aa050, 0x100000002000000813840180200, 0x2000200000000000000800000009068160000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 4596 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4596 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4596 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596
