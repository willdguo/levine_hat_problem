import Levine.ChartWalshData.SignedPivot4_951Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_951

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

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xaaaa000000000000000000000000000000000008000000080000828aaaaaaaa2, 0x4000000004000000008000000080000cccccccccccc, 0x9999000000000000000004000000004000000000000000000000060600004666, 0xf0f0000000000000000000100000000000000000000010000000d0d0e0f0e0f0, 0x5a5a00000000000000000010000000000000000100000000000000004a1a525a, 0x81c30000000000000000000000000000000000010000000000001c1c2c0c2c2c, 0x2969000000000000000000000000000000000000000010000000000084829686, 0x4000000000000000000000010000200d700ef00bf00, 0xaa15000000000000000004000000000000000001000000000002558a45aa45aa, 0x400000000100000000020013cc23cc13cc, 0x1926000000000000000000000000004000000000000010000002994689428946, 0xf00f00000000000000000000000000000000000000000000020007d00ff00bf0, 0x52210000000000000000000000000000000000080000000800028552a55aa15a, 0x813c000000000000000000100000000000000008000000080200c31cc304c208, 0x2112000000000000000000100000000000000000000000000002489669826882]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 951 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 951 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_951
