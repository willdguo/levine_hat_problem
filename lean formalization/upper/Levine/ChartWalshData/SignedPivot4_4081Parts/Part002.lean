import Levine.ChartWalshData.SignedPivot4_4081Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4081) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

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

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000000200020000000000aa2aaaa8, 0x400000000000000000000000040000000000000cc4ccccc, 0x1000000100000000000000000000000000000000000000000006666, 0x10000000000000000000000000400000000000007070b0f0, 0x1000000040000000000000000000000000000000000000000005a5a, 0x1c1c3c3c, 0x20000000000000000000000000000020002000000000002029694, 0x10000000000000000000000000000000200020010000400fe00e300, 0x1000040051aa05aa, 0x200001000000000000000000000000000000010000004128c23cc, 0x40000000000000000000000004000001000000499468166, 0x2000004000000000000000000000000000000001004000fb007f0, 0x1000000000000000000000000040000000100400a05aa152, 0x10000000000000000000000000000000200020000100004c31cc314, 0x10000440966196]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4081 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4081 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081
