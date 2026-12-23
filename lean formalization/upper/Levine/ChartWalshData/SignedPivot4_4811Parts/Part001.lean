import Levine.ChartWalshData.SignedPivot4_4811Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x9d0091]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x620062, fill 0x63426342⟩,
  ⟨fill 0x110008, fill 0x55417f80⟩,
  ⟨fill 0x200011, fill 0x1445541⟩,
  ⟨fill 0x400000, fill 0x4600000⟩,
  ⟨fill 0xc80000, fill 0x23800000⟩], [
  ⟨0, 1, fill 0x7240551⟩,
  ⟨0, 2, fill 0x437907ac⟩,
  ⟨0, 3, fill 0x5d90000⟩,
  ⟨1, 2, fill 0x44220362⟩,
  ⟨1, 4, fill 0x3620000⟩,
  ⟨2, 3, fill 0x5d90000⟩,
  ⟨2, 4, fill 0x3620000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4811 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 2) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4811 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811
