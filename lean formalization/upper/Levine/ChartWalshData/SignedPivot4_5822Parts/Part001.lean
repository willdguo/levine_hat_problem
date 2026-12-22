import Levine.ChartWalshData.SignedPivot4_5822Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5822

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
  ⟨fill 0x41, fill 0x5d01⟩,
  ⟨fill 0xf2, fill 0x4942⟩,
  ⟨fill 0x20, fill 0x144⟩,
  ⟨fill 0x50, fill 0x860⟩], [
  ⟨0, 1, fill 0x924⟩,
  ⟨0, 2, fill 0x942⟩,
  ⟨0, 3, fill 0x942⟩,
  ⟨1, 2, fill 0x1f9⟩,
  ⟨1, 3, fill 0x8dd⟩,
  ⟨2, 3, fill 0x942⟩]⟩

theorem noGraph : casesByBlock.test 4 5822 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 5822 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5822
