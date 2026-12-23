import Levine.ChartWalshData.SignedPivot4_1383Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1383) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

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

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000000000000000000000000000000000000000000000000800080000002, 0xc00080040000, 0x800000000000000000000000000000000000000000000000000400000002002, 0x1000000000000000000000000000000000000000000000000080000000, 0x800001000000000080000000000000000000000000000000000000000000002, 0x42000, 0x800000000000000080000000000000000000000000000000000000080000002, 0xc0000000000000000000000000000000000400000002000, 0x2400000000000, 0xc0000000000000000000000000000000000000000000000, 0x2000000040000, 0x1000000000040000000000000000000000000000000000000000000000, 0x1000000000000000000000000000000000000000000002800000002000, 0x40000000000000000000000000000000000800000000000, 0x2000000040000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1383 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1383 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383
