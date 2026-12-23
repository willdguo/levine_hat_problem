import Levine.ChartWalshData.SignedPivot4_1252Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1252) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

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

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000000000000000000880aa2000a00, 0x4000000000000000000008000000004000000000000804880440004, 0x10000000000000000000000000004000000000000000200000204, 0x8000000000000000000000a05020400000, 0x0, 0x10000000000000000000000000001000000000000281020000804, 0x4000000000000000000008000000001000000000000000002040200, 0x40000000000000000000000000000000000000002008b00a0000200, 0x10000000000000000000000000000000000000000010a00000000, 0x1000000000200034822000204, 0x1000000000000814280440804, 0x10000000000000000000000000000000000000200024002000a00, 0x4000000000000000000000000000000000000000000a05080400000, 0x4000000000200020080040204, 0x4000000000000281020000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1252 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1252 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252
