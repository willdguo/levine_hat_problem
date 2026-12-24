import Levine.ChartWalshData.SignedPivot4_3880Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3880) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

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

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000000000000000000000000002a00000000008a00a800, 0x80000000000000000000000000000088440000000008448844, 0x22440000000000002040, 0x800000000000000000000000000000a0500000000000502050, 0xa400000000000000850, 0x1000028040000000000142814, 0x80000000000000000000000001000002140000000082000010, 0x10000000000000080000000000008008000, 0x0, 0x1000000000000000402440004, 0x10000000001000000000000000488008000, 0x10000002500000, 0x10000000000000000100010000080000000, 0x10000000000000080100010000400140004, 0x10000400000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880


namespace Levine.ChartWalshPrice.SignedPivot4_3880

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3880 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3880 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3880
