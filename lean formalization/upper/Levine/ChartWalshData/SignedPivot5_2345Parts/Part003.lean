import Levine.ChartWalshData.SignedPivot5_2345Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2345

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

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x0, 0x40000004008000000000000000000000000000004000000000000000000000000000000000000000000000000000000, 0x0, 0x4000000000000000000000000000000000000000000000000000000000000000000010000000000000000000, 0x0, 0x40000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000, 0x4000000000000000000000000000000000010000000000000000000, 0x4000000000000000000000000000000004000000000000000000000000000000000010000000020000000000, 0x0, 0x8000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000, 0x48000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000, 0x8000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000, 0x8000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000020000000000, 0x40000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2345 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2345 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345
