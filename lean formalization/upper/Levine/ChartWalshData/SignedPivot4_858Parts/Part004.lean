import Levine.ChartWalshData.SignedPivot4_858Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_858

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

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x808000000000000000000000000000000000000202000000000, 0x808000000000000000000000000000000000000000000000000, 0x202000000000, 0x202000000000, 0x0, 0x202000000000, 0x0, 0x0, 0x800000000000000000000000000000000000000000000000100, 0x800000000000000000000000000000000000000000000000100, 0x0, 0x8000000000000000000000000000000000000000000000100, 0x0, 0x0, 0x8000000000000000000000000000000000000000000000100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 858 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 858 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858
