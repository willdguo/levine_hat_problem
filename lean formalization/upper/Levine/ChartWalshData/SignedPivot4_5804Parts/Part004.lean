import Levine.ChartWalshData.SignedPivot4_5804Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000000000000000000000022aaaaaaa, 0x40000000000080000000000000004000000000040000004004ccccccc, 0x10001000000000200000000000000040000000000400000000000006666, 0x20000000000000000000001000000000000000000000000070f0f0f0, 0x1000000000000000000000000200005a5a, 0x401000000000200000000001000010000000010000000040000001c3c, 0x10000000000000800000000001000010000000010000000000016969296, 0x1000000000000000000000001000000000000001000000004007f00ff00, 0x401000000000000000000010000000000000010000000000055aa55aa, 0x800000000010000010000000000000000000033cc33cc, 0x20000000000200000000010000010000000000000000000219669966, 0x1000100000000000000000000000000000000000040000004000ef00ff0, 0x4000000000000000000000000000000000000004000000000245aa55a, 0x200000000002000000000000000400000000000000000000423cc33c, 0x800000000000000040000000000000000000268960986]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5804 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5804 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5804 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804
