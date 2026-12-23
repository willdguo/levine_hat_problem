import Levine.ChartWalshData.SignedPivot4_2036Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2036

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

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2a0000200000000000020000002828002a0000a0, 0x48000000000000000000000000484c00480000c8, 0x4000000000000000000200000060000000000060, 0x2000002000000000000000000010600040000000, 0x0, 0x20000008, 0x200000000000000000000000010040002000000, 0x610000000000000000000000000069006b000000, 0x40000020000000000000000000200400010000a8, 0x3000000000000000000000000000000000000c0, 0x20090008000060, 0xa00002000000000000000000040040001000000, 0x2100000000000000000200000058210001000008, 0x18410042000000, 0x900000000000000000200000000000020000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2036 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2036 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036
