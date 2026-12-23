import Levine.ChartWalshData.SignedPivot4_2969Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2969) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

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

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000082a000000000000022a000000a802a2000a, 0x4000000000000000000000000004c000000000000004c000000cc00c4400c, 0x6600000000000002660000006400004006, 0x5000000000000000c0000000d000600000, 0x4000000000000000000000000085a000000000000000a000000180000000a, 0x2000000000000000000000000000c0000000000000018000000000004000c, 0x600000000000000900000000002020002, 0x80000000000000000000000000042004000, 0x40000000000000000000000000000000000000000000000000028402a400a, 0x200000000000000000000000000000000000000000000000000c4004c000c, 0x420000006400460002, 0x87000000000000002e0000000d000f00000, 0x20000000000000000000000000050000000000000004a00000018005a000a, 0x40000000000000000000000000020000000000000023c0000001c421c000c, 0x960000009440960006]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2969 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2969 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969
