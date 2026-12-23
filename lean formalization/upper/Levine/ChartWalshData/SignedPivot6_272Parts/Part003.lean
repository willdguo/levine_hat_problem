import Levine.ChartWalshData.SignedPivot6_272Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 272) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 6 272 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme : Scheme 24 := ⟨[1, 2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[3], [(0, 18), (1, 19), (2, 20), (3, 21), (4, 22), (5, 23), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[0, 3], [(18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[1, 3], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[0, 1, 3], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[2, 3], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[0, 2, 3], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[1, 2, 3], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩,
  ⟨[0, 1, 2, 3], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5), (18, 0), (19, 1), (20, 2), (21, 3), (22, 4), (23, 5)]⟩]⟩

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

def layout : Pages.Layout 24 16 := ⟨[(4, 6), (6, 4), (4, 6), (5, 7), (7, 5), (5, 7), (6, 8), (8, 6), (6, 8), (7, 9), (9, 7), (7, 9), (8, 12), (12, 8), (8, 12), (9, 13), (13, 9), (9, 13), (10, 14), (14, 10), (10, 14), (11, 15), (15, 11), (11, 15), (12, 18), (18, 12), (12, 18), (13, 19), (19, 13), (13, 19), (14, 20), (20, 14), (14, 20), (15, 21), (21, 15), (15, 21), (16, 18), (18, 16), (16, 18), (17, 19), (19, 17), (17, 19), (18, 20), (20, 18), (18, 20), (19, 21), (21, 19), (19, 21)], localRoute⟩

end Levine.ChartWalshPrice.SignedPivot6_272
