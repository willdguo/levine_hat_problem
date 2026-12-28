import Levine.ChartWalshData.SignedPivot5_392Parts.Part118

namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 392 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved53 : Star.Resolved 5 392 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

end Levine.ChartWalshPrice.SignedPivot5_392


namespace Levine.ChartWalshPrice.SignedPivot5_392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 2, 4, 4, 0, 8, 0, 8, 16, 16, 16, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
def ps52 : List LocalDoubleCut.Six.Pivot := [(4, 14), (3, 13), (5, 14), (6, 14), (9, 13), (3, 10), (8, 13), (4, 7), (12, 14), (3, 8), (0, 5), (2, 5), (3, 7), (4, 12), (10, 13)]
def entry52 : Sparse.Entry 15 := ⟨scheme52, [0, 3, 1, 4, 5, 6], addr52⟩

end Levine.ChartWalshPrice.SignedPivot5_392
