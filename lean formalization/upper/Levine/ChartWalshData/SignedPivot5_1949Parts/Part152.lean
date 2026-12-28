import Levine.ChartWalshData.SignedPivot5_1949Parts.Part149

namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 1949 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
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
theorem resolved53 : Star.Resolved 5 1949 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 30, 16, 2, 0, 4, 0, 24, 0, 8, 0, 16], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps52 : List LocalDoubleCut.Six.Pivot := [(2, 14), (11, 14), (5, 10), (4, 14), (0, 6), (5, 6), (7, 13), (3, 8), (13, 14), (0, 14), (3, 4), (5, 11), (12, 14), (0, 12), (2, 3), (9, 11), (1, 3), (8, 11)]
def entry52 : Sparse.Entry 15 := ⟨scheme52, [0, 6, 5, 14, 4, 8, 15, 16, 3, 7, 17, 18, 13, 1, 19, 20, 21, 54], addr52⟩

end Levine.ChartWalshPrice.SignedPivot5_1949
