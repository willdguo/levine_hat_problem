import Levine.ChartWalshData.SignedPivot4_2679Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2679) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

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

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x802802008028020, 0x4004000004400c4004c44c400, 0x4004000000002000000004000, 0x1000000000405000c01040500010, 0x1000000000400000000000000000, 0x100000041c0004300c140430, 0x100000040000000000120000, 0x1000000100010000000dd0044004c004c00, 0x10000001000100000000402042200224020, 0x1100000000440000, 0x8802800200220800, 0x4000400d0004100c700c10, 0x4000408402841200128000, 0x1000000000400000004c100c03040348030, 0x10000000004000000040802001208020800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2679 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2679 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679
