import Levine.ChartWalshData.SignedPivot4_2936Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2936) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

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

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa000000000000000000000000000000000000000a00000a0000a02a080, 0x40000000000000000004800000800408400004, 0x8000000000000000000040000000000000000004200000200400002004, 0x2000000000000000000000000000000000000000000000000000400000, 0x0, 0x10010000000000000000004000000000000000004, 0x10010000000000000000004000000000002028084, 0xa0000a00a000, 0x0, 0x40000000000000000000000000200400002180, 0x2000000000000000000040000000000000000000000000800408420100, 0x10000000000000000000001a00000000000000180, 0x8000000000000000010000000000000000000001000000000000420100, 0x2000000000000000000010000000000000000001200000000002008000, 0x8000000000000000000010000000000000000001800000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936


namespace Levine.ChartWalshPrice.SignedPivot4_2936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2936 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2936 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2936
