import Levine.ChartWalshData.SignedPivot4_3208Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3208) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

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

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000000000000002000000200000a82288028222, 0x40000000000000000000000000000000000000400cc00c400, 0x1000000000000004000000000000000000000002000000200000242200000622, 0x10001000000000000000000000000000000000000000000000008020c0204030, 0x100000000000000000000000000000010000000010000000080200000a02, 0x200000000000004000000000000000000000000000000000000000004200830, 0x4000000000000000000010000000010000000000080020202, 0x10000000010000000000000000000000000000001000000034004900cc00, 0x1000100000000100000000000000000000010000000000000000142244220502, 0x10000000300001000000, 0x200000000000000000000000000000000010000000000000000982208208902, 0x200000000000100000000000000000000000000000000200000001001000800, 0x100000000000000000000000002000000000000001284000112, 0x10000000000000000000000000000000000000000000002000008030c1004000, 0x2000000000000081040020912]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3208 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3208 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208
