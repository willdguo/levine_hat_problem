import Levine.ChartWalshData.SignedPivot4_5642Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5642) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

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

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x802800000000000000000000000288220200208022a000200008228800088288, 0x880400000480440804000008448844084488, 0x9108000000000000000000000000002400012400662000000000000000004600, 0x80200000209000b000200000301040108010, 0x104000000000000000000000000080000010018000000000000521800000010, 0x1020000000000000000000000000082400002008043800000000340c04180410, 0x1004000000000000000000000002800602000080041004000000120404100410, 0x910001000000000000000000000089000200040022000400000066004400c600, 0x1020010000000000000000000002000200000480000000000000000044884488, 0x8000000100000000000000000000010000010000228800000000000000880288, 0x100000000000000000000000000000000000000200000000000000000, 0x100c000100000000000000000000092000010000000000000000069004900010, 0x1000000100000000000000000000000000002008001004000008201004108010, 0x12c010000000000000000000000812002000018401800200008020440180010, 0x10000000000000000000002000200002090409000000000608440900000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5642 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5642 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642
