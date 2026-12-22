import Levine.ChartWalshData.SignedPivot4_4697Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4697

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
  ⟨fill 0x31, fill 0x5401⟩,
  ⟨fill 0xa2, fill 0xd02⟩,
  ⟨fill 0xb4, fill 0x1308⟩,
  ⟨fill 0x8, fill 0x7f80⟩], [
  ⟨0, 1, fill 0x15c0⟩,
  ⟨0, 2, fill 0x15c0⟩,
  ⟨0, 3, fill 0x140a⟩,
  ⟨1, 2, fill 0x15c0⟩,
  ⟨1, 3, fill 0x57d⟩,
  ⟨2, 3, fill 0x1177⟩]⟩

theorem noGraph : casesByBlock.test 4 4697 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 4697 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_4697
