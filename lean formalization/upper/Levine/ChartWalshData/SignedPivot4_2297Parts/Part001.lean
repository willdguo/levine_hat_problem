import Levine.ChartWalshData.SignedPivot4_2297Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2297) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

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

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x208080020008000000, 0x4000000000000000000000000000000000000000000008000040400004040, 0x4040, 0x1000000000201090001000204040, 0x4000000000000000000000000000000001000000000000000021000004040, 0x1010040408200000, 0x0, 0x1200060000000000, 0x4000000000000000000000000000000000000000000000080008000080100, 0x1000000000001200008400080100, 0x1000000000200000000008000000, 0x290069008200100, 0x8000001000080100, 0x4000000000000000000000000000000000000000000208210000400280100, 0x8000000100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2297 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2297 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297
