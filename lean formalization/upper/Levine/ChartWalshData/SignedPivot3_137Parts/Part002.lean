import Levine.ChartWalshData.SignedPivot3_137Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 137) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x2aaaa00000000a0a8a28a8aaa8a2a, 0x400cc04000000004048404ccc8ccc0c, 0x16224000060620000224600004626, 0xd0b00000f0f0e0e0e0c0d0a0c030, 0x2501a00000000000000001a0a4a1a, 0x400042000000000000000001c1c0c3c, 0x10000000090920000000016960606, 0x400ae000000f800e200f300ef00cf00, 0x100000000000000aa118a55aa052a, 0x328c000000000248334c23cc0204, 0x29806000098620042114619660806, 0x4000420000008f002e003d00fe00f30, 0x1000000000000a04aa112a54a8510, 0x80380000000042084314c33cc20c, 0x20092000068920002011669960816]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 137 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 137 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137
