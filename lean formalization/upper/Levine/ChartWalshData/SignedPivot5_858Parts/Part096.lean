import Levine.ChartWalshData.SignedPivot5_858Parts.Part093

namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok63 :
    LocalDoubleCut.Six.test grid5.rotate 858 six63 ps63 entry63
      (pool.extend plan 63) guard 63 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_858


namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved63 : Star.Resolved 5 858 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six63 ps63
    entry63 (pool.extend plan 63) guard 63 ok63

end Levine.ChartWalshPrice.SignedPivot5_858


namespace Levine.ChartWalshPrice.SignedPivot5_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 0, 20, 0, 4, 8, 8, 8, 0, 16, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps58 : List LocalDoubleCut.Six.Pivot := [(2, 11), (3, 4), (1, 12), (6, 10), (8, 14), (0, 11), (0, 2), (7, 8), (6, 12), (8, 10), (3, 13), (4, 11), (0, 1), (0, 12), (2, 6)]
def entry58 : Sparse.Entry 15 := ⟨scheme58, [0, 1, 2, 24], addr58⟩

end Levine.ChartWalshPrice.SignedPivot5_858
