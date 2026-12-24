import Levine.ChartWalshData.SignedPivot4_3301Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3301) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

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

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000002000000000000000000000808020282028, 0x40000004000000000808448480008, 0x100040000004000000000000400002020, 0x2000000000000000400000101060600060, 0x20000000000000000000000400000101000000048, 0x100000000000000000000000008000028, 0x0, 0x140021000000, 0x100000000000000000000148041200100, 0x8000000100, 0x20000002000000000000000000000000008400000, 0x100000000004000400000041001200040, 0x4000400000841021482140, 0x2000040000000000000000800400080100, 0x20000000000040000000000000000000448002000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301


namespace Levine.ChartWalshPrice.SignedPivot4_3301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3301 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3301 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3301
