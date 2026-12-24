import Levine.ChartWalshData.SignedPivot4_4233Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xdb]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5401⟩,
  ⟨fill 0xfc, fill 0x1488⟩,
  ⟨fill 0xa8, fill 0x6e84⟩], [
  ⟨0, 1, fill 0x44a6⟩,
  ⟨0, 2, fill 0x14ba⟩,
  ⟨1, 2, fill 0x5431⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4233 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4233 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233
