import Levine.ChartWalshData.SignedPivot4_5908Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5908 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5908 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x200000000002000008000000000800000000000000200000aaaa, 0x400000000000000804000000008000000000800040000000004000000cc4c, 0x1000000000000001000200010000000000000000000400000000000000006666, 0x100000000000200000804000000000100000000010000000000000200000f0b0, 0x4000000000000000200010000000000000001100000000000000000005a1a, 0x1000000000000000000000001000000000000000000003c3c, 0x20000001000000000000000000000040000009612, 0x100000000000200000004000000008000000000010000000000004000200fd00, 0x40000000000000000000100000000000000011000000000000000000251aa, 0x100800000000000000000000100000000000000000200334c, 0x200020000080000000000000000000000002000029966, 0x8000000000000000000000000000000000000002000db0, 0x2000000200020000001000000008000000000000040000022118, 0x400000000000000004000000000100000000800040000000000200200033c, 0x1000000000000001000000010000000000000000000400000000000000022914]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5908 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5908 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908
