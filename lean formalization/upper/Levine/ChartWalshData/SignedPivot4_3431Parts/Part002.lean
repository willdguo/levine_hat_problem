import Levine.ChartWalshData.SignedPivot4_3431Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3431) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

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

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2aa200000000000000000002a0a80a2a0000000000000000a828aaaaaaa8, 0x400044c848cc00000000000000008cccc8cc88cc, 0x899100000000000000000001246244220000000000000000244400002664, 0xa0700000000000000000400070b00000000000000000000000e0d070a0f0, 0x4200000000000000000001101a0484000000000000000000400000004a, 0x30100000000000000000000342c02430000000000000000000030142438, 0x2948400010000000000000000000082028082, 0xaf0000000000000000004000410000000000000000000000ab004a002b00, 0x4aa00000000000000000001000008540000000000000000000810a20502, 0xc110000000000000000000001c448130000000000000000228c22c42304, 0x48800000000000000000002814646810000000000000000892418000906, 0x600000000000000000000005b003b0000000000000000006900a700410, 0x215a000000000000000000028512054a0000000000000000851020080000, 0x40004120012c00000000000000008334421c0014, 0x820900000000000000000001000001120000000000000000001408020004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3431 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3431 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431
