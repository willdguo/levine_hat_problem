import Levine.ChartWalshData.SignedPivot4_1330Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1330 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1330 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20002000000000000000000000002000000000000aaaaaaaaaaaa, 0x800000400040000000000000000000000000000000000000cccccccccccc, 0x200010000000000000000000000000002000000000000664600006666, 0x800000400040000000000000000000000000000010000000b070f070f070, 0x20001000000000000000000000000000100001000000000005a5a5a5a, 0x1000000030142c2c203c, 0x20002000000000000000000000001000010000000000082048216, 0x800000000000000000000000000000000000000000000200ff00ff00ff00, 0x20002000200000000000000000000000100000000000255aa55aa55aa, 0x40004000000000000000000000000000000000020032cc21cc23c4, 0x10000000000000000000000000001000000000002984689648964, 0x40004000000000000000000000000000000100020007f00ff00970, 0x100000000000000000000000000020000010000028552a55a215a, 0x8000000000000000000000000000000000000000010002004214c32c813c, 0x200020002000000000000000000000002000001000002409668846900]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1330 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1330 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330
