import Levine.ChartWalshData.SignedPivot4_246Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 246) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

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

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000008000000002a202a2a0aaaa020, 0x8000000000c4488440cccc044, 0x10000000000000000000000000000000000000000226200006064, 0x20000000000000000000000000100000001000207020700060e070, 0xa0a4050, 0x1000000000000000000000000000000000000041428380c0c2034, 0x1000000010000200800400008014, 0x1000000100000001000a6008a000e002000, 0x200000000000000000000000000000000000000022008a00a20000, 0x1000000000000000000024402c402c02044, 0x10000000000000000000000001000000010008042000608468044, 0x200000000000000000000000000000000000000e7008c00ee00050, 0x1000000000800000000a052805200428040, 0x10000000000000000000000000008000000008214000c02000014, 0x10000000000000000000812089608860004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 246 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 246 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246
