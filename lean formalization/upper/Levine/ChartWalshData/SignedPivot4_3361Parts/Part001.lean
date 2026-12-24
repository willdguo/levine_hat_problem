import Levine.ChartWalshData.SignedPivot4_3361Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3361) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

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

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000800028002800, 0x800000000848000000000000000000040004000000000000040440400840, 0x2000000000000000000000000004000000000000040400002040, 0x800000002040000000000000000000000000000000000000801060402040, 0x808000000000000000000040000000000000000001000000840, 0x20000000000000000000008002800, 0x0, 0x800000002800000000000000000000000000000000000000960028000100, 0x8000000000000000000040000000000000000140040000100, 0x40000000000000000000020000000000000000120400000100, 0x100400400100, 0x40000000000000000000000000000000000000020000000000, 0x20000000000000000800020400000, 0x800000000008000000000000000000040004000000000000021000000000, 0x2800000000000000000000000004000000000000001048000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361


namespace Levine.ChartWalshPrice.SignedPivot4_3361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3361 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3361 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3361
