import Levine.ChartWalshData.SignedPivot4_4182Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4182) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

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

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800a2000000000000002200000000, 0x80484000000000000000400440040, 0x600002040, 0xa0000000000000100000502040, 0x2000000000000000000000040, 0x424000000000000102400102000, 0x80000000000000000000040000, 0x400000000000000100002002000, 0x20080, 0x1000000000000000000000000000000000000100402442080, 0x1000000000000000000000026000000000000002400020000, 0x10000000000000000000004a0000000000000003002500080, 0x1000000000000000000080000000000000000001200122000, 0x80020000000000000001402100000, 0x86000000000000001200160080]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4182 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4182 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182
