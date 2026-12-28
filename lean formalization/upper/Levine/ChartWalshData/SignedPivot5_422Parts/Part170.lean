import Levine.ChartWalshData.SignedPivot5_422Parts.Part167

namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 422 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved53 : Star.Resolved 5 422 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot5_422


namespace Levine.ChartWalshPrice.SignedPivot5_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 2, 12, 4, 0, 8, 16, 8, 0, 0, 16, 16], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps52 : List LocalDoubleCut.Six.Pivot := [(2, 4), (5, 6), (4, 8), (6, 10), (5, 14), (1, 6), (3, 7), (6, 8), (6, 13), (2, 5), (4, 7), (1, 5), (3, 9), (4, 13), (5, 7), (1, 4)]
def entry52 : Sparse.Entry 15 := ⟨scheme52, [0, 1, 2, 7, 8, 4, 9, 10, 11], addr52⟩

end Levine.ChartWalshPrice.SignedPivot5_422
