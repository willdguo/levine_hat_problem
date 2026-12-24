import Levine.ChartWalshData.SignedPivot4_4519Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4519) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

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

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000000000200000000000000008aa28aaaaaaa, 0x4000400000004000000000000000000040004000000040000ccc4ccc8cccc, 0x100000000000004000000000000000000000004000000040000466600006666, 0x10000000d070c0f0e0f0, 0x200000000000000000000000000040000000010000000425200004852, 0x400040000000400000000000000000002000100000000000014340c143c34, 0x100000000000004000000000000000000000001000000000000000086969496, 0x100000000000000000000000000000000000000000010000000df00cf00df00, 0x4000400000000000000000000000000040000000010000000000045aa55aa, 0x200000001000000000000000000020001000000000000134401c803c8, 0x1000000000000000000000001000000000000896689628962, 0x1000000000000000000000000000000000000000000000000000fb00df00db0, 0x4000400000000000000000000000000020000000000000000851285528512, 0x200000001000000000000000000040004000000040000c034c334c130, 0x1000000000000000000000004000000040000499249964992]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4519 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4519 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519
