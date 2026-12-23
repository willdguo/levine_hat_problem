import Levine.ChartWalshData.SignedPivot4_2005Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2005) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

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

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000a2a2202008080a820002, 0x4000000000000040440404c0448c00004, 0x26264060000000000006, 0xa0a03050400040d00000, 0x20000000000000002020000101800000002, 0x400000000000024200000000000100004, 0x1010141402820006, 0x200000000000000870070007d0048000100, 0x4020010840020100, 0x3840040310402400104, 0x400000000000000061060090408000104, 0x20000000000000007000050000002500100, 0x84022000241800000100, 0x1000000410440100100, 0x400000000000000820010211440020100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2005 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2005 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005
