import Levine.ChartWalshData.SignedPivot5_383Parts.Part151

namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 383 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved53 : Star.Resolved 5 383 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 16, 8, 0, 0, 16, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps52 : List LocalDoubleCut.Six.Pivot := [(2, 4), (4, 14), (4, 10), (5, 7), (4, 8), (0, 14), (0, 4), (7, 14), (5, 13), (7, 13), (2, 6), (4, 6), (6, 13), (10, 14), (4, 9), (0, 13), (2, 14), (0, 5), (1, 4), (5, 8), (13, 14), (1, 5), (1, 12), (4, 5), (5, 11), (6, 8), (6, 11), (8, 13), (10, 13)]
def entry52 : Sparse.Entry 15 := ⟨scheme52, [0, 2, 33, 5, 3, 6, 7, 8, 9, 10, 11, 12], addr52⟩

end Levine.ChartWalshPrice.SignedPivot5_383
