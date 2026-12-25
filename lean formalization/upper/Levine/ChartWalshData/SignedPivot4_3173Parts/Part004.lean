import Levine.ChartWalshData.SignedPivot4_3173Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3173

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

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000020000000200000000a8aa8aaa88a2, 0x400000040000000000000000000000000cccccccccc84, 0x1000000000020000020000000200000000646600004426, 0x1000000040000000000000100000200000c070d070c0b0, 0x400000000020000010000000000020000485a00004812, 0x10000020000000001c340c34, 0x20000010000000000020000000096128496, 0x100000000000ed00df00cd00, 0x10000010000000000000000452a452a45a2, 0x1000000000000000000000100000000000210412480184, 0x400000040010000010000000000000000892698668926, 0x4000000000000000000000000002000000db00ef00db0, 0x1000000040010000020000000200020000a518845a8512, 0x200000c13cc338c134, 0x10000020000000200020000699649964916]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3173 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3173 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173
