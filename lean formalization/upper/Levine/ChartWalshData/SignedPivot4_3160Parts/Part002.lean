import Levine.ChartWalshData.SignedPivot4_3160Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3160) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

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

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000002000000002a00aa0a2a80, 0x40000000000000000000000080488480c84, 0x40000020000000200000000200400000604, 0x200000001080400000, 0x20000021000000800, 0x40000000000000000200000000020102c04, 0x40000000000000000020000000082120404, 0x2f00e0000300, 0x50040080180, 0x100000000000000000000002304024c2380, 0x10000000000000000000000090480460100, 0x20000006100a500010, 0x20000000200020000041000522010, 0x10000000000000000200000020440040110, 0x10000020000000200020000000468040110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3160 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3160 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160
