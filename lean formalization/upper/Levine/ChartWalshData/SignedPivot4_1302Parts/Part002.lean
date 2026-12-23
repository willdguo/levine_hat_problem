import Levine.ChartWalshData.SignedPivot4_1302Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1302) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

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

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000000000002820000000800000000000000000000028020082088, 0x84c000000000000000040000000000004080c0480888, 0x6420000000000000004000000000000020000002000, 0x80d000000000100010000000000000004090e0402080, 0x520000000010001000000000000000000000480200, 0x4100000000800000000000000000000001020082800, 0x800000000000000000000000000000000000000000000000000000280, 0x7000000000010001000000000000200420061002800, 0x100010000000000000020080010a0008, 0x3800000000800000000000000000200028000082008, 0x800000000000080020000000000000000000000000002000081420000, 0x4900000000000000000000000000200029000400a00, 0x8000000000000851200000008000000000000000000020000a14a0000, 0x4000000000200421041080200, 0x1920000000000000004000000000002000021020000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1302 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1302 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302
