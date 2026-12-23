import Levine.ChartWalshData.SignedPivot4_4476Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4476) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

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

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000000200000000000000008aaaaa220000, 0x40000040000000000040000cc8cc8444044, 0x100000000000000000000000000040000000000000000040000462600004044, 0x10000000000000100000005020e0600050, 0x100000000000000000000000000001000040000000010000000580800000040, 0x1000200000000000000000c2800140014, 0x2000000000000000000000000000100000000000000000000000082160014, 0x1000000020000000000000000000400000000000000100000008700ab004100, 0x20000000000000000040000040000000010000000000041a24100, 0x2000000020000000000000000000000020000000000000000130423c40144, 0x2000000000000000000000000000000000000000000910489460144, 0x2000000020000000000000000000100000000000000000000058002e00150, 0x20000000000000000000001000200000000000000000502a0420140, 0x100000002000000000000000000001000040000000000040000010082140010, 0x20000000000000000001000000000000000040000008260960110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4476 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4476 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476
