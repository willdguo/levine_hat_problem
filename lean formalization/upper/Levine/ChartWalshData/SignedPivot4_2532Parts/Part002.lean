import Levine.ChartWalshData.SignedPivot4_2532Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2532) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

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

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x800000000000000000080000000000000000000200002000000208000, 0x4000000080004008000, 0x100800000000000000000080000000000000000004200002000000000000, 0x200000000000200000, 0x0, 0x100000040000000000000000000000000000000004200000080004000000, 0x40000000000000000000000000000000004000000000000000000, 0x100000000100000000000000000000000000000000000000080004000000, 0x800000100000000000000000000000000000000000002000000200000, 0x0, 0x800000000000000000000000000000000000000000002000000000000, 0x40000000000000000000000000000000000000000080004200000, 0x100000040000000000000080000000000000000000000000000000008000, 0x100000000000000000000000000000000000000000000008000, 0x100000000000080000000000000000000000000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2532 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2532 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532
