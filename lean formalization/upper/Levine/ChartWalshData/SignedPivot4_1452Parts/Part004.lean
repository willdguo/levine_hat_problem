import Levine.ChartWalshData.SignedPivot4_1452Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1452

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

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80000000000000000028000080, 0x80000000000000000000000000000000000000000000800000000000c0000c0, 0x1800000000000000000000000000000000000000000000000000000000000000, 0x10000000000000000000000000000000000000800000100000001000000000c0, 0x0, 0x800000000000000000000000000000000000000000008000000100020000000, 0x800000000000000000000000000000000000000000010000000000004000080, 0x10000000080024000000, 0x2100000000000, 0x80000000000000000000000040, 0x1000000000000000000000000000000000000000000018000002180000000000, 0x1000000000000000000000000000000000000000000000000000080008000040, 0x2000004000000, 0x0, 0x80000008000002080028000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1452 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1452 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452
