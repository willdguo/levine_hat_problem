import Levine.ChartWalshData.SignedPivot4_2998Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2998) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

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

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa0a80000000200000002000800000008a0a2000000a0080a80a2, 0x808c0000000000080400000800000008808400008400440484c0, 0x24000000010002000000000000000000000000042000000462, 0x80800000000000000000000000001000a0a0000080b040108060, 0x8000000020000000200010000000000020000001000000042, 0x240c00000000000804000001000000002004000000000c1c0020, 0x8484000000010002000000000000100080840000000000128482, 0x250000000000000004000000000010002100000084004e000400, 0x5200000000100000000000100000000000000000420400a0580, 0x8000000010000000000000000018002080100, 0x124000000020002000200000000100001260000812000060100, 0x180000000000000040000000000000000000000003006100580, 0x100000000000800000008210000008010001a0400, 0x104000000000008000000080000000801240000812042180100, 0x2184000000020002000200000000000020060000018048160180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2998 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2998 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998
