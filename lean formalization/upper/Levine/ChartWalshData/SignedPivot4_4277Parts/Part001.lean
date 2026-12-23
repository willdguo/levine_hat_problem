import Levine.ChartWalshData.SignedPivot4_4277Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4277) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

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

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa0280008000000000000000002a000000000, 0xc00000000804800080000000000000000000408404004, 0x800000000206000000000000000000000022200004004, 0xa0c00000000000000000000000a000604000, 0x400000000004800010000000000000000000200004000, 0x800000000200800010000000000000000002408300004, 0x800000000808000000000000000000000000000100004, 0xa000000, 0xa000010000000000000000000000200000, 0x400000000008000010000000000000000008402000000, 0x2000000000000000000000000200600000, 0x2000a200000, 0x400000000000000080000000000000000000200400000, 0x800000000000000080000000000000000020402300004, 0x800000000000000000000000000000000008000100004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4277 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4277 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277
