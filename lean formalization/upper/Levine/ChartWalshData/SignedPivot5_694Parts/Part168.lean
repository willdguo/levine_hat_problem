import Levine.ChartWalshData.SignedPivot5_694Parts.Part165

namespace Levine.ChartWalshPrice.SignedPivot5_694

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 694 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_694


namespace Levine.ChartWalshPrice.SignedPivot5_694

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem resolved54 : Star.Resolved 5 694 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

end Levine.ChartWalshPrice.SignedPivot5_694


namespace Levine.ChartWalshPrice.SignedPivot5_694

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 0, 4, 0, 4, 8, 8, 0, 16, 16, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps53 : List LocalDoubleCut.Six.Pivot := [(2, 8), (6, 13), (0, 9), (2, 4), (5, 11), (8, 9), (2, 7), (9, 11), (12, 13), (10, 13), (3, 6), (2, 12), (4, 10), (0, 13), (7, 10), (9, 13)]
def entry53 : Sparse.Entry 15 := ⟨scheme53, [3, 1, 10], addr53⟩

end Levine.ChartWalshPrice.SignedPivot5_694
