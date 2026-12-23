import Levine.ChartWalshData.SignedPivot3_888Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 888) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x280220000aa08028800a8, 0x8c0400000040804400004c08404c00c8, 0x98000000000000460000260000000060, 0xe0200000004080700000e01040d000d0, 0x20240000000000520000181800000050, 0x3c000000000000340000380800140000, 0x68000000000280160000000002800000, 0xb6000000000001000000d80042000000, 0xa20400000002012000000000008800a0, 0x40000000000000000800c0, 0x100000440060, 0xe2000000040003000000f10009000f0, 0x5a200000000000000000a51000480058, 0xc0040000000001240000430042180028, 0x201140000210000840000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 888 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 888 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888
