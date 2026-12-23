import Levine.ChartWalshData.SignedPivot3_1165Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x200200000000000002a8aaaaaa, 0x400cccccccc, 0x20020000000000000000006666, 0x200000000000000000f0f0b0e0, 0x200005842, 0x2000000000000004000000382c, 0x94969484, 0x1000200000000000400ff00ff00, 0x418a55aa, 0x100020000000000000023cc33c4, 0x299669966, 0x4000a500fe0, 0x1000000000000000000a45a254a, 0xc33cc32c, 0x100000000000000000269166984]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 1165 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1165 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 1165 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165
