import Levine.ChartWalshData.SignedPivot3_729Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 729) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 16 ![0x2aaa00000200000000000000aaaaaaa2, 0xcccc00000000004000000000ccccccc4, 0x66660000000100400000000000006462, 0x4000000000d070f0f0, 0x21a40000000100400000000000001852, 0xc3c3000000000000000000003c303c34, 0x69690000020000000000000096169696, 0x200010000000000ff00ed00, 0xaa540000000001000000000055aa45a2, 0x4c330000000100000000000033cc23c4, 0x66890000000000000000000099628966, 0x10000000000000e700ff0, 0xa15a00000000000000000000a052a552, 0x33c00000200010000000000c330c134, 0x29860000000001000000000069166916]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 729 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 729 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729
