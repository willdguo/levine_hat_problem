import Levine.ChartWalshData.SignedPivot4_4695Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4695) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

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

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8280000000000000002000000000000000200020000828a8a8a0a8a, 0xc0c000000000000000000000000000000400040000084ccc8c84ccc, 0x4240000000000000010000000000001000000000000064600000646, 0x10001000000000004000400000008050d000c0, 0x424000000000000000000100001000000000000000002020000484a, 0x2000000000000000000000000040410100c0c, 0x280000000000000000000000010001000200020000000002820486, 0x1c0000000000000000000000000000000000000000008700ca004f00, 0x140800000000000000020000000100010002000200000000108a0508, 0x100c000000000000000000000000000000400040000003c400c8030c, 0x18040000000000000010000000010000000000000000814698400944, 0x10001000000000004000400000078000400100, 0x10040000000000000000001000000001000000000000050a00500148, 0x10000000000000000002000000000000000000000000010c42000108, 0x14080000000000000000000000000000000200020000018600124100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4695 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4695 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695
