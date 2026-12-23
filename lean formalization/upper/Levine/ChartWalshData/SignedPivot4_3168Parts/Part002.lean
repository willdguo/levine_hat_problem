import Levine.ChartWalshData.SignedPivot4_3168Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3168) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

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

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000000000002000000020000000088228aaa88a2, 0x4000000000000000000000000000000000000cc04cc088c84, 0x1000000000000004000000000000000000020000000200000000442600000426, 0x10001000000000000000000000000000000000000000002000000070c0b0c070, 0x100000000000000000000000000000010000000000020000005200004852, 0x200000000000004000000000000000000000000000000200000000004380c34, 0x4000000000000000000010000000000020000000082028416, 0x1000000001000000000000000000000000000000000000008500c2004400, 0x1000100000000100000000000000000000010000000000000000052244aa44a0, 0x10402480180, 0x200000000000000000000000000000000010000000000000000812680428120, 0x2000000000001000000000000000000000000000000002000000c700af005d0, 0x100000000000000000000020000000200020000845284520550, 0x1000000000000000000000000000000000000000000000200000c134c238c100, 0x20000000200020000491448124190]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3168 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3168 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168
