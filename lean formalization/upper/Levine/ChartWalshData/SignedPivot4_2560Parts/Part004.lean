import Levine.ChartWalshData.SignedPivot4_2560Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2560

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

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000080800888a0220a002020, 0x80800808800408000000, 0x20000000000000000000000000020, 0x80a00080a02000002020, 0x10000000000000000000200000000, 0x200000002408100020, 0x10000000080000000000002100000, 0x80000800a0000a002000, 0x10000000000000080002200000000, 0x800000000400002100, 0x10000000000000800802408000100, 0x1a00880002000100120, 0x20000000081000008a00200102100, 0x1200008002402100120, 0x20000000001800800000408102100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2560 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2560 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2560
