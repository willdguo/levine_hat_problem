import Levine.ChartWalshData.SignedPivot4_5166Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5166) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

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

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000080020000000000000000000000000000200028a2a88a2, 0x4000000000000000000000000000000000080000000400cc40ccc4, 0x200000410000000000000000000000000200002000000006462, 0x4000000000000000000000000000000000002010000000c0706060, 0x200000410000000000000000000000008000000000200004042, 0x1000040008180434, 0x200000800200000000000000000000000000000000086120412, 0x100000000000000000000000080010000400ca00e000, 0x100000400000000000000000000000000200000000044224122, 0x200000000000000000000000001000000002480004, 0x400100000800000000000000000000000000000000000288428122, 0x20000000000000000000000000000004000e7009b0, 0x4001000008000000000000000000000000000000020000805a0010, 0x100000000000000000000000002000000000c2104124, 0x100000400000000000000000000000008000002000240026880]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5166 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5166 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166
