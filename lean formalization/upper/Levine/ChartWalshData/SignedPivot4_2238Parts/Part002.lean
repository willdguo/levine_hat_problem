import Levine.ChartWalshData.SignedPivot4_2238Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2238) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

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

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000000000000800208a0aaa20aa8aaa80, 0x4000000000000040000080400884c8c4488cc88c4, 0x2000000000000000000040000000000000400000000000246000000002246, 0x1000100000203050a070a050a050, 0x10000000000000000000000000000000010000000000000000a1000000850, 0x100000000000000000000000038102c1400142814, 0x1000000000000000000010000000000000000100004000000000082028216, 0x10000400ba00a600aa00aa00, 0x1000000000000000000000000000000000000000000000008012000020082, 0x1000000000000100000000000324c2344024422c4, 0x1000000000000000000010000000000001000100000208804800488408844, 0x100000000000000000000000400000000000b500f700ad00a50, 0x200000000010000000000000000000000040000080400014aa010a058a052, 0x1000000000400000000000000000008002003188214021c8214, 0x2000000000100000000040000000000000000000000000102291408922814]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2238 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2238 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238
