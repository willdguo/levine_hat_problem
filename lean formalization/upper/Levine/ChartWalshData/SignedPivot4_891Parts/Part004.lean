import Levine.ChartWalshData.SignedPivot4_891Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_891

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

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x228aa000000000000000800000a8a2aaa20aa, 0x400000004048c4000000000000000800008c4448cc8cc8, 0x100000000402600000000000000000000064600000446, 0x400000004000f0000000000000100000009080207000e0, 0x10000000008120000100000000000000000004a520040, 0x2838000010000000000000001c0808042c08, 0x2001200000000000010000000000000028484, 0x690000001000000010000200960062008d00, 0x241a800000000000000000002108a40a205a8, 0x400000004001c000000000000000000200124001c421cc, 0x100000000000000001000000010000002984201060100, 0x400000004009e0000000000000000002000ec00b700ce0, 0x1000000000000000000000000000800028440215aa00a, 0x412c00000000000000080200820c400c0004, 0x2690400000000000000000002080448060002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 891 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 891 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_891
