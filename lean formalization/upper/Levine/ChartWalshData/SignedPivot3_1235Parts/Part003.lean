import Levine.ChartWalshData.SignedPivot3_1235Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1235 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1235 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x800000000000000200000aaaa, 0x800040000000004000000cccc, 0x400000000000000006666, 0x10000000000000200000f0f0, 0x1100000000000000000005a5a, 0x1000000000000000000003c3c, 0x40000009696, 0x10000000000004000200ff00, 0x11000000000000000000255aa, 0x10000000000000000020033cc, 0x2000029966, 0x2000ff0, 0x800000000000004000002255a, 0x8000400000000002002008338, 0x400000000000000024992]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 1235 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1235 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235


namespace Levine.ChartWalshPrice.SignedPivot3_1235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1235
