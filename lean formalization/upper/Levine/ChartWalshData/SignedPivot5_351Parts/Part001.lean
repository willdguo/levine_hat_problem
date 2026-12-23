import Levine.ChartWalshData.SignedPivot5_351Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x113]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xb1, fill 0x5641⟩,
  ⟨fill 0x64, fill 0x7808⟩,
  ⟨fill 0x52, fill 0x6602⟩], [
  ⟨0, 1, fill 0x6306⟩,
  ⟨0, 2, fill 0x7088⟩,
  ⟨1, 2, fill 0x5301⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 351 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 351 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351
