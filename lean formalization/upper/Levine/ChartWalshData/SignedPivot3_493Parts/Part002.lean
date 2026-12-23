import Levine.ChartWalshData.SignedPivot3_493Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 493) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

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

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 16 ![0x20000000000000aaaaaaaaaaaa, 0xccccccccc8cc, 0x20000000000000666600002266, 0x20004000000000d070f0f0f0f0, 0x400000000525a00001a5a, 0x2000040000000014383c3c383c, 0x4000000000000082969294, 0xbf00ef00f700, 0x10000000000000000112805aa, 0x330c234c23cc, 0x1000000000000992619669966, 0x100040000000007b00f7007f0, 0x4000000000841aa15aa55a, 0x1004000000000c33cc33c433c, 0x400000000419629140996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 493 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 493 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493
