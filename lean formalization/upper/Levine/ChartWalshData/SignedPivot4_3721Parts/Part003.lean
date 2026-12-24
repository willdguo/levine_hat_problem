import Levine.ChartWalshData.SignedPivot4_3721Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3721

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

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2002000000000008a8000200000000a08a00000000a80aa00a, 0xccc000000000000c08c00000000c00c800c, 0x20020000000000046400020000000060060000000000002006, 0x2000000000000000f0000000000000f08000000000f000b000, 0xa50000100000000500a000000000000100a, 0x200000000000000c34000000000000300c00000000380c300c, 0x69400010000000090860000000090069006, 0x400000001000200000000000f00000000000000f00010000000f800b000, 0x5a8000100000000000010000000500a100a, 0x10002000000000003cc000000000000300c10000004304c310c, 0x40000000000000000000000096400010000000000001000000490469106, 0x400100, 0x400000001000000000000000550000200000000a00a00000000204aa10a, 0x400000000000000000000000000000000000000c00c00000004400c8104, 0x100000000000000099000020000000060060000000468062102]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3721 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3721 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721
