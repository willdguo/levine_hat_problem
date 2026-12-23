import Levine.ChartWalshData.SignedPivot4_2323Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2323) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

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

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800208202828208082020, 0x400000000000000000400000800008080848448484040, 0x100000000000000400000000000202000000002060, 0x100000000000001000000000208090000040404060, 0x400000000000000001000000000000000020200000040, 0x10040400000020, 0x0, 0x8200860041002100, 0x82008241084100, 0x100000000000001000000000000200008401482140, 0x400000000000000001000000000200002800001400100, 0x400000000000000000400000000000210068009400040, 0x100000000000000400000800008000800201400000, 0x800208210800441000000, 0x80008049004000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2323 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2323 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323
