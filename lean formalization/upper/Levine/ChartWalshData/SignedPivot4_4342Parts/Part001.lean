import Levine.ChartWalshData.SignedPivot4_4342Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x980056]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xd100d1, fill 0x31013101⟩,
  ⟨fill 0x420042, fill 0x62226222⟩,
  ⟨fill 0xb40008, fill 0x19287f80⟩,
  ⟨fill 0xe80070, fill 0x1a800510⟩,
  ⟨fill 0xb4, fill 0x1928⟩], [
  ⟨0, 1, fill 0x2a823dc⟩,
  ⟨0, 2, fill 0x30b0274c⟩,
  ⟨0, 3, fill 0x321825ce⟩,
  ⟨1, 2, fill 0x22912174⟩,
  ⟨1, 3, fill 0x203920ad⟩,
  ⟨2, 3, fill 0x12210000⟩,
  ⟨2, 4, fill 0x563⟩,
  ⟨3, 4, fill 0x563⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4342 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 2) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4342 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342
