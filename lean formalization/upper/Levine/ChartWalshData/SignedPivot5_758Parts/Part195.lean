import Levine.ChartWalshData.SignedPivot5_758Parts.Part192

namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 758 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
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
theorem resolved54 : Star.Resolved 5 758 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

end Levine.ChartWalshPrice.SignedPivot5_758


namespace Levine.ChartWalshPrice.SignedPivot5_758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 24, 28, 0, 4, 24, 8, 0, 16, 16, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps53 : List LocalDoubleCut.Six.Pivot := [(8, 10), (0, 13), (4, 10), (10, 13), (2, 4), (2, 7), (1, 9), (2, 6), (1, 3), (0, 10), (2, 14), (2, 13), (2, 3), (6, 7)]
def entry53 : Sparse.Entry 15 := ⟨scheme53, [0, 1, 5, 46, 13, 49, 14, 47, 15, 50, 9, 11, 51, 52, 53], addr53⟩

end Levine.ChartWalshPrice.SignedPivot5_758
