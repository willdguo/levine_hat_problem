import Levine.ChartWalshData.SignedPivot4_5022Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5022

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
  ⟨fill 0xb1, fill 0x4041⟩,
  ⟨fill 0xc2, fill 0x7822⟩,
  ⟨fill 0x94, fill 0x6c28⟩,
  ⟨fill 0x80, fill 0x1444⟩], [
  ⟨0, 1, fill 0x40f4⟩,
  ⟨0, 2, fill 0x40f4⟩,
  ⟨1, 2, fill 0x5481⟩,
  ⟨1, 3, fill 0x549⟩,
  ⟨2, 3, fill 0x1143⟩]⟩

theorem noGraph : casesByBlock.test 4 5022 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 5022 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5022
