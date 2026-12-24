import Levine.ChartWalshData.SignedPivot4_3017Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3017) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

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

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000000800000008228a000088a8088a80a2, 0x4000000000000000000080000000800cc0000848c4c4c8484, 0x1000000000000004000000000000000000000000000000000000042400000026, 0x1000000000000000000000000000000000000000100030c00000803040d08060, 0x10000000012480000081000000042, 0x2000000000000040000000000000000000100000000300c0000000000140424, 0x4000000000000000000000000100012860000000004128006, 0x1000000000000000000000000001000230000008c004c008c00, 0x100000000000010000000000000000000001000000000000000004a2448a04a2, 0x100000000000000000084000c0080, 0x200000000000000000000000000000000000000100001460000882608420822, 0x200000000000100000000000000000000000000000003c000000c300c900c60, 0x100000000000000000000080000000820420000841a04528442, 0x1000000000000000000000000000000000080000000802040000002840140020, 0x21840000080248120802]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3017 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3017 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017
