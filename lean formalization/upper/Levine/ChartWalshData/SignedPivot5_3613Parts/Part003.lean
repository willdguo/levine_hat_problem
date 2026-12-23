import Levine.ChartWalshData.SignedPivot5_3613Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 5 (fastColumn 5 3613) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 5 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x20000000000000000000000200828008088000, 0x400000000000000000000000000000000008000, 0x1000000000000000000000420000000000000000000000200000000000000, 0x20000000000000000000001010808000008000, 0x1000000000000000000000000000000000000000000000000020000000000, 0x420000000000000000000001010000008080000, 0x400000000000000000000000000000000008000, 0x1200820008000100, 0x8000080000, 0x1000000000000000000000000000000000000000000001200000000000100, 0x0, 0x1000000000000000000000000000000000000000001000010028000000100, 0x1000000800000000000, 0x1000010000000080100, 0x1000000000008000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3613 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3613 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613
