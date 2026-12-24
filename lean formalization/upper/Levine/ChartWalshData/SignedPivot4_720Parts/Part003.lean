import Levine.ChartWalshData.SignedPivot4_720Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 720) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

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

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x82000000000000000000000000000000008228022800, 0x400000000000000000000000000000000480004008c0, 0x42000000000000000000000000000000040200002440, 0xc01000000000000010000000100000001080004020c0, 0x42100000000000001000000000000000000000020040, 0x100028002400, 0x10000000000000000080, 0x83000000000000000000000010000000140028000800, 0x80000000000000000000000000002048200020480, 0x3080000000000001000000000000000108000400080, 0x1000000010000002000208400800, 0x40008400400, 0x81080000000000000000000000000002040000420000, 0x2180000000000000000000000000000000000000000, 0x1100000000000000000000000000002008028000080]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 720 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 720 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720
