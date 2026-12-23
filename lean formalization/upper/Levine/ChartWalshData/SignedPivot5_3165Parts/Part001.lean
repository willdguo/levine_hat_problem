import Levine.ChartWalshData.SignedPivot5_3165Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1e6]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x131, fill 0x7701⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0xc0, fill 0x504⟩,
  ⟨fill 0x1b4, fill 0x5e08⟩,
  ⟨fill 0x180, fill 0x2620⟩], [
  ⟨0, 3, fill 0x2720⟩,
  ⟨0, 4, fill 0x654⟩,
  ⟨1, 4, fill 0x91d⟩,
  ⟨2, 3, fill 0x7c1⟩,
  ⟨2, 4, fill 0x7c1⟩,
  ⟨3, 4, fill 0x2a80⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3165 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 3165 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165
