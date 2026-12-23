import Levine.ChartWalshData.SignedPivot3_499Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_499

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 499) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_499


namespace Levine.ChartWalshPrice.SignedPivot3_499

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_499


namespace Levine.ChartWalshPrice.SignedPivot3_499

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 16 ![0x80000000280aaaa0a88, 0x4000000000000000044c4cc8c4c0c, 0x10000000000000040000464400004604, 0x1000000000000000000040d0e0b05090, 0x40000000008000000424000005210, 0x41000000400, 0x40000000086960490, 0x100000000000080000004700ce004a00, 0x40000000000000000000001aa41a8, 0x4000003c023cc13c8, 0x14089661960, 0x800000005d003f001f0, 0x55085420150, 0x400000000000400004314c3244334, 0x10000000000000000000419421964004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_499


namespace Levine.ChartWalshPrice.SignedPivot3_499

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 499 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 499 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_499
