import Levine.ChartWalshData.SignedPivot4_4203Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4203) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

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

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000000000000000000000000000aa02000200000000aa2a00aaa8, 0x8004000000000000000000000000004cc00000000000004cc084c88c4, 0x100000000000000000000000000000020000000000046600002224, 0x100000e000000000000000902050a070, 0x80000000000000000000000000000004a000002000000001a00000858, 0x80010000000000000000000000000043c0000000000000420081c2014, 0x400000000000000000000010000496000000000000000002108014, 0x1000050000000200000005000a000200, 0xa0, 0x100000000000000000000000000000000000000000018c224c02cc, 0x400000000000000000000010000166000000000000012600440864, 0x5e002000200000005e00a500a70, 0x44a000000000000044a00500000, 0x40000000000000000000000000003c0200000000000138021c020c, 0x100000000000000000000000000196000000000000019228140814]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4203 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4203 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203
