import Levine.ChartWalshData.SignedPivot3_370Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 370) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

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

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa8a8888a88a882200222, 0x88c800008c8c88c8888880000000, 0x44240042000000000222, 0x100080c00000a0900040002090100010, 0x10000000050100000000000000210, 0x10000808000000000000000000300010, 0x10000000094840000000092100010, 0x100089000000540089008c0092001200, 0x1000000000000018804aa00201002, 0x100001c80000300401c8008c02001200, 0x10000000000008940880690001002, 0x9c000000cb00040042003100030, 0x8418000a040201000010, 0x81080000c03c0008000403300230, 0x28940002000601100010]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 370 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 370 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370
