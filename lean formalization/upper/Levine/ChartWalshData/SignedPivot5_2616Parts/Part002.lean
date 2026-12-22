import Levine.ChartWalshData.SignedPivot5_2616Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2616

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x19c019c01d501f4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b901b900b20031, fill 0x7281728177225501⟩,
  ⟨fill 0xf200f2003100f2, fill 0x7222722255017222⟩,
  ⟨fill 0x6c006c018800c0, fill 0x2a802a827801410⟩,
  ⟨fill 0x1e400a0, fill 0x25281140⟩], [
  ⟨0, 1, fill 0x2a802a802a80550⟩,
  ⟨0, 2, fill 0x1a261a26187949c6⟩,
  ⟨0, 3, fill 0x1ad14c96⟩,
  ⟨1, 2, fill 0x1ad11ad11b5e54c5⟩,
  ⟨1, 3, fill 0x19f65195⟩,
  ⟨2, 3, fill 0x3271d03⟩]⟩

theorem noGraph : casesByBlock.test 5 2616 2 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 4) && (lane 9 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 5 2616 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot5_2616
