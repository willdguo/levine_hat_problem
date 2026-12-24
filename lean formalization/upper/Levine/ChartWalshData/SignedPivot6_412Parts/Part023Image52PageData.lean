import Levine.ChartWalshData.SignedPivot6_412Parts.Part022
import Levine.ChartWalshStarPages

namespace Levine.ChartWalshPrice.SignedPivot6_412
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed

def layout52Page : Pages.Layout 18 12 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15)], fun
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | _ => ⟨[], []⟩⟩

def plan52Page : Plan := pool.extend plan ⟨52, by decide⟩
def bank52Page : ℕ → List ℕ := fun _ => [0, 1, 2, 19, 3, 20, 21, 4, 22, 23, 5, 6, 18, 24, 7, 25, 8, 26, 27, 9, 28, 29, 30, 31, 32, 33]
def addr52Page (y x : ℕ) := addr52 (layout52Page.restore y x).val
def page52Test := Pages.checkOrGuard 6 6 grid4.rotate layout52Page scheme52
  plan52Page bank52Page guard addr52Page

theorem scheme52PageOk : scheme52.valid 6 ⟨52, by decide⟩ = true := by kernel_check_true
theorem layout52PageOk : Pages.valid 6 4 6 layout52Page scheme52 = true := by kernel_check_true
theorem layout52PageInv : layout52Page.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_412
