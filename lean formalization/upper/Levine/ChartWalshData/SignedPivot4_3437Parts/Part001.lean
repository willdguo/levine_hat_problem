import Levine.ChartWalshData.SignedPivot4_3437Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def fill := widen 8 0 0

def blocks := masks 8 0 [
  ]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5541⟩,
  ⟨fill 0x62, fill 0x6102⟩,
  ⟨fill 0xf4, fill 0x2d08⟩], [
  ⟨0, 1, fill 0x2588⟩,
  ⟨0, 2, fill 0x6302⟩,
  ⟨1, 2, fill 0x4715⟩]⟩

theorem noGraph : casesByBlock.test 4 3437 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 3437 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_3437
