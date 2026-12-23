import Levine.ChartWalshData.SignedPivot4_3319Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3319) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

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

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x80000800200002000008002000020000000000000000200000, 0x800000000000008000000000000000000000000000000, 0x0, 0x200000000000000000000000000000000000200000, 0x0, 0x4001000, 0x80000000000002000000002000020000000000000004001000, 0x4000000000000000000020000000000000000000000, 0x1200000, 0x80000004200000000000100000000000000000000001001000, 0x2000000102000000000000000000000001000, 0x80000000000000000008000000000000000010000005200000, 0x804000002000000002000000000000010000004000000, 0x800000000000000100000020000000010000000000000, 0x4200000000008100000000000000010000001000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3319 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3319 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319
