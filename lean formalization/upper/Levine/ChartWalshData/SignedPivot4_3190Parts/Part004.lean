import Levine.ChartWalshData.SignedPivot4_3190Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3190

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

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000a22000000020000000200000000a8aa0a2a2a2a, 0x4c4400000000000000000000000088804c4c0808, 0x2000000000000000000000000000000020000000200000000202000000022, 0x10000000000000000000000000000000000000100000200000303050f03070, 0x1000000000000000000000085a5000000010000000000020000181a00001a5a, 0x1000000000000000000000c3c300000000000010000020000000001c141838, 0x100000000000000000000000000000000010000000000020000000016961012, 0x100000000000000020000007f00010000000000100000000000bd005f003200, 0x1000000000000000020000552a01000001000000000000000015aa552a0122, 0x10000000000000002000000334c010000000000100000000000318c124c1140, 0x10000000000000000200000946010000010000000000000000992618460142, 0x200000000000000020000f00f0001000000000000002000000db00ef00330, 0x20000005aa4000100020000000200020000a51a045a2112, 0x2000000000000000200002cc2000100000000000000200000811c431c0130, 0x20000009649000100020000000200020000219649960102]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3190 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3190 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190
