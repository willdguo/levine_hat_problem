import Levine.ChartWalshData.SignedPivot5_1250Parts.Part121

namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 1250 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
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
theorem resolved52 : Star.Resolved 5 1250 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

end Levine.ChartWalshPrice.SignedPivot5_1250


namespace Levine.ChartWalshPrice.SignedPivot5_1250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 30, 2, 4, 0, 8, 0, 8, 16, 16, 0, 16], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps51 : List LocalDoubleCut.Six.Pivot := [(4, 7), (10, 13), (6, 8), (7, 14), (8, 14), (5, 14), (6, 7), (2, 11), (0, 11), (11, 13), (4, 12), (7, 8), (10, 11)]
def entry51 : Sparse.Entry 15 := ⟨scheme51, [0, 1, 2, 3, 4, 5, 28, 6, 29, 30], addr51⟩

end Levine.ChartWalshPrice.SignedPivot5_1250
