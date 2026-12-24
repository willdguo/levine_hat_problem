import Levine.ChartWalshData.SignedPivot6_412Parts.Part026
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot6_412
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout58Page : Pages.Layout 18 12 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan58Page : Plan := pool.extend plan ⟨58, by decide⟩
def bank58Page : ℕ → List ℕ := fun _ => [2, 1, 21, 9, 3, 4, 34, 22, 24, 37, 38, 19, 18, 32, 10, 23, 39, 40]
def addr58Page (y x : ℕ) := addr58 (layout58Page.restore y x).val
def page58Test := Pages.checkOrGuard 6 6 grid4.rotate layout58Page scheme58
  plan58Page bank58Page guard addr58Page

theorem scheme58PageOk : scheme58.valid 6 ⟨58, by decide⟩ = true := by kernel_check_true
theorem layout58PageOk : Pages.valid 6 4 6 layout58Page scheme58 = true := by kernel_check_true
theorem layout58PageInv : layout58Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_412
