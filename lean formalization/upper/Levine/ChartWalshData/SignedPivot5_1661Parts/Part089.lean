import Levine.ChartWalshData.SignedPivot5_1661Parts.Part086

namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok65 :
    LocalDoubleCut.Six.test grid5.rotate 1661 six65 ps65 entry65
      (pool.extend plan 65) guard 65 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1661


namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved65 : Star.Resolved 5 1661 (pool.extend plan 65) guard 65 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six65 ps65
    entry65 (pool.extend plan 65) guard 65 ok65

end Levine.ChartWalshPrice.SignedPivot5_1661


namespace Levine.ChartWalshPrice.SignedPivot5_1661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six64 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 22, 24, 2, 0, 4, 8, 8, 0, 16, 0, 0], ![false, true, true, false, false, true, true, true, true, false, false, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps64 : List LocalDoubleCut.Six.Pivot := [(1, 6), (1, 2), (2, 7), (6, 8), (2, 6), (5, 9), (2, 14), (6, 7), (7, 8), (3, 7), (1, 4), (8, 12), (2, 10)]
def entry64 : Sparse.Entry 15 := ⟨scheme64, [4, 8, 10, 13, 9, 5], addr64⟩

end Levine.ChartWalshPrice.SignedPivot5_1661
