import Levine.ChartWalshData.SignedPivot5_1949Parts.Part152

namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 1949 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved52 : Star.Resolved 5 1949 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 30, 16, 2, 0, 4, 0, 24, 0, 8, 0, 16], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps51 : List LocalDoubleCut.Six.Pivot := [(2, 14), (11, 14), (5, 10), (6, 12), (0, 12), (13, 14), (0, 13), (4, 8), (3, 8), (2, 13), (10, 14), (4, 7), (3, 14), (0, 8), (3, 9), (2, 7), (4, 11), (7, 14), (9, 11)]
def entry51 : Sparse.Entry 15 := ⟨scheme51, [0, 1, 2, 3, 51, 4, 5, 52, 6, 7, 8, 9, 10, 11, 12, 13, 53], addr51⟩

end Levine.ChartWalshPrice.SignedPivot5_1949
