import Levine.ChartWalshData.SignedPivot5_2279Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2279 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme : Scheme 20 := ⟨[1, 2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[3], [(0, 15), (1, 16), (2, 17), (3, 18), (4, 19), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[0, 3], [(15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[1, 3], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[0, 1, 3], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[2, 3], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[0, 2, 3], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[1, 2, 3], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩,
  ⟨[0, 1, 2, 3], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4), (15, 0), (16, 1), (17, 2), (18, 3), (19, 4)]⟩]⟩

def localRoute : List ℕ → Route 16
  | [] => ⟨[], []⟩
  | [0] => ⟨[0], []⟩
  | [1] => ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [2] => ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [3] => ⟨[3], [(0, 12), (1, 13), (2, 14), (3, 15), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [0, 1] => ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩
  | [0, 2] => ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 3] => ⟨[0, 3], [(12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [1, 2] => ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [1, 3] => ⟨[1, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [2, 3] => ⟨[2, 3], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [0, 1, 2] => ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩
  | [0, 1, 3] => ⟨[0, 1, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [0, 2, 3] => ⟨[0, 2, 3], [(8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [1, 2, 3] => ⟨[1, 2, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | [0, 1, 2, 3] => ⟨[0, 1, 2, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩
  | _ => ⟨[], []⟩

def layout : Pages.Layout 20 16 := ⟨[(4, 5), (5, 4), (4, 5), (5, 6), (6, 5), (5, 6), (6, 7), (7, 6), (6, 7), (7, 8), (8, 7), (7, 8), (8, 10), (10, 8), (8, 10), (9, 11), (11, 9), (9, 11), (10, 12), (12, 10), (10, 12), (11, 13), (13, 11), (11, 13), (12, 15), (15, 12), (12, 15), (13, 16), (16, 13), (13, 16), (14, 17), (17, 14), (14, 17), (15, 18), (18, 15), (15, 18), (16, 18), (18, 16), (16, 18), (17, 18), (18, 17), (17, 18)], localRoute⟩

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem order : scheme.valid 5 66 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem split_ok : Pages.valid 5 4 4 layout scheme = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2279
