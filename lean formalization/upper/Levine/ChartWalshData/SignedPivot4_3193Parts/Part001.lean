import Levine.ChartWalshData.SignedPivot4_3193Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3193) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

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

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x880000000002000000200000a000aa00aa00, 0x4000000000804400000000000000000000800480448840, 0x102000000200000000002000000200000200400000200, 0x4000000000a0501000100000000000000000108040a000, 0x102000000080000000000000010000000001000000a40, 0x10001000000000000000000028040800, 0x801400000000000010000000000082008200, 0x20000002000100010000000100000000a002a002200, 0x0, 0x100000000000010001000000010000000020400440240, 0x4000000000084400000000000000000000080400000000, 0x1000000000000000000000000002000000a0000400200, 0x4000000000005000000002000000000000a00000002040, 0x2000000001400000000000000200000821002040200, 0x280000000002000000000000281028000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193


namespace Levine.ChartWalshPrice.SignedPivot4_3193

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3193 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3193 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3193
