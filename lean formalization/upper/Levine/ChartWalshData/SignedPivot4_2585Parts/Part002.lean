import Levine.ChartWalshData.SignedPivot4_2585Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2585) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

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

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x22880000000000000000000000000002000200008822802208220802, 0x4000000000000000000000000000000000c40080004c00cc00, 0x11880040000000000000000000000002000200004422000000004422, 0x40000000000000000000000000000000200030003040308000, 0x21000040000000000000000000010000000000000000001200000802, 0x30000000000000000000000000000000000000200830000004000c20, 0x2000000000000000000000000010000000000000000000000120402, 0x2300010000000000000000000000000000000000c400840008004400, 0x10880100000000000000000000010000000000004402042244224420, 0x0, 0x880000000000000000000000010000000000008802800008008000, 0x30000000000000000000000000000000000000200800043000300020, 0x2000200000010041204008000, 0x3000100000000000000000000000000000000200000000000000000, 0x20000100000000000000000000000002000200000010000040120000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2585 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2585 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585
