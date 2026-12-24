import Levine.ChartWalshData.SignedPivot4_2990Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2990) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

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

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000820000000808008082000, 0x840400000848408400000, 0x2000000000000000000000040400002000, 0x100000000000000000000000000060600000101000406000, 0x101000004000, 0x100000000000000000000000000000200000000008082000, 0x0, 0x100000000000000000000000000060000000940049006000, 0x148041004020, 0x100000000000000000000000000000000000008001480140, 0x400000800009400160, 0x2000000000000001200000049001400160, 0x821400000041001480140, 0x2000000000000841200000000440000020, 0x1000000008448002000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2990 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2990 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990
