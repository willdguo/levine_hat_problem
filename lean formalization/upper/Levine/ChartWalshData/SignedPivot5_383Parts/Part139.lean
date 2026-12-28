import Levine.ChartWalshData.SignedPivot5_383Parts.Part136

namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 383 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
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
theorem resolved60 : Star.Resolved 5 383 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 16, 8, 0, 0, 16, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(4, 14), (9, 14), (0, 5), (4, 9), (2, 14), (6, 14), (2, 9), (8, 13), (7, 9), (9, 10), (10, 14), (7, 14), (0, 4), (2, 6), (8, 14), (1, 4), (0, 2), (0, 9), (1, 5), (4, 6), (8, 12), (0, 7), (1, 8), (3, 4), (7, 8), (13, 14)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 3, 1, 33, 13, 38, 44, 51, 24, 52, 53, 10, 17, 4, 32, 54, 55, 56], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_383
