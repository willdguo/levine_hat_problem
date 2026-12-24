import Levine.ChartWalshData.SignedPivot4_4292Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4292) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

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

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80000000000002000000020002000080aaaaaaaa2a, 0x800040008000000000000000040000c4cc08ccc84c, 0x1020000020000000200000000446400006266, 0x800040008010000020000000000000d060a0f0a070, 0x1020000000002000000020000504a00000a5a, 0x100000200000000400000428001c283c, 0x800000000000000002000000000000000082868216, 0x1000000020010000000000000000000c500aa002b00, 0x80000000000000000200000000000a0120, 0x1000010000000000000040000110c20042344, 0x1000040000000000000000000000000912688668964, 0x1000000000020000000000000058008100b30, 0x10000400000000200020002000200008508205a2150, 0x1000000020000000020000000040000c1288238c330, 0x8000020002000200000000418228166910]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4292 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4292 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292
