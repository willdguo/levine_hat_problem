import Levine.ChartWalshData.SignedPivot5_2026Parts.Part018
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot5_2026
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout65Page : Pages.Layout 15 12 := ⟨[(4, 5), (5, 4), (4, 5), (5, 6), (6, 5), (5, 6), (6, 7), (7, 6), (6, 7), (7, 8), (8, 7), (7, 8), (8, 10), (10, 8), (8, 10), (9, 11), (11, 9), (9, 11), (10, 12), (12, 10), (10, 12), (11, 13), (13, 11), (11, 13)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan65Page : Plan := pool.extend plan ⟨65, by decide⟩
def bank65Page : ℕ → List ℕ := fun _ => [1, 2, 6, 0]
def addr65Page (y x : ℕ) := addr65 (layout65Page.restore y x).val
def page65Test := Pages.checkOrGuard 5 3 grid4.rotate layout65Page scheme65
  plan65Page bank65Page guard addr65Page

theorem scheme65PageOk : scheme65.valid 5 ⟨65, by decide⟩ = true := by kernel_check_true
theorem layout65PageOk : Pages.valid 5 4 3 layout65Page scheme65 = true := by kernel_check_true
theorem layout65PageInv : layout65Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2026
