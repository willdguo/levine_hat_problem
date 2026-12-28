import Levine.ChartWalshData.SignedPivot5_758Parts.Part162

namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok64 :
    LocalDoubleCut.Six.test grid5.rotate 758 six64 ps64 entry64
      (pool.extend plan 64) guard 64 = true := by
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
theorem resolved64 : Star.Resolved 5 758 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six64 ps64
    entry64 (pool.extend plan 64) guard 64 ok64

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six63 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 24, 28, 0, 4, 24, 8, 0, 16, 16, 16], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps63 : List LocalDoubleCut.Six.Pivot := [(8, 10), (1, 7), (6, 10), (4, 10), (1, 13), (1, 9), (0, 10), (10, 13), (2, 9), (6, 9), (4, 9), (7, 10), (1, 3), (1, 12), (2, 8), (9, 10)]
def entry63 : Sparse.Entry 15 := ⟨scheme63, [0, 1, 46, 4, 20, 21, 50, 5, 64, 9, 16], addr63⟩

end Levine.ChartWalshPrice.SignedPivot5_758
