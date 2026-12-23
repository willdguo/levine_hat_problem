import Levine.ChartWalshData.SignedPivot3_1310Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 1310) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xaaaa000282a82a28a828a088a82a, 0x4c0c88840000c4cc0c4ccc4cc0cccc40, 0x18182626000200002664000000006462, 0x703090a00010e0e00000f070f0d0b030, 0x24241a1a0001424a000018180000181a, 0x10200c00000000101c0c38, 0x28289696000186860000941400009412, 0x7e003f000000e30000007d00f300fc00, 0x2a140000000245a2000000004188552a, 0x320c318c000023c40000314c13cc3148, 0x9824000281460000192481449860, 0xa200fb0001007e00f70095003500c20, 0x1a2400000001000025582418a140a10a, 0x423c813c0010c304033c412cc31cc108, 0x16280000000100002914291441846802]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1310 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1310 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
