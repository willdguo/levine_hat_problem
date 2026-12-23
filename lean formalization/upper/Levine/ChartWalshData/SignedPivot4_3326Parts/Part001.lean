import Levine.ChartWalshData.SignedPivot4_3326Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3326) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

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

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000020000000000000000000000000000000000000a2822a28a8a8, 0x4000000400000000084044848c848, 0x1000000000000000000040000004000000000040600006060, 0x2000000000000000000000100000000040000030906060e0e0, 0x200000000000000000000000000001000000000400000121000004848, 0x1000000000000000000000000000000000000000028282828, 0x2008000, 0x1000000000000000b7006b006900, 0x2000000200000000000000000000010000000000000001582012a01a8, 0x421482048, 0x1000000000000000000000000000000000000800600620920, 0x200000000000000000000000000040004000000790096009e0, 0x200000000000000000000000000000000004000400000a512214aa148, 0x100000000000000000004000000000000000080144328c128, 0x40000000000000000001628022800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3326 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3326 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326
