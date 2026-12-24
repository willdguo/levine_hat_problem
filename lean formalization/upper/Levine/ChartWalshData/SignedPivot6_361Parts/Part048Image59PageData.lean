import Levine.ChartWalshData.SignedPivot6_361Parts.Part047
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot6_361
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout59Page : Pages.Layout 18 12 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan59Page : Plan := pool.extend plan ⟨59, by decide⟩
def bank59Page : ℕ → List ℕ := fun _ => [7, 20, 4, 1, 21, 30, 41, 36, 25, 48, 8, 22, 11, 32, 34, 24, 5, 35, 31, 43, 42, 49, 50, 51, 2, 33, 14, 52, 53, 54]
def addr59Page (y x : ℕ) := addr59 (layout59Page.restore y x).val
def page59Test := Pages.checkOrGuard 6 6 grid4.rotate layout59Page scheme59
  plan59Page bank59Page guard addr59Page

theorem scheme59PageOk : scheme59.valid 6 ⟨59, by decide⟩ = true := by kernel_check_true
theorem layout59PageOk : Pages.valid 6 4 6 layout59Page scheme59 = true := by kernel_check_true
theorem layout59PageInv : layout59Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_361
