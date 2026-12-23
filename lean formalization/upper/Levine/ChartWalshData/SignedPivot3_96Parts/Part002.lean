import Levine.ChartWalshData.SignedPivot3_96Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 96) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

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

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 16 ![0x8a88aaaaaaaa, 0xcc8ccccc88cc, 0x420400000206, 0x5010f0f0b0f0, 0x1a5a1a1a, 0x1c182c2c081c, 0x6860202, 0x200df00ff00bf00, 0x2558a11aa15aa, 0x200138c23cc23cc, 0x2990689668966, 0x2000f100ff00ff0, 0x2050aa55a2552, 0x20043104228833c, 0x2490201862996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 96 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 96 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96
