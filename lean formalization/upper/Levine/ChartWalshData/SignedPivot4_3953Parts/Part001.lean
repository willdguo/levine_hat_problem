import Levine.ChartWalshData.SignedPivot4_3953Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3953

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

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x51, fill 0x5241⟩,
  ⟨fill 0xe2, fill 0x7a02⟩,
  ⟨fill 0x34, fill 0x7808⟩,
  ⟨fill 0x80, fill 0x1b00⟩], [
  ⟨0, 1, fill 0x1688⟩,
  ⟨0, 2, fill 0x1b02⟩,
  ⟨0, 3, fill 0x4e02⟩,
  ⟨1, 2, fill 0x1801⟩,
  ⟨1, 3, fill 0x6e88⟩,
  ⟨2, 3, fill 0x2e03⟩]⟩

theorem noGraph : casesByBlock.test 4 3953 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 3953 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_3953
