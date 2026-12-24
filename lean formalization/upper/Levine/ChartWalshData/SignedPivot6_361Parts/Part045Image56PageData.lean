import Levine.ChartWalshData.SignedPivot6_361Parts.Part044
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot6_361
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout56Page : Pages.Layout 18 12 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan56Page : Plan := pool.extend plan ⟨56, by decide⟩
def bank56Page : ℕ → List ℕ := fun _ => [3, 1, 20, 4, 26, 32, 19, 31, 24, 8, 9, 21, 22, 25, 28, 41, 42, 43, 44, 30, 34, 45, 46, 47]
def addr56Page (y x : ℕ) := addr56 (layout56Page.restore y x).val
def page56Test := Pages.checkOrGuard 6 6 grid4.rotate layout56Page scheme56
  plan56Page bank56Page guard addr56Page

theorem scheme56PageOk : scheme56.valid 6 ⟨56, by decide⟩ = true := by kernel_check_true
theorem layout56PageOk : Pages.valid 6 4 6 layout56Page scheme56 = true := by kernel_check_true
theorem layout56PageInv : layout56Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_361
