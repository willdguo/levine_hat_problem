import Levine.ChartWalshData.SignedPivot4_2068Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2068) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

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

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x280000000000000000080008008220002800a2008200, 0x40040000000000008000844800004000400408040, 0x20040000000000000000000000000244000000000040, 0x20100040000000001000100000202040a01080408050, 0x8100000000000000000000040020000081000000250, 0x4200000000020000010, 0x40000000000001000100000000200800402000010, 0x28000000000000001000100045002a008800a2008200, 0x0, 0x20040040000000000000000000000004200002400000, 0x1000100001020844800400408000, 0x8000040000000000000000005a00a50081002400200, 0x8000800002010001080408000, 0x140000000000000008000800200010000402000000, 0x20140000000000000000000041820810200020000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2068 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2068 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068
