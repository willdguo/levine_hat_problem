import Levine.ChartWalshData.SignedPivot4_2019Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2019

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

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200022820aaaaaaaa2aa2, 0x400000000000400000400000004004c44ccccc8c80cc4, 0x400000000000400000400000200006464000000006666, 0x10000000100000001000100000007070f070f07060f0, 0x100000001000000010000000000200005a5a00000a52, 0x100010000000000000000100004000000000030382c34, 0x100010000000000000000000000001014841482120696, 0x10000000100000000000100004007d007f007b006d00, 0x1000000010000000000000000000552255aa41aa450a, 0x10001000000000000100010000000314401cc11c80348, 0x100010000000000001000000000021966096608620942, 0x4000000040005700e7009700fe0, 0x400000200002552a55aa15a254a, 0x400000000000400000000000000004130c13cc3384128, 0x400000000000400000000000200026116491669126982]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2019 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2019 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2019


namespace Levine.ChartWalshPrice.SignedPivot4_2019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2019
