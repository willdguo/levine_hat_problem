import Levine.ChartWalshData.SignedPivot5_1525Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 5 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x80020000000000000000000000000000028800002288000020080000008802800008, 0x400000000000000000000000080040000000000000000000000000000048800004488000040080000008804804008, 0x40000000000000000000000000000060000006600000060000000000000004000, 0x90000000000000000000000000000000009000004090000060000000001000904000, 0x10020000000000000001000000000000021800004218000000000000000002004008, 0x400000000000000000000000010040000000000000001000000000000000000000408000020000000001004100008, 0x90040000000000000000000000000000069000000000000000000000000006900000, 0x80000000000000000000000000000000040000000600000040000000000006004000, 0x20000000000000001000000000000040800000000000000000000008804004008, 0x400000000000000000000000000040000000000000001000000000000000000000280000000000000008802000008, 0x0, 0x41000000690000000000000009006900000, 0x80020000000000000000000000000000040800002410000020080000001804100008, 0x400000000000000000000000080040000000000000000000000000000001800004200000040080000001802100008, 0x1000006080000060000000009000800000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 1525 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 1525 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525
