import Levine.ChartWalshData.SignedPivot4_534Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 534) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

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

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x28280002000200000000000080822828082882028282, 0x40c00400040000000000000c0800c0c080c804080c0, 0x24240001000000000000000040020000002400000242, 0x20300040004000000000000000802030101000408040, 0x8180001000000000000000000020000000002420240, 0x0, 0x40002000200000000000000820414101400008200, 0x2c000000000000000000000081002800180082008300, 0x4280002000200000000000000000420102800820182, 0x200c0040004000000000000001002004100c02c001c0, 0x1000000000000000081000824182480428142, 0x8200040004000000000000000000430003002800380, 0x1000000000000000001022018001800428100, 0x3c000000000000000000004100003c003c02008300, 0x20140002000200000000000041022014001000820180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 534 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 534 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534
