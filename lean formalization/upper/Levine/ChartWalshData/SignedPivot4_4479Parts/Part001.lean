import Levine.ChartWalshData.SignedPivot4_4479Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4479) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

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

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000020000000000000000808820880088, 0x40000000000000000000040004000000040000c40040484488, 0x40000000000000000000000004000000040000420000002000, 0x40000000000040000000000000000000000000000010000000408060406090, 0x40000000000000000000040000000010000000420000000010, 0x20000000000000000040804100010, 0x40000000020000000000000000000000000000000000000000000004900490, 0x100000000000000000000000000000010000000860067000300, 0x40000000020100000000000000000000040000000010000000000005804508, 0x40000000000000000000000000000000020000000000000000008803002308, 0x800001400100, 0x41002100600, 0x20000000000000000001820582000, 0x100000000000000000000040004000000040000021042080200, 0x20100000000000000000000000004000000040000009000804000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4479 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4479 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479
