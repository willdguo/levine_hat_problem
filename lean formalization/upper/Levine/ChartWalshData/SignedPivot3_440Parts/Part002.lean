import Levine.ChartWalshData.SignedPivot3_440Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 440) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xaa2a08080800000000008aa00aa80008, 0x8c080c080000000480004c8408c8400c, 0x400000000040000424400004004, 0x1000a000d0d000705050, 0x24200000000010000000585000005050, 0x20200000000000120001c2400101014, 0x80000010000000002001014, 0x1000a00095000f004000, 0x28100000000010000000000005a04008, 0xc3200000c000001200011840384000c, 0x22000000040000010000106409440000, 0xa100c000c000000000006f00f300040, 0xa40a0408040000000000815004580040, 0x802800080000000480000214021c0014, 0x28100800000000040000019409144010]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 440 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 440 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
