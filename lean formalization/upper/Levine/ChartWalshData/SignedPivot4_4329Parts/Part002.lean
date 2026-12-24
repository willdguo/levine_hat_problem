import Levine.ChartWalshData.SignedPivot4_4329Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4329) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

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

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000000000200020000000202008002, 0x4000004000000000000000000000000000000000000000000000000c000, 0x20040000000000000000000000000000000200000000000000000002, 0x0, 0x40000000000000000000000000000000000020000000200004000, 0x0, 0x40000000000000000000000000000000000000000000000000002000000, 0x3000000000000000000000000000000000000000000080000200c000, 0x20000000001000000, 0x30040000000000000000000000000000000000000000000001400000, 0x40000000000000000000000000000000000000000000000800201408000, 0x10040000000000000000000000000000000000000000000001400000, 0x40000000000000000000000000000000200020000800001400002, 0x40010000000000000000000000000000000000000000000800002000000, 0x200000000000201004002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4329 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4329 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329
