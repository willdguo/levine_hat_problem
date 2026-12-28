import Levine.ChartWalshData.SignedPivot5_383Parts.Part139

namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok58 :
    LocalDoubleCut.Six.test grid5.rotate 383 six58 ps58 entry58
      (pool.extend plan 58) guard 58 = true := by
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
theorem resolved58 : Star.Resolved 5 383 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six58 ps58
    entry58 (pool.extend plan 58) guard 58 ok58

end Levine.ChartWalshPrice.SignedPivot5_383


namespace Levine.ChartWalshPrice.SignedPivot5_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 16, 8, 0, 0, 16, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps56 : List LocalDoubleCut.Six.Pivot := [(2, 4), (7, 14), (5, 7), (2, 14), (0, 5), (4, 14), (8, 9), (5, 10), (7, 10), (7, 13), (8, 14), (1, 7), (9, 11), (10, 14), (2, 9), (7, 8), (2, 6), (4, 7), (13, 14), (0, 8), (2, 3)]
def entry56 : Sparse.Entry 15 := ⟨scheme56, [0, 1, 33, 18, 6, 14, 12, 22, 48, 17, 5, 43, 23, 49, 50], addr56⟩

end Levine.ChartWalshPrice.SignedPivot5_383
