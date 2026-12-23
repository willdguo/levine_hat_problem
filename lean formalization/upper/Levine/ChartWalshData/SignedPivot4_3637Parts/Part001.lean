import Levine.ChartWalshData.SignedPivot4_3637Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3637) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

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

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200800000000000000000000000000000000000002000000000000008002, 0x400000000000000000000000000000040000000000000c000, 0x4000000000000000000000000000000000000000000004000, 0x4000000000000000000000000000000000000000000000000000100000, 0x24000000000000000000000000000000000000002400000000000000000, 0x24000000004000000000000000000000000000000040000000000000000, 0x204800000004000000000000000000000000000000040000000000108002, 0x2000000000000008000, 0x0, 0x0, 0x200800000000000000000000000000000000000000400000000000008002, 0x20000000000000000000000000000000000000002400000000000100000, 0x200800000000000000000000000000000000000000000000000000008002, 0x40000000000004000, 0x20000000000000000000000000000000000000000040000000000104000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3637 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3637 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637
