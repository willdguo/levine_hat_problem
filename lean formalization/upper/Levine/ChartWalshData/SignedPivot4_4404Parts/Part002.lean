import Levine.ChartWalshData.SignedPivot4_4404Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4404) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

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

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20a0000000000a0a0000000000000000a0a000000080080200a0, 0x4808000000000000000084840000040448080480, 0x8081000000000002000000000000000024040000040000000004, 0x20a00000000000000000000000000000a000000000a050108080, 0x0, 0x8181000000000202000000000000000024240000042418180424, 0x100000000004000000000000000000084040000000000028080, 0x500000000005800000000000000000001000000850042002500, 0x58000000000000a0000000000000000012000000000100a0500, 0x8021000000001208000000000000000000000000018402402000, 0x2000000000000802000000000000000000000000800018420024, 0x180000005200a400420, 0x5a000000000000000000210000008400005aa400, 0x2480000000000802000000000000000000200000812442008104, 0x8421000000001000000000000000000020800000008008122100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4404 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4404 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404
