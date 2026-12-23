import Levine.ChartWalshData.SignedPivot4_5677Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5677) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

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

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000200020008a2a28a82028a, 0x400000000004000400008c4c4c040c0c4, 0x246, 0x7030000000000000000000000000002000000000004000401000c0c0c0d0e0c0, 0x242400000000000000000000000000000000000000000000000042420000020a, 0x4202000000000000000000000000000000000000000000000000242408102004, 0x1616000000000000000000000000000400000000000200021000068602028286, 0x7e00000000000000000000000000000000000000000000001000e700cb006300, 0x2a1400000000000000000000000000200000000000020002000000004182018a, 0x4c320000000000000000000000000004000000000040004000000000034023c4, 0x1826000000000000000000000000000000000000000000001000016681428142, 0xc3000000000000000000000000000200000000000400040000007e003d003c0, 0x182400000000000000000000000000000000000000000000000885428142814a, 0x3c00000000000000000000000000000000000000000000000008c304c310c304, 0x2014000000000000000000000000000400000000000200020000618649020182]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5677 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5677 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677
