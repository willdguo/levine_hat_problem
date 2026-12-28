import Levine.ChartWalshData.SignedPivot5_1959Parts.Part100

namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok63 :
    LocalDoubleCut.Six.test grid5.rotate 1959 six63 ps63 entry63
      (pool.extend plan 63) guard 63 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1959


namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved63 : Star.Resolved 5 1959 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six63 ps63
    entry63 (pool.extend plan 63) guard 63 ok63

end Levine.ChartWalshPrice.SignedPivot5_1959


namespace Levine.ChartWalshPrice.SignedPivot5_1959

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 30, 16, 2, 0, 4, 0, 24, 0, 8, 16, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(2, 6), (11, 14), (8, 12), (4, 8), (0, 8), (0, 6), (2, 14), (1, 5), (0, 10), (3, 9), (4, 11), (1, 6), (8, 9), (9, 13), (0, 5), (1, 2), (1, 14), (6, 8)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 2, 6, 10, 1, 13], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_1959
