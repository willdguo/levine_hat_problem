import Levine.ChartWalshData.SignedPivot5_758Parts.Part198

namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 758 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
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
theorem resolved52 : Star.Resolved 5 758 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 2, 24, 28, 0, 4, 24, 8, 0, 16, 16, 16], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps51 : List LocalDoubleCut.Six.Pivot := [(2, 10), (4, 13), (10, 13), (1, 9), (0, 13), (3, 10), (4, 14), (7, 14), (0, 9), (2, 13), (6, 10), (0, 7), (3, 13), (4, 10)]
def entry51 : Sparse.Entry 15 := ⟨scheme51, [0, 1, 2, 41, 3, 4, 42, 5, 43, 6, 44, 7, 8, 45], addr51⟩

end Levine.ChartWalshPrice.SignedPivot5_758
