import Levine.ChartWalshData.SignedPivot4_3533Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3533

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

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000000000820000080020000000008a828800, 0x8c4000080400000000000c44c840, 0x640000000000000000000004044, 0x10000000005010000020000000000040c000, 0x100000000050000000000000000000004000, 0x2000100000000000000000000000000000800000000000000000008140014, 0x100000000000000000000000000000000100004000000000086928014, 0x10000000890010000400100000000e000a00, 0x100000000000000000001000000000820000, 0x2000100000000000000000000000000000140000000001000000402400204, 0x100000000000000000000000000008040100000201000000488040800, 0xe50000000000000000002500240, 0x2000000000000000000000000000000008550000804000000000084100040, 0x8200000800200000000402000214, 0x100000000000000000408860014]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3533 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3533 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533
