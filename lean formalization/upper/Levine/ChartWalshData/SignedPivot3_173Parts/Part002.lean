import Levine.ChartWalshData.SignedPivot3_173Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 173) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x202080200000020228080000, 0x84040000004008080000, 0x602000004240000024200006002, 0x1010203000100000100030104000, 0x1000100000000018184002, 0x100018182000, 0x1612000000000000000010100000, 0x1e00000085000300120058000000, 0x4200000000040084002, 0x200401040300124030082000, 0x1802002481240000004018000000, 0xe10000001200300004008000000, 0x4200000000, 0x3401340300000040004000, 0x812201401140000000268006002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 173 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 173 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173
