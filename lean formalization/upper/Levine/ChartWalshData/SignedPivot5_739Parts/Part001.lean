import Levine.ChartWalshData.SignedPivot5_739Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_739

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xde01a801d301d2]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x11201f900310071, fill 0x5e02158155415401⟩,
  ⟨fill 0x190011a00d20164, fill 0x3e04218261424148⟩,
  ⟨fill 0x1c000c801400188, fill 0x3f4078a039204180⟩,
  ⟨fill 0xc00000000000d2, fill 0x720000000006142⟩,
  ⟨fill 0x188000000000050, fill 0x4180000000000144⟩,
  ⟨fill 0x140, fill 0x3920⟩], [
  ⟨0, 1, fill 0x62a930b031ac5304⟩,
  ⟨0, 2, fill 0x21ac23c223c25304⟩,
  ⟨0, 3, fill 0xbc0000000000000⟩,
  ⟨0, 4, fill 0x52aa⟩,
  ⟨1, 2, fill 0x13c113c14125⟩,
  ⟨1, 3, fill 0xbc0000000000000⟩,
  ⟨1, 4, fill 0x416b000000000000⟩,
  ⟨1, 5, fill 0x13c1⟩,
  ⟨2, 3, fill 0x226c⟩,
  ⟨2, 4, fill 0x416b⟩,
  ⟨2, 5, fill 0x3003⟩,
  ⟨4, 5, fill 0x13c1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_739


namespace Levine.ChartWalshPrice.SignedPivot5_739

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 739 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_739


namespace Levine.ChartWalshPrice.SignedPivot5_739

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 4) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_739


namespace Levine.ChartWalshPrice.SignedPivot5_739

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 739 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_739
