import Levine.ChartWalshData.SignedPivot4_3004Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3004) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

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

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200080000000800aa0000aa00aa00aa00, 0x40000000000000000080000000844880000880488448844, 0x100000000000000200000000000000000000220400002244, 0x100000000000000000000000100050a00000a0408050a050, 0x400000000000002000000000000500a0000084000000850, 0x14280000000028142814, 0x200000000100014820000000002008214, 0x10000000000100045000000aa00aa00aa00, 0x0, 0x100000000000010000000000000000000000220402442240, 0x40000000000000000000000100001220000880488448844, 0x40000000000010000000000000005a000000a500a500050, 0x100000000000000000080000000805020000a05080502050, 0x10000080000000841200000021402140214, 0x41820000281428142014]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3004 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3004 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004
