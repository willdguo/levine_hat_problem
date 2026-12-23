import Levine.ChartWalshData.SignedPivot3_655Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 655) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa8280080800000000a8888aa20880, 0x884800808000000008c80c80c4880, 0x20000000000000000240000004000, 0x80900000100000002000c0201000, 0x210000010000000000800001000, 0x4100001000100000000080c1000, 0x8090000100010000000082821000, 0x600000014000000a1003a000800, 0x14000000000050020080, 0x1040100002108328c0080, 0x104010000800010260800, 0x7000800000000000d800a800800, 0xa01000008000000002500a0020000, 0x801000008000000000108822c4000, 0x20100080000000000098068064800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 655 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 655 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655
