import Levine.ChartWalshData.SignedPivot4_1588Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1588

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

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80000000000000000020002000000aaaaaaaa8282, 0x4c4c0000000000000000000000000080004000400000ccccccccc0c4, 0x19190000000000040000000000000200000100000000666600004246, 0x80004000400000f0e0e0e0f0f0, 0x40000000000000200000100000000000042425252, 0x43c100000000000000000000000000000000000000003c2c34043434, 0x16940000000000080000000000000000020002000000000096869696, 0x40000007f000000000000000000000000000200020002000200d700c700c700, 0x400000a550000000000040000000000000080000000000002558a45aa45a2, 0x40000134c000000000000000000000000000000010000020013cc31cc03c4, 0x400000066190000000000080000000000000000004000400002994691668166, 0x40000500f00000000000000000000000000000001000002000dd00ff007c0, 0x4000000255a0000000000080000000000000000004000400002855aa552a542, 0x40000003cc30000000000000000000000000200020002000200c11cc3344104, 0x4000049960000000000040000000000000080000000000002499669966106]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1588 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1588 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588
