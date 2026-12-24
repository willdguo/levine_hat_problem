import Levine.ChartWalshData.SignedPivot6_361Parts.Part041
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot6_361
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout53Page : Pages.Layout 18 12 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan53Page : Plan := pool.extend plan ⟨53, by decide⟩
def bank53Page : ℕ → List ℕ := fun _ => [1, 2, 19, 3, 20, 21, 4, 5, 22, 6, 23, 24, 7, 8, 25, 26, 27, 28, 29, 30, 31]
def addr53Page (y x : ℕ) := addr53 (layout53Page.restore y x).val
def page53Test := Pages.checkOrGuard 6 6 grid4.rotate layout53Page scheme53
  plan53Page bank53Page guard addr53Page

theorem scheme53PageOk : scheme53.valid 6 ⟨53, by decide⟩ = true := by kernel_check_true
theorem layout53PageOk : Pages.valid 6 4 6 layout53Page scheme53 = true := by kernel_check_true
theorem layout53PageInv : layout53Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_361
