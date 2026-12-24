import Levine.ChartWalshData.SignedPivot4_4819Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4819) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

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

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000028800000000000000000002000000000822, 0x40008c00000000004000000000000000004c00, 0x20400000000004000000002000000000422, 0x40108000000000000000000000000000104020, 0x120800000000000000000000000000000800, 0x20000000000000100c00000000000000040000000000100c20, 0x128400000000000000040000000000000400, 0x0, 0x20000000000000010000000000000000000000000000004002, 0x0, 0x40010000000000000000000000000000000802, 0x4000000000000000000800, 0x40010000000000004000000002000000100000, 0x20000000000000000000000000000000040000000000000000, 0x10000000000000000040002000000104000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4819 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4819 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819
