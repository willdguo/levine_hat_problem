import Levine.ChartWalshData.SignedPivot4_3229Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3229) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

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

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000080000000a0a00000000000000000000000000200000a8a80a0aa0a0, 0x8000000000800000000000000000000000000000000848448488080, 0x2000000000000020000000000000000000000000000200000242400002420, 0x1000000000000000000080205040a0a0, 0x80800000000, 0x20200000000000010000000000000000000000008182024, 0x80800000000000000000000000000000000000012128484, 0x1a0000000000000010000000000000000000ad005a00a500, 0x588400a05a0, 0x120800000000000010000000000000000000218402480184, 0x180200000000000000000000000000000000812418428024, 0x2000000000000100a000000000000000000000000002000000da00a5005a0, 0x80000001a000000000000000000000000000000000025080052a500, 0x2000008000000180000000000000000000000000000200000812442188120, 0x120800000000000000000000000000000000218448122180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229


namespace Levine.ChartWalshPrice.SignedPivot4_3229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3229 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3229 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3229
