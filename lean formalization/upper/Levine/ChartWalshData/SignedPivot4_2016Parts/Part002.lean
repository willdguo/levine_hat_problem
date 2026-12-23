import Levine.ChartWalshData.SignedPivot4_2016Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2016) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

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

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000020228208002282080, 0x400000000000000000400000800c0000000c0, 0x10000000000000000004060200000000002040, 0x10000000000000000000100030204000302040, 0x4000000000000000010000000000000000840, 0x20000000000000000000000000010140000000000182800, 0x10000002000000, 0x20000000000000000000000000010000200200002000800, 0x28008000280080, 0x1000000000000000000000020800c000000080, 0x4000000000000000010040000004000000800, 0x4000000000000000004100020004000300000, 0x10000000000000000004020010204000000000, 0x140010000002180000, 0x20000000000000000000000000000020000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2016 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2016 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016
