import Levine.ChartWalshData.SignedPivot5_1647Parts.Part121

namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 1647 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1647


namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved60 : Star.Resolved 5 1647 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

end Levine.ChartWalshPrice.SignedPivot5_1647


namespace Levine.ChartWalshPrice.SignedPivot5_1647

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 14, 8, 2, 0, 4, 0, 8, 0, 0, 16, 16], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
def ps59 : List LocalDoubleCut.Six.Pivot := [(2, 3), (5, 6), (6, 8), (3, 4), (1, 7), (3, 8), (10, 11), (1, 2), (6, 7), (3, 14), (12, 13), (1, 5), (10, 14), (4, 6)]
def entry59 : Sparse.Entry 15 := ⟨scheme59, [0, 3, 51, 12, 5, 10, 47, 52, 13, 53], addr59⟩

end Levine.ChartWalshPrice.SignedPivot5_1647
