import Levine.ChartWalshData.SignedPivot5_758Parts.Part183

namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok57 :
    LocalDoubleCut.Six.test grid5.rotate 758 six57 ps57 entry57
      (pool.extend plan 57) guard 57 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved57 : Star.Resolved 5 758 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six57 ps57
    entry57 (pool.extend plan 57) guard 57 ok57

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 24, 28, 0, 4, 24, 8, 0, 16, 16, 16], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps56 : List LocalDoubleCut.Six.Pivot := [(0, 10), (2, 4), (0, 13), (2, 8), (7, 9), (1, 7), (2, 14), (0, 9), (4, 14), (6, 14), (2, 3), (5, 13), (3, 7), (2, 9), (0, 2), (0, 8), (3, 14), (4, 5), (0, 12), (2, 6), (2, 13), (6, 9), (7, 13), (9, 10)]
def entry56 : Sparse.Entry 15 := ⟨scheme56, [0, 4, 10, 5, 15, 8, 48, 9, 11, 46, 47, 12, 3, 6, 44, 20, 21], addr56⟩

end Levine.ChartWalshPrice.SignedPivot5_758
