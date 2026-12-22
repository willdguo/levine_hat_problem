import Levine.ChartWalshData.SignedPivot4_5420Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5420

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

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xb1, fill 0x1601⟩,
  ⟨fill 0x62, fill 0x4102⟩,
  ⟨fill 0x74, fill 0x5f08⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x80, fill 0x4204⟩,
  ⟨fill 0x40, fill 0x2620⟩], [
  ⟨0, 1, fill 0x4114⟩,
  ⟨0, 3, fill 0x216a⟩,
  ⟨0, 4, fill 0x468a⟩,
  ⟨0, 5, fill 0x32d4⟩,
  ⟨1, 5, fill 0x4114⟩,
  ⟨2, 5, fill 0x1143⟩,
  ⟨4, 5, fill 0x468a⟩]⟩

theorem noGraph : casesByBlock.test 4 5420 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 5420 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5420
