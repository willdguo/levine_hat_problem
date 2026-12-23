import Levine.ChartWalshData.SignedPivot4_5599Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5599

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

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000800000000000000000000202000000000088808280, 0x8088000000000000400044840000000000000000004000000000000088c4c0c4, 0x8088000200000000000044040000000000000000000002000000000000004244, 0x4000508000000000000000000040002000000000005000d0, 0x200000000000050000000000000000000000002000000000000000050, 0x14040000000000000000000000200000000000100014, 0x200000000000014840000000000000000000200000000000000040094, 0x820000000000000040000100000000000000000000000200000000008000c300, 0x8200000000000000000000000000000000000000000200000000000000804180, 0x88000000000000000001040000000000000000004002000000000000c00380, 0x88000000000000000000040000000000000000000000000000000080048100, 0x1000000000000000000004002200000000008500110, 0x100100, 0x200000000000000400001000000000000000000000000200000000000140100, 0x200000000000000000000000000000000000000000200000000000008100110]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5599 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5599 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599
