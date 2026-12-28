import Levine.ChartWalshData.SignedPivot5_694Parts.Part162

namespace Levine.ChartWalshPrice.SignedPivot5_694

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok55 :
    LocalDoubleCut.Six.test grid5.rotate 694 six55 ps55 entry55
      (pool.extend plan 55) guard 55 = true := by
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
theorem resolved55 : Star.Resolved 5 694 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six55 ps55
    entry55 (pool.extend plan 55) guard 55 ok55

end Levine.ChartWalshPrice.SignedPivot5_694


namespace Levine.ChartWalshPrice.SignedPivot5_694

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 0, 4, 0, 4, 8, 8, 0, 16, 16, 16], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 4), (8, 14), (2, 6), (8, 13), (4, 10), (4, 9), (2, 11), (4, 13), (0, 4), (3, 8), (12, 13), (2, 5), (4, 7), (11, 13), (0, 2), (5, 8), (8, 10), (4, 6), (5, 14)]
def entry54 : Sparse.Entry 15 := ⟨scheme54, [3, 8, 12, 5, 13, 14], addr54⟩

end Levine.ChartWalshPrice.SignedPivot5_694
