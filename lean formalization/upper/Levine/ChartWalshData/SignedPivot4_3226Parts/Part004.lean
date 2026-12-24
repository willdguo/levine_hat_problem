import Levine.ChartWalshData.SignedPivot4_3226Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3226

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

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000080000000000000000000000020000080002a2a0080, 0x840048484080, 0x100000010100000000000000000000000200000040000000000, 0x20000050d00000000000001000000000000000901060604000, 0x40400000000000000000000010000000101000000000, 0x100000040400000000000001000000000000000000008200000, 0x40400000000000000000000010000000000002020000, 0x10000001500000000000000100000001000000095006a004100, 0x58000000000000000000000000000001500002a0100, 0x20000004100000000000001000000010000000000000480100, 0x800008000100, 0x5c00000000000000000000000200000050008600080, 0x100000005100000000000000000000000000000050020000100, 0x4400000000000000000000000200000801042204000, 0x20000010000000000000000000000000000000001000020180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3226 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3226 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226
