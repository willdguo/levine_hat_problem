import Levine.ChartWalshData.SignedPivot4_566Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 566) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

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

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa220000000000000000000000000002828200028aa200008a82a2a2a022, 0x400000000000000000000000000040080804000c8c00000c880c0c0c040, 0x62200000000000000000000000000000202000042420000420200004040, 0x9000400080e000000000e0a06060, 0x2000000000000000000000000000021202000000000000000042424040, 0x4000000000000000000000004000000, 0x82000000000000000000000000000000000000282820000000084820002, 0x4008200400083000200d3006700e100, 0xa1000000000000000000000000000000000000000000002518245a24122, 0x4100000000000000000000000000000120000000340020013c001c00100, 0x60000000000000000000000000000029002000281620002914201008100, 0x4000280000009c0020009d003a00120, 0x1200000000000000000000000000008002000201420002815221422100, 0x1000000000000000000000000000008000400042200200801001004000, 0x80200000000000000000000000000020082000049820002089241824102]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 566 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 566 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566
