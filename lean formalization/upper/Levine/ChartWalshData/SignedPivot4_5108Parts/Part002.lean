import Levine.ChartWalshData.SignedPivot4_5108Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5108) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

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

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80000000000000000000000000000000000000000000020002aaaaaaaa, 0x80000000000000000040000000000000000040008000000400c8ccc8cc, 0x4000000000000000000102000002000000006260, 0x80000000000000000000004000000000000040008010000000e0f0f0f0, 0x400000000000000102000000000200004a58, 0x100004000000000000000010000400383c3c3c, 0x8000000000000000000010000400000000000000000000000092968696, 0x40004000000000000000020010000400fb00ff00, 0x1000000000000000040004000000000000000008000000000512a45aa, 0x1000000000000000000000004000000000001000010000000234c33cc, 0x400000000004000000000000289448164, 0x10000000000000000001000000000000000010000000004000b700bf0, 0x1000000000000000400000000200008058a158, 0x20000000000c33cc33c, 0x100000000000000000000000000000000000000800002000269162996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5108 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5108 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108
