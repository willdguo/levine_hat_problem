import Levine.ChartWalshData.SignedPivot5_4019Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_4019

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

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000, 0x80000000000000000000000000000000000000000000000000000000000000000000000000000000000000040408000000, 0x40400000000, 0x0, 0x0, 0x0, 0x0, 0x10000000000000000000000000000000100, 0x10000000000000000000000000000000100, 0x0, 0x0, 0x10000000000000000000000041008000000, 0x80000000000000000000000000000000000000000000000000000000000000010000000000000000000000041000000000, 0x80000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000100, 0x1408000100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 4019 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 4019 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019
