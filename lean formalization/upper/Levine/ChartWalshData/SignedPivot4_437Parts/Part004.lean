import Levine.ChartWalshData.SignedPivot4_437Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_437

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

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000008000000000000000000000000000282000200280282002000, 0x8000000080000000000000000000000000000800040040840c0040040, 0x2000000004200002040, 0x8000c010204000100040, 0x200100000000042000842, 0x100000000000000800, 0x8214000000140002, 0x830043002800c3000000, 0x201000000, 0x2000200000003040000, 0x281000104084281000000, 0x800000008000000000000000000000000000001100200004002000800, 0x80008110204080102002, 0xc314000082100000, 0x800000008000000000000000000000000000201100000000040042802]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 437 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 437 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437
