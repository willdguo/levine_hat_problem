import Levine.ChartWalshData.SignedPivot3_1288Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 1288) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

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

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa8888a8a00000aaa2aaa2888802a, 0x8488c8cc84c404408cc0c8c4cccc40c, 0x18082404420200000266000000004420, 0x50a0308000000000000020a040408060, 0xa51808818440400000020200000048, 0x102c2c0cc1420000000000002c040428, 0x40690484484800040000048600008406, 0x81008b00600000002f002e00a400, 0xa000000000000440a0008, 0x118c02c8204400002104224c200c, 0x10409004894600000000092608460022, 0x500f0000000e00000be0038006c00140, 0xa010800002040014a240a2442254a, 0x18c3000008c00000032c012c0204c128, 0x48860180000060040986218668866104]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1288 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1288 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288
