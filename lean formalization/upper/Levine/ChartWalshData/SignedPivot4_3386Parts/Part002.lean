import Levine.ChartWalshData.SignedPivot4_3386Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3386) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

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

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2028000000000000000000020000000000000000820028000808, 0x8000000808000000000000000000040004000000000000840408404848, 0x200006020000000000000000000000004000000000000040400004040, 0x8000006000000000000000000000000000000000000000001020406040, 0x200004808000000000000000000040000000000000000021000004840, 0x20000000000000000000000002800, 0x0, 0x960069002900, 0x2001000000000000000000040000000000000000140041004108, 0x200000801000000000000000000020000000000000000120401402008, 0x8000006008000000000000000000000000000000000000900409400800, 0x200006009000000000000000000000000000001000000061001400100, 0x8000004820000000000000000000020000000001000000841021402100, 0x40004000001000000821040000000, 0x29000000000000000000000004000001000000001040006000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3386 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3386 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386
