import Levine.ChartWalshData.SignedPivot4_4246Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4246) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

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

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000088a200000008000000000000028228a8208a, 0x80040000000088c400000008000000040000448c4cc04088, 0x10000000910100000000006600000000000000040000460600006202, 0x1000100090600000000010e000000000000000000000409060e06090, 0x1000012500000000184200000000000000000000421a0000421a, 0x20000102400000000182400000000000000000000000004082408, 0x6000000000108600000000000000000000000000800482, 0x1000100093000000000000000000000000000000000002000f004400, 0x1000820500000000018200000000000000000000000045884402, 0x2000012040000000001c000000000000000000000028c23c00300, 0x20000000000000000000000000000000000000609600102, 0x4000000000006000000000000000000000069006c00210, 0x20000000000000000814200000008000000000000041a04400018, 0x10400000000812000000008000000040000021002284108, 0x10000000904100000000000000000000000000040000009260804100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4246 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4246 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246
