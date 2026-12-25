import Levine.ChartWalshData.SignedPivot4_2593Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2593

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

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000200008a8a828282828282, 0x400000000000000000000000000000000c8c8c0c088c0c0c0, 0x2000200004242000000004242, 0x100000000000c080c04000c0c0d0, 0x10000000000020000420200004252, 0x1000000000000008000008000010, 0x4000000000000000000010000000000020000000002828292, 0x100000000000c300c3004b00c300, 0x1000000000000418a418241824102, 0x40000000000000000000010000000000003c803c003c00340, 0x10000000000008142810201428140, 0xbc003c00b4003c0, 0x200020002814a810281428142, 0xc300c300c300c300, 0x4000000000000000000000002000200024982418241024180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2593 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2593 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593
