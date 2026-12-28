import Levine.ChartWalshData.SignedPivot5_1250Parts.Part100

namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 1250 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved59 : Star.Resolved 5 1250 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 30, 2, 4, 0, 8, 0, 8, 16, 16, 0, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(5, 6), (8, 14), (0, 2), (7, 14), (6, 14), (4, 14), (0, 5), (3, 8), (4, 9), (0, 9), (0, 11), (3, 9), (3, 10), (4, 8), (0, 4), (0, 14), (1, 5), (8, 13)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [6, 2, 11, 35], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_1250
