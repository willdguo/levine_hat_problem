import Levine.ChartWalshData.SignedPivot4_5844Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5844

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
  ⟨fill 0xa1, fill 0x1041⟩,
  ⟨fill 0xc0, fill 0x5044⟩,
  ⟨fill 0x80, fill 0x4450⟩,
  ⟨fill 0xe0, fill 0x5100⟩], [
  ⟨0, 1, fill 0x1170⟩,
  ⟨0, 2, fill 0x5064⟩,
  ⟨0, 3, fill 0x5064⟩,
  ⟨1, 2, fill 0x4141⟩,
  ⟨1, 3, fill 0x5031⟩,
  ⟨2, 3, fill 0x5064⟩]⟩

theorem noGraph : casesByBlock.test 4 5844 0 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 4 5844 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5844
