import Levine.ChartWalshData.SignedPivot4_3176Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3176) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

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

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000002002a000a00a, 0x4000000000000000000000000000000000000044000800c, 0x200000000200600002006, 0x10000000000000000000001000e000b000, 0x4000000000000100000000000000002000010000000100a, 0x100000000000000000000000002004200c, 0x1000000000000000020000000080048006, 0x100000000000000000000003000e0001000, 0x40000000000010000000000000000000000100240001002, 0x10000000000000000000000200400040100, 0x10000000000000000000000000680040102, 0x0, 0x2000200000000a0000000, 0x40000000000000000000000000000000000000440040100, 0x200020000000460040100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3176 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3176 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176
