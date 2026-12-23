import Levine.ChartWalshData.SignedPivot4_241Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 241) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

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

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8282000000000000000000000008000000000808080820200008, 0x8084000000000000000000000008000000004808484840c04848, 0x202000000000000000000000000000000000000404000004040, 0x9090000000000000000000000000000000004000400060e04040, 0x1212000000000000000000000001000000000000000000404848, 0x14000000000000000000000001000000000800080820200000, 0x0, 0x9200000000000000000000000000000000004900490061000000, 0x1082000000000000000000000001000000004108410a41a04108, 0x1000000000148014821400148, 0x8006000000000000000000000000000000000140094201600940, 0x290000000000000000000000000000000000940014001600940, 0x8000000000140014201400148, 0x8210000000000000000000000008000000004100410841204100, 0x96000000000000000000000000000000004900490261800000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 241 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 241 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241
