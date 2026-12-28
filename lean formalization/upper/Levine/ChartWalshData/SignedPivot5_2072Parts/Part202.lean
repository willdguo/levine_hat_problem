import Levine.ChartWalshData.SignedPivot5_2072Parts.Part199

namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 2072 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved53 : Star.Resolved 5 2072 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot5_2072


namespace Levine.ChartWalshPrice.SignedPivot5_2072

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 10, 20, 2, 0, 4, 8, 8, 0, 16, 16, 16], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps52 : List LocalDoubleCut.Six.Pivot := [(3, 7), (4, 12), (2, 13), (1, 6), (4, 13), (10, 13), (6, 13), (2, 11), (6, 8), (9, 11), (4, 5), (1, 4), (0, 6), (3, 8), (3, 9), (3, 5), (7, 13), (8, 13)]
def entry52 : Sparse.Entry 15 := ⟨scheme52, [0, 5, 2, 35, 7, 8, 9, 10, 11, 34, 12, 13, 36, 37], addr52⟩

end Levine.ChartWalshPrice.SignedPivot5_2072
