import Levine.ChartWalshData.SignedPivot4_5440Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5440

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

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa00000000000000000000000000020000000000000000000000020a0a0000, 0x4840000400000000000000000004000000000000004000000000000048488004, 0x4202000000000000000000000001000000000000000000000000000000000024, 0x1050000000000000000000000000000000000000004000000000000040408020, 0x200000000000000000000000200000000, 0x808000000000000000000000004000000000000000000000000000000100404, 0x1210000400000000000000000001000000000000000000000000000002120404, 0x42008100, 0x50000400000000000000000000000200000000000001000000000000000100, 0x4810000000000000000000000004000000000000000000000000000000400004, 0x4208000000000000000000000001000000000000004001000000000200020024, 0x100a000400000000000000000000000000000000000000000000000008400420, 0x2000000000040010000000000000a0400, 0x802000000000000000000000004000000000000000000000000000042188104, 0x1240000000000000000000000001000000000000000001000000000208100104]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5440 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5440 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440
