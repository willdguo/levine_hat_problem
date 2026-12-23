import Levine.ChartWalshData.SignedPivot4_4605Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4605) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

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

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000000000080a0080aa0a0, 0x40800000400000080004000800000848448488480, 0x10002000000000000000000000000042400002420, 0x10000000000000000000008000400080000080204050a080, 0x0, 0x100000040800000400000000000000000000042000102404, 0x10002000000000080000000000000000000128484, 0x100000000800000000000100000000000000850000008100, 0x20000000000000000008000000000400a0120, 0x100000040000000400000000000000000000010400480104, 0x10000000000000100004000000000812400028124, 0x800000000000000000000000000048008500100, 0x200000000010000400000000085000012a000, 0x40000000400000100000000000000012400008104, 0x10000000000000000000000800000018448122104]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4605 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4605 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605
