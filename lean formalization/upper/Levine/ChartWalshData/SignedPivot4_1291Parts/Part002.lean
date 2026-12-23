import Levine.ChartWalshData.SignedPivot4_1291Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1291) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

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

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80a000000000000008000000a0a00000000000000000000028200200028, 0xc0c00000000000000000000484800000004000000000000008040404408, 0x60600000000000000000000424200000004000000000000020200004460, 0x800000404010001000000000000000109040606020, 0x40000000000000000000000000010001000000000000000000000004048, 0x20000000000000000000000080800000000000000000000101000202028, 0x0, 0x4b0010001000000000000200830041000100, 0x81000000000000000000000000010001000000000000002118241220120, 0xc1000000000000000800000024800000000000000000200038001400100, 0x60000000000000000000000094000000000000000000002910201620160, 0x200029001600400, 0x41a00000000000000000000014a00000000000000000002801001422440, 0x21c00000000000000000000410800000004000000000200821041000100, 0x600000000000000800000480200000004000000000002009040022100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1291 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1291 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291
