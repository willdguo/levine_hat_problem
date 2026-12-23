import Levine.ChartWalshData.SignedPivot4_293Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 293) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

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

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xaa8a0000000200000002aa2aaa0aaaa8aa2a, 0x88840000000000000000884cc84c884c884c, 0x20600000002000000020000624600002246, 0x8090100010000000100020702070a0f0a070, 0x1a120000000100000000000000000a580a5a, 0x381c1000100000001000083c2838283c281c, 0x1000000000216021080908216, 0xb2001000100000001000aa00eb00a300ab00, 0x8a0000000100000000002a410a01a8012a, 0x1000100000001000224c034c2344034c, 0x900600000001000000008866884689648946, 0xa9000000000000000000a70097003f00270, 0x200000002205a2140a158a158, 0x821c0000000000000000023c0338833c831c, 0x289600000002000000022806081029942814]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 293 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 293 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293
