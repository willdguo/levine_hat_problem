import Levine.ChartWalshData.SignedPivot4_3706Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3706) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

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

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000008000020000000088aa0000000088228a20, 0x400000000000000080000000000000cc8c00000000cc04cc44, 0x10040000000000000000000020000000044260000000000004664, 0x400000000000000080000000000000c0b000000000e030c030, 0x100400000000000000000000100000000481a0000000000004810, 0xc3c000000002c340c34, 0x2000000000000000000008000010000000084960000000080128414, 0x20001000000000000000100000000000000850000000400c8008e00, 0x100000000000000000000010000000000000000040004220020, 0x10000000000000000000000000000000001800000000000040240, 0x10000010000000000000000000088268860, 0x10000000000000000000000000000000005200010040008100870, 0x100000200000000851a0010040024028450, 0x20001000000000000000100000000000000c1280010000040348030, 0x100000000000000000000020000000041920010000028160800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3706 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3706 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706
