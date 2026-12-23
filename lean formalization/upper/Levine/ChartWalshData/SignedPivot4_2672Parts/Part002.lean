import Levine.ChartWalshData.SignedPivot4_2672Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2672) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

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

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000000000000008a00a2002a002a00, 0x4408000000000000000000000000000800000004004000008844804408400004, 0x1000000000000000000000000000000000000004004000000204000000000204, 0x5020000000000000000000000000000000000000000000400050a04000402010, 0x20000000000000000000000000000800000000000000400000020000000810, 0x428000000000000000000000000000800000000000000040814000428000814, 0x4000000000000000000000000000000000000000000000040000000002000014, 0x4500000000000000000000000000010000000000000000000a00a2002a000a00, 0x0, 0x1108000000000000000000000000000000000000000000000204024402442200, 0x4000000000000000000000000000010000000000000000000844800408040800, 0x520000000000000000000000000010000000000004000400a1002400a400a10, 0x1020000000000000000000000000000000000000004000408050a00000000010, 0x4128000000000000000000000000000000000004000000048214820402040214, 0x10000000004000000040814000428042014]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2672 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2672 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672
