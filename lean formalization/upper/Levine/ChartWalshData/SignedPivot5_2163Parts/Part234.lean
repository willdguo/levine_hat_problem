import Levine.ChartWalshData.SignedPivot5_2163Parts.Part231

namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 2163 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved59 : Star.Resolved 5 2163 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

end Levine.ChartWalshPrice.SignedPivot5_2163


namespace Levine.ChartWalshPrice.SignedPivot5_2163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 20, 2, 0, 4, 0, 8, 0, 8, 16, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(2, 6), (0, 10), (0, 12), (3, 13), (3, 9), (4, 8), (5, 8), (1, 4), (2, 11), (6, 8), (3, 7), (0, 13), (4, 11), (0, 9), (2, 8), (6, 9), (0, 3), (6, 10), (8, 9), (0, 2), (0, 4), (4, 14), (0, 11), (3, 4), (3, 12), (0, 1), (1, 5), (2, 14)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 1, 10, 3, 16, 39, 19, 20], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_2163
