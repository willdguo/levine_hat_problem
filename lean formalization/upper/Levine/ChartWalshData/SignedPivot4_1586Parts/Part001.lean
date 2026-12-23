import Levine.ChartWalshData.SignedPivot4_1586Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1586) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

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

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x20000000000000000000008020000000008008008000000, 0x800000008000000040008008008040040, 0x100000000000000000000000100040000000000000040, 0x100040, 0x20000000000000000000008000100000000000008100040, 0x800000008000000040000000008140000, 0x100000000000000000000020000040000000000100000, 0x100020000000000000000000000020000000000010000000000, 0x800000000000000000008008200000000, 0x100000100000000000000000000000100000008018000000000, 0x200040000, 0x20000000000000000000000000100000000010000100000, 0x100000000000000000800000000000000000000000200100000, 0x100000000000000000000020000000000010000100000, 0x100000000000000000000000000000000000000000200140000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1586 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1586 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586
