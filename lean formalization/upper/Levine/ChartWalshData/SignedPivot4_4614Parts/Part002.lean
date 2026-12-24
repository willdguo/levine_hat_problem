import Levine.ChartWalshData.SignedPivot4_4614Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4614) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000080000000000000828aaa828a8a, 0x80004000800000c0c8c8c0c8c8, 0x100000000000000000000000000000000102000000424200004242, 0x200010001000000000000000000000008000400080000040c0e04040d0, 0x10000000000000000000000000000102000000424a00004850, 0x800000800, 0x80000000000000000082020080, 0x1000000020000008300eb00c300, 0x8000000000410201a0, 0x20001000100000000000000000000000000001000000000380034002c0, 0x10000000000000000000000100004000000000800289408020, 0x10000000002c003c001f0, 0x10000000000000000000000000010000400000000001422140015a, 0x100000002000000400042000128, 0x2000000000000000000000000000000000000000800000418241824182]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4614 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4614 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614
