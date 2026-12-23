import Levine.ChartWalshData.SignedPivot4_1837Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1837) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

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

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000000000020000000000280082, 0x40080, 0x10000000000000000000000000000000000000000000000000002, 0x200040, 0x10000000000000000000000000000000000000000000000080042, 0x0, 0x20000000000000000000000000000000000020000000000040002, 0x0, 0x20000000000000000000000000000000000000000000000280080, 0x40080, 0x10000000000000000000000000000000000020000000000000000, 0x200040, 0x10000000000000000000000000000000000020000000000080040, 0x0, 0x20000000000000000000000000000000000000000000000040000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1837 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1837 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837
